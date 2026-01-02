// lib/utils/constants.dart

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class AppConstants {
  // App Info
  static const String appName = 'Talent Acquisition Portal';
  static const String appVersion = '1.0.0';

  // Date Formats
  static const String dateFormat = 'MMM dd, yyyy';
  static const String dateTimeFormat = 'MMM dd, yyyy hh:mm a';

  // Validation
  static const int minPasswordLength = 6;
  static const int maxDescriptionLength = 1000;

  // Pagination
  static const int defaultPageSize = 20;

  // Work Types
  static const List<String> workTypes = ['Hybrid', 'Remote', 'On-site'];

  // Experience Levels
  static const List<String> experienceLevels = [
    'Fresher (0-1 years)',
    'Junior (1-3 years)',
    'Mid-Level (3-5 years)',
    'Senior (5+ years)',
  ];

  // Difficulty Levels
  static const List<String> difficultyLevels = ['Easy', 'Medium', 'Hard'];

  // Test Types
  static const List<String> testTypes = [
    'DSA',
    'Aptitude',
    'Technical',
    'Mixed',
  ];

  // Placeholder Images (Optional: Could use a map for actual paths if implemented)
  static const IconData defaultCompanyLogoIcon = LucideIcons.building2;
}
