import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'; // Import kIsWeb (though not strictly needed now)
import 'dart:developer'; // for log

// --- Firestore Path Helper --- (No changes)
class FirestorePaths {
  static String companyCollection(String appId) =>
      '/artifacts/$appId/public/data/companies';
  static String companyDocument(String appId, String userId) =>
      '${companyCollection(appId)}/$userId';
}
// ----------------------------

// --- PendingCompany Model --- (No changes)
// --- START OF NEW PendingCompany CLASS ---
class PendingCompany {
  final String id; // Firestore document ID (which is the company's userId)
  final String name;
  final String email;
  final String logoUrl; // To display logo
  final Map<String, String> documentUrls; // <<<--- NEW FIELD ADDED

  PendingCompany({
    required this.id,
    required this.name,
    required this.email,
    required this.logoUrl,
    required this.documentUrls, // <<<--- NEW FIELD ADDED
  });

  // Factory constructor to create a PendingCompany from a Firestore document
  factory PendingCompany.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return PendingCompany(
      id: doc.id,
      name: data['companyName'] ?? 'N/A',
      email: data['email'] ?? 'N/A',
      logoUrl: data['logoUrl'] ?? '',
      // <<<--- NEW FIELD ADDED (Safely parse the map) ---
      documentUrls: Map<String, String>.from(data['documentUrls'] ?? {}),
    );
  }
}
// --- END OF NEW PendingCompany CLASS ---
// ----------------------------------------------------

class AdminController extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // ===>>> HARDCODED APP ID (Temporary for Testing) <<<===
  static const String _appId = "1:289857891939:android:ff0fb5edc1b69c3e659256";
  // =======================================================

  List<PendingCompany> _pendingCompanies = [];
  bool _isLoading = false; // Start not loading
  String _errorMessage = '';

  // --- Public Getters ---
  List<PendingCompany> get pendingCompanies => _pendingCompanies;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  // -----------------------

  AdminController() {
    log(
      "✅ AdminController initialized with HARDCODED App ID: $_appId",
    ); // Log hardcoding
    // Fetch pending companies immediately
    fetchPendingCompanies();
  }

  // Helper method for setting loading state
  void _setLoading(bool value) {
    if (_isLoading == value) return;
    log("AdminController Setting Loading State: $value");
    _isLoading = value;
    _notifySafely(); // Use safe notifier
  }

  // Helper to set error and notify
  void _setError(String message) {
    if (_errorMessage == message) return;
    _errorMessage = message;
    log("AdminController Error Set: $_errorMessage");
    _notifySafely(); // Use safe notifier
  }

  // Fetch companies with 'pending' status
  Future<void> fetchPendingCompanies() async {
    // No App ID check needed with hardcoding
    _setLoading(true);
    _errorMessage = ''; // Clear previous errors on fetch attempt
    try {
      log(
        "Fetching pending companies from collection: ${FirestorePaths.companyCollection(_appId)}",
      );
      final querySnapshot =
          await _firestore
              .collection(FirestorePaths.companyCollection(_appId))
              .where('approvalStatus', isEqualTo: 'pending')
              // Add orderBy if you have a 'createdAt' field and an index
              // .orderBy('createdAt', descending: true)
              .get();

      _pendingCompanies =
          querySnapshot.docs
              .map((doc) => PendingCompany.fromFirestore(doc))
              .toList();
      log("Fetched ${_pendingCompanies.length} pending companies.");
    } catch (e) {
      _setError("Error fetching pending companies: $e"); // Use helper
      _pendingCompanies = []; // Clear list on error
      log(_errorMessage, error: e); // Log error object
    }
    _setLoading(false); // Notifies listeners
  }

  // Update company status to 'approved'
  Future<bool> approveCompany(String companyId) async {
    // No App ID check needed
    // Consider using a specific state for this action, e.g., _isApproving[companyId] = true
    _setLoading(true); // Simple loading for now
    _errorMessage = '';
    try {
      log("Approving company: $companyId");
      final docRef = _firestore.doc(
        FirestorePaths.companyDocument(_appId, companyId),
      );
      await docRef.update({'approvalStatus': 'approved'});
      log("Company $companyId approved successfully in Firestore.");
      // Optimistically remove from list for faster UI update
      final initialLength = _pendingCompanies.length;
      _pendingCompanies.removeWhere((company) => company.id == companyId);
      // Only set loading false if item was removed (triggers rebuild)
      if (_pendingCompanies.length < initialLength) {
        _setLoading(false); // This will notify listeners
      } else {
        log(
          "Warning: Company $companyId was approved but not found in local pending list.",
        );
        _setLoading(false); // Still set loading false
      }
      return true;
    } catch (e) {
      _setError("Error approving company $companyId: $e"); // Use helper
      log(_errorMessage, error: e);
      _setLoading(false);
      return false;
    }
  }

  // Update company status to 'rejected'
  Future<bool> rejectCompany(String companyId) async {
    // No App ID check needed
    _setLoading(true);
    _errorMessage = '';
    try {
      log("Rejecting company: $companyId");
      final docRef = _firestore.doc(
        FirestorePaths.companyDocument(_appId, companyId),
      );
      await docRef.update({'approvalStatus': 'rejected'});
      log("Company $companyId rejected successfully in Firestore.");
      // Optimistically remove
      final initialLength = _pendingCompanies.length;
      _pendingCompanies.removeWhere((company) => company.id == companyId);
      if (_pendingCompanies.length < initialLength) {
        _setLoading(false); // Notifies
      } else {
        log(
          "Warning: Company $companyId was rejected but not found in local pending list.",
        );
        _setLoading(false);
      }
      return true;
    } catch (e) {
      _setError("Error rejecting company $companyId: $e"); // Use helper
      log(_errorMessage, error: e);
      _setLoading(false);
      return false;
    }
  }

  // Safe notifyListeners wrapper (copied from AuthController)
  void _notifySafely() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Check if disposed before notifying
      // Using a simple check, assumes dispose() nulls out internal state or use try-catch
      try {
        if (mounted) {
          // Assuming 'mounted' check implies listeners exist (needs mixin or careful state management)
          notifyListeners();
        }
      } catch (e) {
        // If disposed, notifyListeners throws. Catch it silently or log.
        // log("Tried to notify disposed AdminController: $e");
      }
      // Fallback if no 'mounted' property:
      // try { notifyListeners(); } catch (e) { /* Assume disposed */ }
    });

    // Simplified version: relies on ChangeNotifier's internal check
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //    notifyListeners(); // ChangeNotifier handles disposed state internally
    // });
  }

  // Add 'mounted' property if using TickerProviderStateMixin or similar
  // For now, removing the complex _debugCheckDisposed
  bool get mounted =>
      true; // Placeholder - ASSUMES CONTROLLER IS ALWAYS MOUNTED - NOT SAFE FOR PRODUCTION

  // Override notifyListeners for safety (copied from AuthController)
  @override
  void notifyListeners() {
    // Add a check before notifying to avoid errors if disposed
    // Use the built-in hasListeners which is safer
    if (super.hasListeners) {
      super.notifyListeners();
    } else {
      log(
        "AdminController: Attempted to notify listeners, but none are registered or controller disposed.",
      );
    }
  }

  // Dispose method for cleanup (though ChangeNotifier doesn't strictly require it unless managing resources)
  @override
  void dispose() {
    log("AdminController disposed.");
    // Clean up any listeners or resources here if added later
    super.dispose();
  }
}