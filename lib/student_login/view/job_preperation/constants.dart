// import 'package:flutter/material.dart';

// // --- Colors ---
// const Color kPrimaryColor = Color(0xFFFFFFFF); // Pure White Background
// const Color kAccentColor = Color.fromARGB(255, 6, 37, 83); // Royal Blue
// const Color kAccentDark = Color.fromARGB(
//   255,
//   6,
//   37,
//   83,
// ); // Darker Blue for Gradient
// const Color kCardBackground = Color(0xFFF5F6FA); // Soft Gray Card Background
// const Color kTextColor = Color(0xFF222222); // Dark Gray Text
// const Color kMutedTextColor = Color(0xFF666666); // Muted Gray Text
// const Color kSuccessColor = Color(0xFF22C55E); // Green
// const Color kErrorColor = Color(0xFFEF4444); // Red
// const Color kWarningColor = Color(0xFFFFC107); // Yellow/Amber
// const Color kVioletColor = Color(0xFF7C3AED); // Violet for Q&A

// // --- Constants ---
// const BorderRadius kBorderRadius = BorderRadius.all(Radius.circular(20));
// const double kCardElevation = 8.0;
// const EdgeInsets kContentPadding = EdgeInsets.all(20.0);

// // Main Gradient for Titles/Buttons
// const LinearGradient kPrimaryGradient = LinearGradient(
//   colors: [kAccentColor, kAccentDark],
//   begin: Alignment.topLeft,
//   end: Alignment.bottomRight,
// );

// // Placeholder for API Key (Not used in mock)
// const String GEMINI_API_KEY = 'GEMINI_API_KEY_REDACTED';

import 'package:flutter/material.dart';

// --- Core Colors ---
const Color kPrimaryColor = Color(0xFFFFFFFF); // Pure White Background
const Color kTextColor = Color(0xFF222222); // Dark Gray Text
const Color kMutedTextColor = Color(0xFF666666); // Muted Gray Text

// --- Theme Accent Colors ---
const Color kAccentColor = Color.fromARGB(
  255,
  6,
  37,
  83,
); // Royal Blue / Dark Purple Tone
const Color kAccentDark = Color.fromARGB(
  255,
  3,
  20,
  45,
); // Darker version for gradient

// --- Utility Colors ---
const Color kCardBackground = Color(0xFFF5F6FA); // Soft Gray for Cards
const Color kSuccessColor = Color(0xFF22C55E); // Green (Success)
const Color kErrorColor = Color(0xFFEF4444); // Red (Error)
const Color kWarningColor = Color(0xFFFFC107); // Yellow/Amber (Warning)
const Color kVioletColor = Color(
  0xFF7C3AED,
); // Soft Violet for Highlights / Q&A

// --- UI Constants ---
const BorderRadius kBorderRadius = BorderRadius.all(Radius.circular(20));
const double kCardElevation = 8.0;
const EdgeInsets kContentPadding = EdgeInsets.all(20.0);

// --- Main Gradient for Buttons / Titles ---
const LinearGradient kPrimaryGradient = LinearGradient(
  colors: [kAccentColor, kAccentDark],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// --- API Key Placeholder (Remove in Production) ---
const String GEMINI_API_KEY = 'GEMINI_API_KEY_REDACTED';
