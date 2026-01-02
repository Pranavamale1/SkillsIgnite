// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // 1. Student Model
// import 'dart:ui';

// class Student {
//   final int id;
//   final String name;
//   final String email;
//   final String department;
//   final int year;
//   final String status; // 'active', 'inactive', 'graduated'
//   final double cgpa;
//   final DateTime enrollmentDate;

//   Student({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.department,
//     required this.year,
//     required this.status,
//     required this.cgpa,
//     required this.enrollmentDate,
//   });

//   // Updated copyWith to handle all fields for editing
//   Student copyWith({String? status, String? name, String? email, String? department, int? year, double? cgpa, DateTime? enrollmentDate}) {
//     return Student(
//       id: id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       department: department ?? this.department,
//       year: year ?? this.year,
//       status: status ?? this.status,
//       cgpa: cgpa ?? this.cgpa,
//       enrollmentDate: enrollmentDate ?? this.enrollmentDate,
//     );
//   }
// }

// // 2. AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const textGradient = [
//     Color.fromARGB(255, 255, 255, 255),
//     Color.fromARGB(255, 255, 255, 247),
//   ];
//   static const primaryGradient = [
//     Color(0xFF6366F1),
//     Color(0xFF8B5CF6),
//   ]; // Blue/Purple
//   static const successGradient = [
//     Color(0xFF10B981),
//     Color(0xFF06D6A0),
//   ]; // Green (Completed)
//   static const warningGradient = [
//     Color(0xFFF59E0B),
//     Color(0xFFF97316),
//   ]; // Orange
//   static const infoGradient = [
//     Color(0xFF3B82F6),
//     Color(0xFF06B6D4),
//   ]; // Cyan/Blue
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
//   static List<Color> get purpleGradient => [
//     const Color(0xFF8B5CF6),
//     const Color(0xFFEC4899),
//   ]; // Purple/Pink
// }

// File: student_management_model.dart

import 'dart:ui';
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- Zaroori hai

// --- START: HELPER FUNCTION ---
// Yeh "3rd Year" (String) ko 3 (int) mein badalta hai
int _parseYearString(dynamic yearStr) {
  if (yearStr is! String) {
    return 1; // Default to year 1 agar data string nahi hai
  }
  // Simple check for the first digit
  if (yearStr.contains('1')) return 1;
  if (yearStr.contains('2')) return 2;
  if (yearStr.contains('3')) return 3;
  if (yearStr.contains('4')) return 4;
  return 1; // Fallback default
}
// --- END: HELPER FUNCTION ---

// 1. Student Model
class Student {
  final String id;
  final String name;
  final String email;
  final String department;
  final int year; // Yeh 'int' hi rahega
  final String status;
  final double cgpa;
  final DateTime enrollmentDate;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    required this.year,
    required this.status,
    required this.cgpa,
    required this.enrollmentDate,
  });

  // copyWith method
  Student copyWith({
    String? id,
    String? status,
    String? name,
    String? email,
    String? department,
    int? year,
    double? cgpa,
    DateTime? enrollmentDate,
  }) {
    return Student(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      department: department ?? this.department,
      year: year ?? this.year,
      status: status ?? this.status,
      cgpa: cgpa ?? this.cgpa,
      enrollmentDate: enrollmentDate ?? this.enrollmentDate,
    );
  }

  // --- 2. FACTORY CONSTRUCTOR (Firebase data ko parse karne ke liye) ---
  factory Student.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>? ?? {};

    // 'stats' map ko alag se nikaalein
    Map<String, dynamic> stats = data['stats'] as Map<String, dynamic>? ?? {};

    // Helper: Timestamp
    DateTime enrolled;
    if (data['enrollmentDate'] is Timestamp) {
      enrolled = (data['enrollmentDate'] as Timestamp).toDate();
    } else {
      enrolled = DateTime.now().subtract(const Duration(days: 365));
    }

    // Helper: CGPA
    double cgpa;
    if (data['cgpa'] is int) {
      cgpa = (data['cgpa'] as int).toDouble();
    } else if (data['cgpa'] is double) {
      cgpa = data['cgpa'];
    } else {
      cgpa = 8.28; // Default
    }

    // Year ko 'stats' map se read karein aur parse karein
    int year = _parseYearString(stats['year']);

    return Student(
      id: doc.id,
      name: data['fullName'] ?? 'Student Name',
      email: data['email'] ?? 'student@email.com',
      department: data['branch'] ?? 'CS', // Default 'CS'
      year: year, // Yahaan parsed 'int' value daalein
      status: data['status'] ?? 'active',
      cgpa: cgpa,
      enrollmentDate: enrolled,
    );
  }
}

// 2. AppTheme Placeholder
// (Yeh class yahaan rehne se koi problem nahi, kyonki screen file ise import kar legi)
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const textGradient = [
    Color.fromARGB(255, 255, 255, 255),
    Color.fromARGB(255, 255, 255, 247),
  ];
  static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
  static List<Color> get purpleGradient => [
    const Color(0xFF8B5CF6),
    const Color(0xFFEC4899),
  ];
}
