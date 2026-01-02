// import 'package:flutter/material.dart';

// class AuthController extends ChangeNotifier {
//   bool _isLoggedIn = false;
//   bool _isAdminApproved = false;

//   // CRITICAL: The private field needs a public getter defined here
//   String _loginMessage = '';

//   bool get isLoggedIn => _isLoggedIn;
//   bool get isAdminApproved => _isAdminApproved;

//   // FIX: PUBLIC GETTER FOR loginMessage
//   String get loginMessage => _loginMessage;

//   Future<void> login(String email, String password) async {
//     _loginMessage = ''; // Reset message at start
//     await Future.delayed(const Duration(seconds: 1));

//     // In a real app, you would verify credentials here.
//     if (_isAdminApproved) {
//       _isLoggedIn = true;
//     } else {
//       _isLoggedIn = false;
//       // This is the line that requires the getter to exist:
//       _loginMessage =
//           'Access Pending: Your account requires admin verification.';
//     }
//     notifyListeners();
//   }

//   Future<void> signupRequest() async {
//     await Future.delayed(const Duration(seconds: 2));

//     _isLoggedIn = false;
//     _isAdminApproved = false; // User is pending approval after signup
//     _loginMessage = 'Request sent. Awaiting admin approval.';
//     notifyListeners();
//   }

//   void approveAccountForTesting() {
//     _isAdminApproved = true;
//     notifyListeners();
//     debugPrint('--- ACCOUNT MOCK-APPROVED ---');
//   }

//   void logout() {
//     _isLoggedIn = false;
//     notifyListeners();
//   }
// }

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart'; // for kIsWeb (still useful for checks)
import 'dart:developer'; // for log

// --- Firestore Path Helper ---
class FirestorePaths {
  static String companyCollection(String appId) =>
      '/artifacts/$appId/public/data/companies';
  static String companyDocument(String appId, String userId) =>
      '${companyCollection(appId)}/$userId';
}

// --- Storage Path Helper ---
class StoragePaths {
  static String companyFiles(String appId, String userId) =>
      'artifacts/$appId/companies/$userId';
  static String companyLogo(String appId, String userId) =>
      '${companyFiles(appId, userId)}/logo.jpg'; // Consider unique name or format detection
  static String companyDocument(
    String appId,
    String userId,
    String safeDocName,
    String extension,
  ) => '${companyFiles(appId, userId)}/documents/$safeDocName.$extension';
}
// ----------------------------

class AuthController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;

  // ===>>> HARDCODED APP ID (Temporary for Testing) <<<===
  static const String _appId = "1:289857891939:android:ff0fb5edc1b69c3e659256";
  // =======================================================

  User? _user;
  Map<String, dynamic>? _companyData;

  bool _isLoading = true; // Start in loading state initially
  String _errorMessage = '';
  bool _isInitialized = false; // Flag to track initial auth check completion
  StreamSubscription<User?>? _authStateSubscription; // To manage the listener

  // --- Public Getters ---
  bool get isInitialized => _isInitialized;
  bool get isLoggedIn =>
      _isInitialized &&
      _user != null &&
      _companyData?['approvalStatus'] == 'approved';
  bool get isPendingApproval =>
      _isInitialized &&
      _user != null &&
      _companyData?['approvalStatus'] == 'pending';
  bool get isRejected =>
      _isInitialized &&
      _user != null &&
      _companyData?['approvalStatus'] == 'rejected';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  User? get currentUser => _user;

  String? get companyName => _companyData?['companyName'] as String?;
  String? get companyEmail => _companyData?['email'] as String?;
  String? get companyLogoUrl => _companyData?['logoUrl'] as String?;
  Map<String, dynamic>? get companyDataMap => _companyData;
  // -----------------------

  AuthController() {
    log(
      "✅ AuthController initialized with HARDCODED App ID: $_appId",
    ); // Log hardcoding
    _authStateSubscription = _auth.authStateChanges().listen(
      _onAuthStateChanged,
      onError: (error) {
        log("Error in authStateChanges listener: $error");
        _setError("Auth listener error: $error");
        _isInitialized = true;
        _setLoading(false);
      },
    );
  }

  @override
  void dispose() {
    _authStateSubscription?.cancel();
    super.dispose();
  }

  Future<void> _onAuthStateChanged(User? firebaseUser) async {
    log(
      "AuthStateChanged triggered. Current user: ${_user?.uid}, New user: ${firebaseUser?.uid}, Initialized: $_isInitialized",
    );
    // Prevent re-fetch if user hasn't changed OR if logout happened (new user is null and old user was already null/cleared)
    if ((_user?.uid == firebaseUser?.uid && _isInitialized) ||
        (_user == null && firebaseUser == null && _isInitialized)) {
      log(
        "AuthStateChanged: User unchanged or already null and initialized. Skipping fetch.",
      );
      if (_isLoading) _setLoading(false); // Ensure loading is off
      // Ensure data is cleared if user becomes null
      if (firebaseUser == null && _companyData != null) {
        _companyData = null;
        notifyListeners();
      }
      return;
    }

    _setLoading(true);
    _errorMessage = '';
    _user = firebaseUser;

    if (_user != null) {
      log(
        "AuthStateChanged: User found (${_user!.uid}). Fetching company data...",
      );
      await _fetchCompanyData(_user!.uid);
    } else {
      log("AuthStateChanged: No user found. Clearing company data.");
      _companyData = null;
    }

    _isInitialized = true;
    _setLoading(false); // Set loading false AFTER fetch/clear
    log(
      "AuthStateChanged finished. Notifying listeners. isLoggedIn: $isLoggedIn",
    );
  }

  Future<void> _fetchCompanyData(String userId) async {
    // Hardcoded ID, no need to check validity here anymore
    try {
      final docPath = FirestorePaths.companyDocument(_appId, userId);
      log("Fetching company data from: $docPath");
      DocumentSnapshot doc = await _firestore.doc(docPath).get();
      if (doc.exists) {
        _companyData = doc.data() as Map<String, dynamic>?;
        log("Company Data Fetched: $_companyData");
        if (_companyData != null &&
            !_companyData!.containsKey('approvalStatus')) {
          log("Warning: 'approvalStatus' field missing. Assuming pending.");
          _companyData!['approvalStatus'] = 'pending';
        }
      } else {
        _companyData = null;
        log("Company data not found for user: $userId at path $docPath");
      }
    } catch (e) {
      _setError("Error fetching company data: $e");
      _companyData = null;
      log(_errorMessage);
    }
  }

  Future<bool> signUpCompany({
    required String name,
    required String email,
    required String password,
    required File? logoFile,
    required Map<String, File?> documentFiles,
  }) async {
    _setLoading(true);
    _errorMessage = '';
    // No App ID check needed with hardcoding

    try {
      log("Starting company signup for: $email");
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);
      User? newUser = userCredential.user;

      if (newUser != null) {
        String userId = newUser.uid;
        log("User created in Auth: $userId");
        String logoUrl = '';
        Map<String, String> documentUrls = {};

        // Upload Logo
        if (logoFile != null) {
          final logoPath = StoragePaths.companyLogo(_appId, userId);
          logoUrl = await _uploadFile(logoFile, logoPath);
          log("Logo uploaded: $logoUrl");
        }

        // Upload Documents
        for (var entry in documentFiles.entries) {
          if (entry.value != null) {
            String safeDocName = entry.key.replaceAll(
              RegExp(r'[^a-zA-Z0-9_.-]'),
              '_',
            );
            String extension = entry.value!.path.split('.').last;
            if (extension.isEmpty) extension = 'bin';
            final docPath = StoragePaths.companyDocument(
              _appId,
              userId,
              safeDocName,
              extension,
            );
            documentUrls[entry.key] = await _uploadFile(entry.value!, docPath);
            log("Document '${entry.key}' uploaded: ${documentUrls[entry.key]}");
          }
        }

        // Save to Firestore with Error Handling
        final companyDocPath = FirestorePaths.companyDocument(_appId, userId);
        log("Attempting to save company data to: $companyDocPath");
        try {
          await _firestore.doc(companyDocPath).set({
            'companyName': name,
            'email': email,
            'logoUrl': logoUrl,
            'documentUrls': documentUrls,
            'approvalStatus': 'pending',
            'createdAt': FieldValue.serverTimestamp(),
            'userId': userId,
          });
          log("✅ Company data saved successfully to Firestore.");
        } catch (firestoreError) {
          log("🔥🔥🔥 FIRESTORE SAVE ERROR: $firestoreError 🔥🔥🔥");
          _setError(
            'Signup failed: Could not save company profile. Details: $firestoreError',
          );
          // Attempt to delete user if profile save fails
          try {
            await newUser.delete();
            log("Deleted user $userId due to Firestore save failure.");
          } catch (deleteError) {
            log(
              "Failed to delete user $userId after Firestore error: $deleteError",
            );
          }
          // Optionally delete uploaded files (more complex)
          await _auth.signOut(); // Ensure signed out state
          _setLoading(false);
          return false; // Indicate failure
        }

        // Sign out after successful signup request
        await _auth.signOut();
        log(
          "User signed out after signup request (Firestore save was successful).",
        );

        _setLoading(false);
        return true; // Signup request successful
      } else {
        throw Exception("Firebase user creation returned null.");
      }
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e, isSignup: true);
    } catch (e) {
      _setError('An unexpected error occurred during signup: $e');
      log("Error during signup: $e", error: e); // Log error object
    }

    _setLoading(false); // Reached if exception occurred
    return false; // Signup request failed overall
  }

  Future<String> _uploadFile(File file, String path) async {
    try {
      log("Uploading file to: $path");
      final ref = _storage.ref(path);
      TaskSnapshot snapshot = await ref.putFile(file);
      String downloadUrl = await snapshot.ref.getDownloadURL();
      log("File uploaded successfully: $downloadUrl");
      return downloadUrl;
    } catch (e) {
      log("Error uploading file to $path: $e", error: e); // Log error object
      throw Exception('File upload failed. Check storage rules/network.');
    }
  }

  Future<void> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = '';
    // No App ID check needed

    try {
      log("Attempting login for: $email");
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      log(
        "Auth sign-in successful for $email. Listener should handle data fetching.",
      );
      // Short delay allows listener to potentially complete its first run
      await Future.delayed(const Duration(milliseconds: 200));

      if (!_isInitialized) {
        log("Login: Listener hasn't finished initializing state yet.");
        return;
      } // Should not happen often

      if (_user != null) {
        // Check companyData right after delay
        if (_companyData == null && !_isLoading) {
          // Check isLoading to prevent race condition
          _setError("Login failed: Company profile not found.");
          log(
            "Login Error: User exists in Auth but not in Firestore or fetch failed.",
          );
          await logout();
        } else if (_companyData != null) {
          // Ensure data is not null before checking status
          if (isPendingApproval) {
            _setError('Access Pending: Admin verification required.');
            log(_errorMessage);
          } else if (isRejected) {
            _setError('Account Rejected. Contact support.');
            log(_errorMessage);
          } else if (isLoggedIn) {
            log("Login check complete: User is logged in and approved.");
          } else {
            _setError(
              'Login failed: Account status is "${_companyData?['approvalStatus'] ?? 'unknown'}".',
            );
            log(_errorMessage);
            await logout();
          }
        } else {
          // _companyData is null AND _isLoading is true (still fetching) - wait for listener
          log("Login: Company data still loading, listener will finalize.");
        }
      } else {
        // _user is null after sign-in attempt + delay
        if (_errorMessage.isEmpty) {
          _setError("Login failed: Authentication could not be completed.");
        }
        log(
          "Login Error: Auth state listener reported null user after sign-in attempt or delay.",
        );
        if (_isLoading) _setLoading(false);
      }
    } on FirebaseAuthException catch (e) {
      _handleAuthError(e);
      _user = null;
      _companyData = null;
      _isInitialized = true;
      _setLoading(false);
    } catch (e) {
      _setError('An unexpected error occurred during login: $e');
      log("Error during login: $e", error: e);
      _user = null;
      _companyData = null;
      _isInitialized = true;
      _setLoading(false);
    }

    if (_errorMessage.isNotEmpty && !_isLoading) {
      log("Login attempt finished with error: $_errorMessage");
    } else if (isLoggedIn) {
      log("Login attempt finished successfully.");
    }
  }

  void _handleAuthError(FirebaseAuthException e, {bool isSignup = false}) {
    String prefix = isSignup ? "Signup" : "Login";
    if ([
      'user-not-found',
      'wrong-password',
      'invalid-credential',
      'invalid-email',
    ].contains(e.code)) {
      _setError('Invalid email or password.');
    } else if (e.code == 'email-already-in-use' && isSignup) {
      _setError(
        'This email is already registered. Please login or use a different email.',
      );
    } else if (e.code == 'weak-password' && isSignup) {
      _setError('The password provided is too weak.');
    } else {
      _setError(
        '$prefix failed: ${e.message ?? e.code}',
      ); // Use code if message is null
    }
    log("FirebaseAuthException during $prefix: ${e.code} - ${e.message}");
  }

  Future<void> logout() async {
    log("Logout requested.");
    _errorMessage = '';
    final String? userId = _user?.uid;
    // Clear local state immediately for faster UI reaction
    _user = null;
    _companyData = null;
    // Important: Reset isInitialized flag slightly differently on logout?
    // Let's keep isInitialized = true, meaning the auth state is known (it's null).
    // Set loading false here optimistically, listener will confirm
    _isLoading = false;
    notifyListeners(); // Notify UI immediately that user is logged out

    try {
      if (userId != null) {
        await _auth.signOut();
        log("Firebase sign out successful for user: $userId.");
      } else {
        log("Logout requested but user was already null.");
      }
    } catch (e) {
      log("Error during Firebase sign out: $e", error: e);
      _setError("Logout failed: $e");
      _setLoading(false);
    } // Ensure loading false on error
    log("Logout function finished.");
  }

  void _setError(String message) {
    if (_errorMessage == message) return;
    _errorMessage = message;
    log("Error Set: $_errorMessage");
    _notifySafely();
  }

  void _setLoading(bool value) {
    if (_isLoading == value) return;
    log("Setting Loading State: $value");
    _isLoading = value;
    _notifySafely();
  }

  // Safe notifyListeners wrapper
  void _notifySafely() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_debugCheckDisposed()) {
        // Check if disposed before notifying
        // print("NotifyListeners called but controller is disposed."); // Reduce noise
        return;
      }
      notifyListeners();
    });
  }

  // Helper to check if disposed (more reliable than hasListeners)
  bool _debugCheckDisposed() {
    bool disposed = false;
    assert(() {
      if (_debugNotifier == null) {
        disposed = true;
      }
      return true;
    }());
    return disposed;
  }

  // Need this field for the check above
  ChangeNotifier? _debugNotifier = ChangeNotifier(); // Initialize
  @override
  // void dispose() {
  //    _authStateSubscription?.cancel();
  //    _debugNotifier = null; // Mark as disposed for the check
  //    super.dispose();
  // }
  // Override notifyListeners for safety (optional but good practice)
  @override
  void notifyListeners() {
    if (_debugCheckDisposed()) {
      log("Attempted to notify listeners, but controller is disposed.");
      return;
    }
    super.notifyListeners();
  }
}

// Add this annotation if using js package and targeting web
// @JS()
// @anonymous // If needed for globalThis
// external dynamic get globalThis;