// lib/shared/company_data_store.dart

// We define a simple, unified Company model that holds the signup data.
import 'dart:io';

class CompanySignupModel {
  final String id;
  final String name;
  final String email;
  final String password; // Will store raw/hashed password
  String status; // 'pending' (initial), 'active', 'rejected'
  final List<String> requiredDocs;
  final File? logoFile;

  CompanySignupModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.status,
    required this.requiredDocs,
    this.logoFile,
  });
}

// Global list to hold all company signup requests.
// This acts as our mock database bridge between the two portals.
List<CompanySignupModel> mockCompanyDB = [];

// Helper to look up a company's status (used by the Auth Controller later)
String? getCompanyStatus(String email) {
  try {
    return mockCompanyDB.firstWhere((c) => c.email == email).status;
  } catch (e) {
    return null; // Company not found
  }
}
