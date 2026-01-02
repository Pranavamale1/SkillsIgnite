// import 'package:flutter/material.dart';
// // import '../models/admin_model.dart';
// import 'package:educourse/model/admin_model.dart';
// // import '../views/admin_dashboard_view.dart';
// import 'package:educourse/view/admin_dashboard_view.dart';

// class AdminLoginController {
//   // Define mock credentials for successful login
//   static const String MOCK_EMAIL = "admin@edu.com";
//   static const String MOCK_PASSWORD = "password123";

//   /// Handles login logic (mocking an asynchronous call)
//   void handleLogin(BuildContext context, AdminModel admin) {
//     // Step 1: Perform synchronous validation
//     if (admin.email == null ||
//         admin.email!.isEmpty ||
//         admin.password == null ||
//         admin.password!.isEmpty) {
//       _showMessage(
//         context,
//         "Please enter both email and password.",
//         isSuccess: false,
//       );
//       return;
//     }

//     if (!_isValidEmail(admin.email!)) {
//       _showMessage(
//         context,
//         "Please enter a valid email address.",
//         isSuccess: false,
//       );
//       return;
//     }

//     // Show temporary loading message
//     _showMessage(context, "Attempting login...", isTemporary: true);

//     // Step 2: Mock API call and authentication check (Asynchronous simulation)
//     // The delay simulates network latency.
//     Future.delayed(const Duration(milliseconds: 1000), () {
//       // CRITICAL FIX 1: Check if the context is still valid before using it.
//       if (!context.mounted) return;

//       // Check mock credentials
//       if (admin.email == MOCK_EMAIL && admin.password == MOCK_PASSWORD) {
//         // Step 3: Show successful login message
//         _showMessage(
//           context,
//           "Login Successful! Redirecting...",
//           isSuccess: true,
//         );

//         // CRITICAL FIX 2: Add a small delay after showing the success message
//         // to let the user see it before the screen instantly changes.
//         Future.delayed(const Duration(milliseconds: 300), () {
//           if (!context.mounted) return;

//           // Hide the success message before transition for a clean UX
//           ScaffoldMessenger.of(context).hideCurrentSnackBar();

//           // Step 4: Navigate to Admin Dashboard
//           Navigator.pushReplacement(
//             context,
            // MaterialPageRoute(builder: (context) => const AdminDashboardView()),
//           );
//         });
//       } else {
//         // --- FAILURE BLOCK ---
//         _showMessage(
//           context,
//           "Invalid email or password. (Use $MOCK_EMAIL / $MOCK_PASSWORD)",
//           isSuccess: false,
//         );
//       }
//     });
//   }

//   /// Validates email format
//   bool _isValidEmail(String email) {
//     final emailRegex = RegExp(r'^\S+@\S+\.\S+$');
//     return emailRegex.hasMatch(email);
//   }

//   /// Reusable method to show messages (improved with temporary option)
//   void _showMessage(
//     BuildContext context,
//     String message, {
//     bool isSuccess = false,
//     bool isTemporary = false, // For loading indicators
//   }) {
//     // Ensure any previous message is hidden before showing a new one
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor:
//             isSuccess
//                 ? (isTemporary ? Colors.blueAccent : Colors.green)
//                 : Colors.redAccent,
//         content: Text(
//           message,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         // If temporary (loading), show for short duration, otherwise show for longer
//         duration:
//             isTemporary
//                 ? const Duration(milliseconds: 1000)
//                 : const Duration(seconds: 3),
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// }


/** */



// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class AdminLoginController {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   Future<void> handleLogin(
//     BuildContext context,
//     String email,
//     String password,
//   ) async {
//     if (email.isEmpty || password.isEmpty) {
//       _showSnackBar(context, "Please enter email and password", true);
//       return;
//     }

//     try {
//       // Firebase Login
//       await _auth.signInWithEmailAndPassword(email: email, password: password);

//       _showSnackBar(context, "Login successful ✅", false);

//       // ✅ Handle navigation from view, not here (good practice)
//     } on FirebaseAuthException catch (e) {
//       String message = "";
//       switch (e.code) {
//         case 'user-not-found':
//           message = "No user found with this email";
//           break;
//         case 'wrong-password':
//           message = "Incorrect password";
//           break;
//         case 'invalid-email':
//           message = "Invalid email format";
//           break;
//         default:
//           message = "Login failed: ${e.message}";
//       }
//       _showSnackBar(context, message, true);
//     } catch (e) {
//       _showSnackBar(context, "Error: $e", true);
//     }
//   }

//   void _showSnackBar(BuildContext context, String message, bool isError) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red : Colors.green,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// }


// lib/controller/admin_login_controller.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AdminLoginController {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Controllers used by the view
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Attempts login and returns a friendly result message.
  /// The view is responsible for navigation.
  Future<String> loginAdmin() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      return "Please enter email and password";
    }

    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      return "Login successful ✅";
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'user-not-found':
          return "User not found. Please sign up first.";
        case 'wrong-password':
          return "Incorrect password. Try again.";
        case 'invalid-email':
          return "Invalid email format.";
        case 'user-disabled':
          return "This user has been disabled.";
        default:
          return "Authentication error: ${e.message}";
      }
    } catch (e) {
      return "Unexpected error: $e";
    }
  }

  /// Optionally call when the view is disposed to free resources.
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
  }
}
