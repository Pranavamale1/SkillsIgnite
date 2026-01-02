import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PlacementPrepHubApp extends StatelessWidget {
  const PlacementPrepHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Placement Prep Hub',
      theme: ThemeData(
        primaryColor: const Color.fromARGB(255, 123, 165, 228),
        scaffoldBackgroundColor: kPrimaryColor,
        useMaterial3: true,
        // --- Typography with Google Fonts ---
        textTheme: GoogleFonts.interTextTheme(ThemeData().textTheme).copyWith(
          headlineLarge: GoogleFonts.inter(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: kTextColor,
          ),
          headlineSmall: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: kTextColor,
          ),
          titleLarge: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: kTextColor,
          ),
          titleMedium: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: kTextColor,
          ),
          bodyLarge: GoogleFonts.inter(fontSize: 15, color: kTextColor),
          bodyMedium: GoogleFonts.inter(fontSize: 14, color: kTextColor),
          labelMedium: GoogleFonts.inter(
            fontSize: 12,
            color: kMutedTextColor,
            fontWeight: FontWeight.w500,
          ),
        ),
        // --- Card Theme (Glassmorphism Style) ---
        cardTheme: CardThemeData(
          color: kCardBackground,
          elevation: kCardElevation,
          shadowColor: const Color.fromARGB(
            255,
            143,
            181,
            239,
          ).withOpacity(0.1), // Subtle blue shadow
          shape: RoundedRectangleBorder(borderRadius: kBorderRadius),
        ),
        // --- Elevated Button Theme (Gradient Style) ---
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 129, 172, 237),
            foregroundColor: kPrimaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 2,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          ),
        ),
        // --- Outlined Button Theme ---
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color.fromARGB(255, 131, 173, 235),
            side: BorderSide(
              color: const Color.fromARGB(255, 130, 173, 237).withOpacity(0.5),
              width: 1.5,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          ),
        ),
        // --- Input Field Theme ---
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kPrimaryColor,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: kMutedTextColor.withOpacity(0.3)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: kMutedTextColor.withOpacity(0.3)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: kAccentColor, width: 2),
          ),
          hintStyle: TextStyle(color: kMutedTextColor.withOpacity(0.6)),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const PlacementPrepHubPage(),
    );
  }
}
