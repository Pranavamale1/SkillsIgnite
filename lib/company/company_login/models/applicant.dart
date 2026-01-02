class Applicant {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String college;
  final String branch;
  final String degree;
  final String year;
  final double cgpa;
  final String address;
  final String appliedFor;
  final ApplicantStatus status;
  final List<String> skills;
  final List<Certification> certifications;
  final List<Experience> experience;
  final List<Project> projects;

  Applicant({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.college,
    required this.branch,
    required this.degree,
    required this.year,
    required this.cgpa,
    required this.address,
    required this.appliedFor,
    required this.status,
    required this.skills,
    required this.certifications,
    required this.experience,
    required this.projects,
  });

  Applicant copyWith({
    String? id,
    String? name,
    String? email,
    String? phone,
    String? college,
    String? branch,
    String? degree,
    String? year,
    double? cgpa,
    String? address,
    String? appliedFor,
    ApplicantStatus? status,
    List<String>? skills,
    List<Certification>? certifications,
    List<Experience>? experience,
    List<Project>? projects,
  }) {
    return Applicant(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      college: college ?? this.college,
      branch: branch ?? this.branch,
      degree: degree ?? this.degree,
      year: year ?? this.year,
      cgpa: cgpa ?? this.cgpa,
      address: address ?? this.address,
      appliedFor: appliedFor ?? this.appliedFor,
      status: status ?? this.status,
      skills: skills ?? this.skills,
      certifications: certifications ?? this.certifications,
      experience: experience ?? this.experience,
      projects: projects ?? this.projects,
    );
  }
}

class Certification {
  final String name;
  final String issuer;
  final String year;

  Certification({required this.name, required this.issuer, required this.year});
}

class Experience {
  final String role;
  final String company;
  final String duration;
  final String description;

  Experience({
    required this.role,
    required this.company,
    required this.duration,
    required this.description,
  });
}

class Project {
  final String name;
  final String tech;
  final String description;

  Project({required this.name, required this.tech, required this.description});
}

enum ApplicantStatus {
  underReview,
  shortlisted,
  interviewScheduled,
  rejected,
  hired,
}

extension ApplicantStatusExtension on ApplicantStatus {
  String get displayName {
    switch (this) {
      case ApplicantStatus.underReview:
        return 'Under Review';
      case ApplicantStatus.shortlisted:
        return 'Shortlisted';
      case ApplicantStatus.interviewScheduled:
        return 'Interview Scheduled';
      case ApplicantStatus.rejected:
        return 'Rejected';
      case ApplicantStatus.hired:
        return 'Hired';
    }
  }
}
