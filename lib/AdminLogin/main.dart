// import 'package:educourse/company/company_login/main.dart';
// import 'package:educourse/company/screens/login_selection_screen.dart';
// import 'package:educourse/company/screens/splash_screen.dart';
// import 'package:educourse/company/screens/walkthrough_screen.dart';
// import 'package:educourse/AdminLogin/view/admin_login_view.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp(
//     options: FirebaseOptions(
//       apiKey: "GEMINI_API_KEY_REDACTED",
//       appId: "1:289857891939:android:ff0fb5edc1b69c3e659256",
//       messagingSenderId: "289857891939",
//       projectId: "educourse-becce",
//     ),
//   );
//   runApp(const EduCourseAdminApp());
// }

// class EduCourseAdminApp extends StatelessWidget {
//   const EduCourseAdminApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'EduCourse Admin',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorSchemeSeed: const Color(0xFF1565C0), // EduCourse blue
//         scaffoldBackgroundColor: Colors.grey[100],
//         fontFamily: 'Poppins',
//       ),
//       //home: const AdminLoginView(),
//       home: const SplashScreen(),
//       routes: {
//         // SplashScreen 3 second baad '/walkthrough' par bhejega
//         '/walkthrough': (context) => const WalkthroughScreen(),

//         // WalkthroughScreen 'Get Started' par '/login-selector' bhejega
//         '/login-selector': (context) => const LoginSelectionScreen(),

//         '/admin-login': (context) => const AdminLoginView(),
//         '/company-login': (context) => const CompanyApp(),
//   },
//     );
//   }
// }

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'view/admin_login_view.dart';
// // import 'package:firebase_core/firebase_core.dart';

// MAIN function yahaan se comment out kar diya gaya hai.
// Project ka main entry point ab root lib/main.dart hai.

// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   Firebase.initializeApp(
//     options: FirebaseOptions(
//       apiKey: "GEMINI_API_KEY_REDACTED",
//       appId: "1:289857891939:android:ff0fb5edc1b69c3e659256",
//       messagingSenderId: "289857891939",
//       projectId: "educourse-becce",
//     ),
//   );
// }

// Class ko EduCourseAdminApp se AdminApp rename kar diya hai
class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EduCourse Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFF1565C0), // EduCourse blue
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Poppins',
      ),
      home: const AdminLoginView(),
    );
  }
}
