import 'package:educourse/company/company_login/views/screens/enter/compitator_screen.dart';
import 'package:educourse/company/company_login/views/screens/enter/innovation_hub_screen.dart';
import 'package:educourse/company/company_login/views/screens/enter/innovation_tracker.dart';
import 'package:educourse/company/company_login/views/screens/enter/leadorboard_screen.dart';
import 'package:educourse/company/company_login/views/screens/enter/market_gap_screen.dart';
import 'package:educourse/company/company_login/views/screens/enter/report_generator.dart';
import 'package:educourse/company/company_login/views/screens/enter/trending_tech_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// // -----------------------------------------------------------------
// //  ekran 1: Aplya saglya screens ithe import karu
// // -----------------------------------------------------------------
// import 'package:ai_hub/innovation_hub_screen.dart';
// import 'package:ai_hub/screens/trending_tech_screen.dart';
// import 'package:ai_hub/screens/market_gap_screen.dart';
// import 'package:ai_hub/screens/innovations_tracker_screen.dart';
// import 'package:ai_hub/screens/competitor_analysis_screen.dart';
// import 'package:ai_hub/screens/leaderboard_screen.dart';
// import 'package:ai_hub/screens/report_generator_screen.dart';

// -----------------------------------------------------------------
// ⚠ TUMCHE API KEYS ITHE GLOBAL THEVA ⚠
// Saglya files madhe heach keys vaparale jatil.
// -----------------------------------------------------------------
const String newsDataApiKey =
    "NEWS_API_KEY_REDACTED"; // Tumcha NewsData.io API Key
const String huggingFaceToken = "HF_TOKEN_REDACTED";
const String geminiApiKey =
    "GEMINI_API_KEY_REDACTED"; // Tumcha HuggingFace Token (Bearer)
// -----------------------------------------------------------------

// --- App Theme Colors (Tumchya prompt pramane) ---
const Color kPrimaryColor = Color(0xFF4B0082); // Dark Purple
const Color kSecondaryColor = Color(0xFF0073FF); // Neon Blue (Gradient sathi)
const Color kAccentColor = Color(
  0xFF4FC3F7,
); // Electric Blue (Buttons/Highlights)
const Color kBgColor = Color(0xFFF8F8FA); // Light Gray-White
const Color kTextColor = Color(0xFF333333); // Dark Gray

class ExploreInnovation extends StatelessWidget {
  const ExploreInnovation({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Innovation Hub',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: kBgColor,
        primaryColor: kPrimaryColor,

        // ------------------------------------------------
        // 🎨 Font (Poppins) ani Text Theme
        // ------------------------------------------------
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ).apply(bodyColor: kTextColor, displayColor: kTextColor),

        // ------------------------------------------------
        // 🎨 AppBar Theme (Gradient pratyek screen madhe manually lavu)
        // ------------------------------------------------
        appBarTheme: AppBarTheme(
          // Default color (Gradient apan flexibleSpace madhe deu)
          backgroundColor: kPrimaryColor,
          elevation: 10.0,
          shadowColor: kSecondaryColor.withOpacity(0.3),
          titleTextStyle: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),

        // ------------------------------------------------
        // 🎨 Baki Colors
        // ------------------------------------------------
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
          primary: kPrimaryColor,
          secondary: kSecondaryColor,
          tertiary: kAccentColor,
          background: kBgColor,
        ),
      ),

      // ------------------------------------------------
      // 🧭 TUMCHA ROUTE MAP
      // App chi survat '/innovationHub' pasun hoil
      // ------------------------------------------------
      initialRoute: '/innovationHub',
      routes: {
        '/innovationHub': (context) => const InnovationHubScreen(),
        '/trendingTech': (context) => const TrendingTechScreen(),
        '/marketGapFinder': (context) => const MarketGapFinderScreen(),
        '/innovationTracker': (context) => const InnovationTrackerScreen(),
        '/competitorAnalysis': (context) => const CompetitorAnalysisScreen(),
        '/innovationLeaderboard':
            (context) => const InnovationLeaderboardScreen(),
        '/innovationReport': (context) => const InnovationReportScreen(),
      },
    );
  }
}

// -----------------------------------------------------------------
// Helper Widgets (Jya saglya project madhe lagtil)
// -----------------------------------------------------------------

// 1. Ek standardized Section Title
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24.0, bottom: 12.0, left: 4.0),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: kTextColor,
        ),
      ),
    );
  }
}

// 2. Ek standardized loading shimmer box
Widget buildShimmerBox({
  required double height,
  double? width,
  double radius = 8.0,
}) {
  return Container(
    height: height,
    width: width ?? double.infinity,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

// 3. Ek standardized Gradient Button
class GradientButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;
  final bool isLoading;

  const GradientButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.zero, // Important
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 5,
        shadowColor: kPrimaryColor.withOpacity(0.4),
      ),
      child: Ink(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [kPrimaryColor, kSecondaryColor],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          width: double.infinity,
          height: 50,
          alignment: Alignment.center,
          child:
              isLoading
                  ? const SizedBox(
                    height: 24,
                    width: 24,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                  : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(icon, color: Colors.white),
                      const SizedBox(width: 8),
                      Text(
                        text,
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
        ),
      ),
    );
  }
}
