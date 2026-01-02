class Job {
  final String id;
  final String title;
  final String company;
  final String companyId;
  final String location;
  final String type; // full-time, part-time, internship, contract
  final String level; // entry, mid, senior
  final List<String> skills;
  final double? salary;
  final String? salaryRange;
  final String description;
  final List<String> requirements;
  final List<String> benefits;
  final DateTime datePosted;
  final DateTime? applicationDeadline;
  final String status; // active, closed, draft
  final int applicationsCount;
  final String? logoUrl;
  final bool isRemote;
  final bool isUrgent;
  final String category; // engineering, design, marketing, etc.

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.companyId,
    required this.location,
    required this.type,
    required this.level,
    required this.skills,
    this.salary,
    this.salaryRange,
    required this.description,
    required this.requirements,
    required this.benefits,
    required this.datePosted,
    this.applicationDeadline,
    required this.status,
    this.applicationsCount = 0,
    this.logoUrl,
    this.isRemote = false,
    this.isUrgent = false,
    required this.category,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      title: json['title'],
      company: json['company'],
      companyId: json['companyId'],
      location: json['location'],
      type: json['type'],
      level: json['level'],
      skills: List<String>.from(json['skills']),
      salary: json['salary']?.toDouble(),
      salaryRange: json['salaryRange'],
      description: json['description'],
      requirements: List<String>.from(json['requirements']),
      benefits: List<String>.from(json['benefits']),
      datePosted: DateTime.parse(json['datePosted']),
      applicationDeadline: json['applicationDeadline'] != null
          ? DateTime.parse(json['applicationDeadline'])
          : null,
      status: json['status'],
      applicationsCount: json['applicationsCount'] ?? 0,
      logoUrl: json['logoUrl'],
      isRemote: json['isRemote'] ?? false,
      isUrgent: json['isUrgent'] ?? false,
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company': company,
      'companyId': companyId,
      'location': location,
      'type': type,
      'level': level,
      'skills': skills,
      'salary': salary,
      'salaryRange': salaryRange,
      'description': description,
      'requirements': requirements,
      'benefits': benefits,
      'datePosted': datePosted.toIso8601String(),
      'applicationDeadline': applicationDeadline?.toIso8601String(),
      'status': status,
      'applicationsCount': applicationsCount,
      'logoUrl': logoUrl,
      'isRemote': isRemote,
      'isUrgent': isUrgent,
      'category': category,
    };
  }

  Job copyWith({
    String? id,
    String? title,
    String? company,
    String? companyId,
    String? location,
    String? type,
    String? level,
    List<String>? skills,
    double? salary,
    String? salaryRange,
    String? description,
    List<String>? requirements,
    List<String>? benefits,
    DateTime? datePosted,
    DateTime? applicationDeadline,
    String? status,
    int? applicationsCount,
    String? logoUrl,
    bool? isRemote,
    bool? isUrgent,
    String? category,
  }) {
    return Job(
      id: id ?? this.id,
      title: title ?? this.title,
      company: company ?? this.company,
      companyId: companyId ?? this.companyId,
      location: location ?? this.location,
      type: type ?? this.type,
      level: level ?? this.level,
      skills: skills ?? this.skills,
      salary: salary ?? this.salary,
      salaryRange: salaryRange ?? this.salaryRange,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      benefits: benefits ?? this.benefits,
      datePosted: datePosted ?? this.datePosted,
      applicationDeadline: applicationDeadline ?? this.applicationDeadline,
      status: status ?? this.status,
      applicationsCount: applicationsCount ?? this.applicationsCount,
      logoUrl: logoUrl ?? this.logoUrl,
      isRemote: isRemote ?? this.isRemote,
      isUrgent: isUrgent ?? this.isUrgent,
      category: category ?? this.category,
    );
  }
}