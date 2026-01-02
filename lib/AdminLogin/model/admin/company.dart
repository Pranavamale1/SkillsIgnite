// lib/model/admin/company.dart

class Company {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String industry;
  final String size;
  final String location;
  final String description;
  final String status; // e.g., 'active', 'pending', 'suspended'
  final DateTime registrationDate;
  final bool isVerified;
  final double rating;
  final int totalJobs;
  final int activeJobs;
  final int totalHires;
  final int foundedYear;
  final String headquarters;
  final String employees; // e.g., '100-500'
  final List<String> benefits;
  final Map<String, String> socialLinks;
  final DateTime joinDate;
  final int employeeCount;

  Company({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.industry,
    required this.size,
    required this.location,
    required this.description,
    required this.status,
    required this.registrationDate,
    required this.isVerified,
    required this.rating,
    required this.totalJobs,
    required this.activeJobs,
    required this.totalHires,
    required this.foundedYear,
    required this.headquarters,
    required this.employees,
    required this.benefits,
    required this.socialLinks,
    required this.joinDate,
    required this.employeeCount,
  });

  // Required for updating status in _updateCompanyStatus
  Company copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? website,
    String? industry,
    String? size,
    String? location,
    String? description,
    String? status,
    DateTime? registrationDate,
    bool? isVerified,
    double? rating,
    int? totalJobs,
    int? activeJobs,
    int? totalHires,
    int? foundedYear,
    String? headquarters,
    String? employees,
    List<String>? benefits,
    Map<String, String>? socialLinks,
    DateTime? joinDate,
    int? employeeCount,
  }) {
    return Company(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      industry: industry ?? this.industry,
      size: size ?? this.size,
      location: location ?? this.location,
      description: description ?? this.description,
      status: status ?? this.status,
      registrationDate: registrationDate ?? this.registrationDate,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalJobs: totalJobs ?? this.totalJobs,
      activeJobs: activeJobs ?? this.activeJobs,
      totalHires: totalHires ?? this.totalHires,
      foundedYear: foundedYear ?? this.foundedYear,
      headquarters: headquarters ?? this.headquarters,
      employees: employees ?? this.employees,
      benefits: benefits ?? this.benefits,
      socialLinks: socialLinks ?? this.socialLinks,
      joinDate: joinDate ?? this.joinDate,
      employeeCount: employeeCount ?? this.employeeCount,
    );
  }
}