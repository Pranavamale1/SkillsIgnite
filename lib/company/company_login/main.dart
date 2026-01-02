import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/theme_controller.dart'; // FIX: Inconsistent import path fixed
import 'controllers/app_controller.dart';
import 'controllers/auth_controller.dart';
import 'controllers/jobs_controller.dart';
import 'controllers/hackathons_controller.dart';
import 'controllers/tests_controller.dart';
import 'controllers/applicants_controller.dart';
import 'controllers/freelancing_controller.dart';
// CRITICAL FIX: Add the ChatController import
import 'controllers/chat_controller.dart';
import 'theme/app_theme.dart';
import 'views/screens/login_screen.dart';
import 'views/screens/dashboard_screen.dart';

/*
// MAIN function yahaan se comment out kar diya gaya hai.
// Project ka main entry point ab root lib/main.dart hai.

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Lock orientation to portrait
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const CompanyApp()); // Renamed to CompanyApp
}
*/

// Class ko MyApp se CompanyApp rename kar diya hai
class CompanyApp extends StatelessWidget {
  const CompanyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => AppController()),
        ChangeNotifierProvider(create: (_) => JobsController()),
        ChangeNotifierProvider(create: (_) => HackathonsController()),
        ChangeNotifierProvider(create: (_) => TestsController()),
        ChangeNotifierProvider(create: (_) => ApplicantsController()),
        ChangeNotifierProvider(create: (_) => FreelancingController()),
        ChangeNotifierProvider(create: (_) => ChatController()),
        ChangeNotifierProvider(
          create: (_) => ThemeController(),
        ), // NEW CONTROLLER
      ],
      child: Consumer<ThemeController>(
        // Consume ThemeController here
        builder: (context, themeController, _) {
          return MaterialApp(
            title: 'Talent Acquisition Portal',
            debugShowCheckedModeBanner: false,
            // Apply theme based on controller state
            theme: themeController.isDarkMode
                ? AppTheme.darkTheme
                : AppTheme.lightTheme,
            home: Consumer<AuthController>(
              builder: (context, auth, _) {
                return auth.isLoggedIn
                    ? const DashboardScreen()
                    : const LoginScreen();
              },
            ),
          );
        },
      ),
    );
  }
}
