// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// // import 'package:firebase_core/firebase_core.dart'; // Aapka Firebase init code

// // Nayi screens ko import karein
// import 'screens/splash_screen.dart';
// import 'screens/walkthrough_screen.dart';
// import 'screens/login_selection_screen.dart';

// // Login flows (aapke purane imports)
// // Hum 'as' use kar rahe hain taaki AdminApp aur CompanyApp conflict na karein
// // import 'AdminLogin/main.dart' as admin_app;
// import 'package:educourse/main.dart' as admin_app;
// // import 'companyLogin/main.dart' as company_app;
// import 'package:educourse/company/main.dart' as company_app;

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // Aapka common setup code (jaise Firebase, SystemChrome) yahaan aa gaya
//   // await Firebase.initializeApp(
//   //   options: FirebaseOptions(...)
//   // );

//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);

//   // Ab naya app run hoga
//   runApp(const CombinedApp());
// }

// class CombinedApp extends StatelessWidget {
//   const CombinedApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'SkillsIgnite', // Naya title
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         brightness: Brightness.dark, // Naya UI dark theme par based hai
//         fontFamily: 'Poppins',
//         useMaterial3: true,
//       ),

//       // 1. App ab yahaan se shuru hoga:
//       home: const SplashScreen(),

//       // 2. Yeh 'raste' (routes) hain jinpar navigation hoga
//       routes: {
//         // SplashScreen 3 second baad '/walkthrough' par bhejega
//         '/walkthrough': (context) => const WalkthroughScreen(),

//         // WalkthroughScreen 'Get Started' par '/login-selector' bhejega
//         '/login-selector': (context) => const LoginSelectionScreen(),

//         '/admin-login': (context) => const admin_app.AdminApp(),
//         '/company-login': (context) => const company_app.CompanyApp(),
//       },
//     );
//   }
// }
