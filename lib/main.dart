// import 'package:educourse/company/screens/login_selection_screen.dart';
// import 'package:educourse/company/screens/splash_screen.dart';
// import 'package:educourse/company/screens/walkthrough_screen.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// // import 'package:firebase_core/firebase_core.dart'; // Aapka Firebase init code

// // Nayi screens ko import karein

// // Login flows (aapke purane imports)
// // Hum 'as' use kar rahe hain taaki AdminApp aur CompanyApp conflict na karein
// import 'AdminLogin/main.dart' as admin_app;
// // import 'company/company__login/main.dart' as company_app;
// import 'package:educourse/company/company_login/main.dart' as company_app;

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//    await Firebase.initializeApp(
//     options: FirebaseOptions(
//       apiKey: "GEMINI_API_KEY_REDACTED",
//       appId: "1:289857891939:android:ff0fb5edc1b69c3e659256",
//       messagingSenderId: "289857891939",
//       projectId: "educourse-becce",
//     ),
//   );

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
/************************************************************* */

// import 'package:educourse/student_login/view/code_runner_screen.dart';
import 'package:educourse/innovation_start_up/providers/app_provider.dart';
import 'package:educourse/language/language_provider.dart';
import 'package:educourse/student_login/heaalth/pages/challenges_full_page.dart';
import 'package:educourse/student_login/view/code_runner_screen.dart'
    show CodeRunnerProvider;
import 'package:provider/provider.dart' as flutter_provider;
// then use

import 'package:educourse/company/screens/login_selection_screen.dart';
import 'package:educourse/company/screens/splash_screen.dart';
import 'package:educourse/company/screens/walkthrough_screen.dart';
import 'package:educourse/student_login/heaalth/ai_workout/provider/workout_provider.dart';
import 'package:educourse/student_login/view/student_login_screen.dart';
import 'package:educourse/student_login/view/student_sign_up_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart'; // ✅ Add this
// import 'package:educourse/auth/auth_controller.dart'; // ✅ Add your AuthController import

// Login flows
import 'AdminLogin/main.dart' as admin_app;
import 'package:educourse/company/company_login/main.dart' as company_app;

import 'student_login/controller/auth_controller.dart';
import 'package:educourse/AdminLogin/controller/admin_controller.dart';

import 'student_login/view/job_preperation/gemini_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "GEMINI_API_KEY_REDACTED",
      appId: "1:289857891939:android:ff0fb5edc1b69c3e659256",
      messagingSenderId: "289857891939",
      projectId: "educourse-becce",
      storageBucket:
          "educourse-becce.firebasestorage.app", // <<< Your Storage Bucket
    ),
  );

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // runApp(
  //   ProviderScope(
  //     child: MultiProvider(
  //       providers: [
  //         ChangeNotifierProvider(create: (_) => AuthController()), // ✅ Added
  //         ChangeNotifierProvider(create: (_) => AdminController()),
  //       ],
  //       child: const CombinedApp(),
  //     ),
  //   ),
  // );
  runApp(
    ProviderScope(
      // ✅ Riverpod should be TOP
      child: MultiProvider(
        // ✅ Provider below it
        providers: [
          ChangeNotifierProvider(create: (_) => AuthController()),
          ChangeNotifierProvider(create: (_) => AdminController()),
          ChangeNotifierProvider(create: (_) => WorkoutProvider()),
          // Provider<GeminiService>(create: (_) => GeminiService()),
          ChangeNotifierProvider(create: (_) => CodeRunnerProvider()),
          ChangeNotifierProvider(create: (_) => LanguageProvider()),
          ChangeNotifierProvider(create: (_) => AppProvider()),

          flutter_provider.Provider<GeminiService>(
            create: (_) => GeminiService(),
          ),
        ],
        child: const CombinedApp(),
      ),
    ),
  );
}

class CombinedApp extends StatelessWidget {
  const CombinedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkillsIgnite',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // brightness: Brightness.dark,
        fontFamily: 'Poppins',
        useMaterial3: true,
      ),
      home: const SplashScreen(),
      routes: {
        '/walkthrough': (context) => const WalkthroughScreen(),
        '/login-selector': (context) => const LoginSelectionScreen(),
        '/admin-login': (context) => const admin_app.AdminApp(),
        '/company-login': (context) => const company_app.CompanyApp(),
        '/studentLogin': (context) => const StudentLoginScreen(),
        '/studentSignup': (context) => const StudentSignupScreen(),
        '/challenges_full': (context) => ChallengesFullPage(),
        // '/studentDashboard': (context) => const StudentDashboardScreen(),
      },
    );
  }
}
