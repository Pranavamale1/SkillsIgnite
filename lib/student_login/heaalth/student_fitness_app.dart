/*************final code below***************** */
// import 'package:flutter/material.dart';
// import 'pages/student_fitness_page.dart';
// import 'pages/chatbot_page.dart';

// class StudentFitnessApp extends StatelessWidget {
//   const StudentFitnessApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Student Fitness',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         useMaterial3: true,
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF6C5CE7),
//           brightness: Brightness.light,
//         ),
//         scaffoldBackgroundColor: Colors.white,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF172748), // Updated color from screenshot
//           elevation: 4,
//           centerTitle: true,
//           iconTheme: IconThemeData(color: Colors.white),
//           titleTextStyle: TextStyle(
//             color: Colors.white,
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             letterSpacing: 0.5,
//           ),
//         ),
//         cardTheme: CardTheme(
//           elevation: 1,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//         floatingActionButtonTheme: const FloatingActionButtonThemeData(
//           elevation: 4,
//         ),
//       ),
//       home: const StudentFitnessPage(),
//       routes: {'/chatbot': (context) => const ChatbotPage()},
//     );
//   }
// }

/************above is the final code ************************ */

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'pages/student_fitness_page.dart';
import 'pages/chatbot_page.dart';

class StudentFitnessApp extends StatelessWidget {
  const StudentFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      // Initialize Firebase before running the app
      future: Firebase.initializeApp(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          return MaterialApp(
            title: 'Student Fitness',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(
                // seedColor: const Color(0xFF6C5CE7),  // etha comment kela me
                seedColor: const Color(0xFF163968),
                brightness: Brightness.light,
              ),
              scaffoldBackgroundColor: Colors.white,
              appBarTheme: const AppBarTheme(
                // backgroundColor: Color(0xFF172748),
                backgroundColor: Color(0xFF163968),

                // backgroundColor: Color(0xFF163968),
                foregroundColor: Colors.white,
                elevation: 4,
                centerTitle: true,
                iconTheme: IconThemeData(color: Colors.white),
                titleTextStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
              cardTheme: CardThemeData(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              floatingActionButtonTheme: const FloatingActionButtonThemeData(
                elevation: 4,
              ),
            ),
            home: const StudentFitnessPage(),
            routes: {
              '/chatbot': (context) => const ChatbotPage(),
              // Add other routes here when needed
            },
          );
        }
        // Show loading until Firebase initializes
        return const MaterialApp(
          home: Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
    );
  }
}
