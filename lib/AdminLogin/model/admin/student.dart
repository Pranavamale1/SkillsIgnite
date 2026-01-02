class Student {
  final int id;
  final String name;
  final String email;
  final String university;
  final String course;
  final int year;
  final double gpa;
  final String status;
  final DateTime joinDate;
  final List<String> skills;
  final String? profileImage;

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.university,
    required this.course,
    required this.year,
    required this.gpa,
    required this.status,
    required this.joinDate,
    required this.skills,
    this.profileImage,
  });

  factory Student.fromJson(Map<String, dynamic> json) {
    return Student(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      university: json['university'],
      course: json['course'],
      year: json['year'],
      gpa: json['gpa'].toDouble(),
      status: json['status'],
      joinDate: DateTime.parse(json['joinDate']),
      skills: List<String>.from(json['skills']),
      profileImage: json['profileImage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'university': university,
      'course': course,
      'year': year,
      'gpa': gpa,
      'status': status,
      'joinDate': joinDate.toIso8601String(),
      'skills': skills,
      'profileImage': profileImage,
    };
  }
}