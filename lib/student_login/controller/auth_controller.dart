// import 'package:educourse/student_login/controller/shared_preference_helper.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthController extends ChangeNotifier {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   String? errorMessage;
//   bool isLoading = false;

//   User? get currentUser => _auth.currentUser;

//   /// Login with email and password using Firebase Authentication only.
//   Future<bool> login(String email, String password) async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       await _auth.signInWithEmailAndPassword(email: email, password: password);

//       // Save email locally for session or further use
//       await SharedPrefHelper.saveUserEmail(email);

//       isLoading = false;
//       notifyListeners();
//       return true;
//     } on FirebaseAuthException catch (e) {
//       errorMessage = e.message;
//       isLoading = false;
//       notifyListeners();
//       return false;
//     } catch (e) {
//       errorMessage = 'An unknown error occurred: $e';
//       isLoading = false;
//       notifyListeners();
//       return false;
//     }
//   }

//   /// Sign up new user with email and password.
//   Future<bool> signup(String email, String password) async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       await _auth.createUserWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       // Save email locally for session or further use
//       await SharedPrefHelper.saveUserEmail(email);

//       isLoading = false;
//       notifyListeners();
//       return true;
//     } on FirebaseAuthException catch (e) {
//       errorMessage = e.message;
//       isLoading = false;
//       notifyListeners();
//       return false;
//     } catch (e) {
//       errorMessage = 'An unknown error occurred: $e';
//       isLoading = false;
//       notifyListeners();
//       return false;
//     }
//   }

//   /// Logout user from Firebase and clear local storage.
//   Future<void> logout() async {
//     await _auth.signOut();
//     await SharedPrefHelper.clearUserEmail();
//     errorMessage = null;
//     isLoading = false;
//     notifyListeners();
//   }

//   /// Load saved email from local storage.
//   Future<String?> loadSavedEmail() async {
//     return await SharedPrefHelper.loadUserEmail();
//   }
// }
import 'package:educourse/student_login/controller/shared_preference_helper.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthController extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  String? errorMessage;
  bool isLoading = false;

  User? get currentUser => _auth.currentUser;

  /// Login with email and password using Firebase Authentication.
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    errorMessage = null;
    notifyListeners();

    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      await SharedPrefHelper.saveUserEmail(email);
      _setLoading(false);
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      _setLoading(false);
      notifyListeners();
      return false;
    } catch (e) {
      errorMessage = 'An unexpected error occurred: $e';
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  /// Sign up a new user with email and password.
  Future<bool> signup(String email, String password) async {
    _setLoading(true);
    errorMessage = null;
    notifyListeners();
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await SharedPrefHelper.saveUserEmail(email);
      _setLoading(false);
      notifyListeners();
      return true;
    } on FirebaseAuthException catch (e) {
      errorMessage = e.message;
      _setLoading(false);
      notifyListeners();
      return false;
    } catch (e) {
      errorMessage = 'An unexpected error occurred: $e';
      _setLoading(false);
      notifyListeners();
      return false;
    }
  }

  /// Logout the user and clear local storage.
  Future<void> logout() async {
    await _auth.signOut();
    await SharedPrefHelper.clearUserEmail();
    errorMessage = null;
    _setLoading(false);
    notifyListeners();
  }

  /// Load the user's email from local preferences.
  Future<String?> loadSavedEmail() async {
    return await SharedPrefHelper.loadUserEmail();
  }

  // Private helper to set loading state
  void _setLoading(bool value) {
    isLoading = value;
  }
}
