// class Job {
//   final String id;
//   final String title;
//   final String workType;
//   final String experienceLevel;
//   final String description;
//   // Eligibility Fields
//   final String college;
//   final String branch;
//   final String year;
//   final double cgpa;
//   final List<String> skills;
//   // Compensation and Timeline
//   final String minSalary;
//   final String maxSalary;
//   final int duration; // Posting duration in days
//   final JobStatus status;
//   final int applicants;
//   final DateTime postedDate;

//   Job({
//     required this.id,
//     required this.title,
//     required this.workType,
//     required this.experienceLevel,
//     required this.description,
//     required this.college,
//     required this.branch,
//     required this.year,
//     required this.cgpa,
//     required this.skills,
//     required this.minSalary,
//     required this.maxSalary,
//     required this.duration,
//     required this.status,
//     required this.applicants,
//     required this.postedDate,
//   });

//   Job copyWith({
//     String? id,
//     String? title,
//     String? workType,
//     String? experienceLevel,
//     String? description,
//     String? college,
//     String? branch,
//     String? year,
//     double? cgpa,
//     List<String>? skills,
//     String? minSalary,
//     String? maxSalary,
//     int? duration,
//     JobStatus? status,
//     int? applicants,
//     DateTime? postedDate,
//   }) {
//     return Job(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       workType: workType ?? this.workType,
//       experienceLevel: experienceLevel ?? this.experienceLevel,
//       description: description ?? this.description,
//       college: college ?? this.college,
//       branch: branch ?? this.branch,
//       year: year ?? this.year,
//       cgpa: cgpa ?? this.cgpa,
//       skills: skills ?? this.skills,
//       minSalary: minSalary ?? this.minSalary,
//       maxSalary: maxSalary ?? this.maxSalary,
//       duration: duration ?? this.duration,
//       status: status ?? this.status,
//       applicants: applicants ?? this.applicants,
//       postedDate: postedDate ?? this.postedDate,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'workType': workType,
//       'experienceLevel': experienceLevel,
//       'description': description,
//       'college': college,
//       'branch': branch,
//       'year': year,
//       'cgpa': cgpa,
//       'skills': skills,
//       'minSalary': minSalary,
//       'maxSalary': maxSalary,
//       'duration': duration,
//       'status': status.toString().split('.').last,
//       'applicants': applicants,
//       'postedDate': postedDate.toIso8601String(),
//     };
//   }

//   factory Job.fromJson(Map<String, dynamic> json) {
//     return Job(
//       id: json['id'],
//       title: json['title'],
//       workType: json['workType'],
//       experienceLevel: json['experienceLevel'],
//       description: json['description'],
//       college: json['college'],
//       branch: json['branch'],
//       year: json['year'],
//       cgpa: json['cgpa'].toDouble(),
//       skills: List<String>.from(json['skills']),
//       minSalary: json['minSalary'],
//       maxSalary: json['maxSalary'],
//       duration: json['duration'],
//       status: JobStatus.values.firstWhere(
//         (e) => e.toString().split('.').last == json['status'],
//       ),
//       applicants: json['applicants'],
//       postedDate: DateTime.parse(json['postedDate']),
//     );
//   }
// }

// enum JobStatus { active, closed, draft }

enum JobStatus { active, closed, draft }

class Job {
  final String id;
  final String title;
  final String workType;
  final String experienceLevel;
  final String description;
  // Eligibility Fields
  final String college;
  final String branch;
  final String year;
  final double cgpa;
  final List<String> skills;
  // Compensation and Timeline
  final String minSalary;
  final String maxSalary;
  final int duration; // Posting duration in days
  final JobStatus status;
  final int applicants;
  final DateTime postedDate;

  Job({
    required this.id,
    required this.title,
    required this.workType,
    required this.experienceLevel,
    required this.description,
    required this.college,
    required this.branch,
    required this.year,
    required this.cgpa,
    required this.skills,
    required this.minSalary,
    required this.maxSalary,
    required this.duration,
    required this.status,
    required this.applicants,
    required this.postedDate,
  });

  Job copyWith({
    String? id,
    String? title,
    String? workType,
    String? experienceLevel,
    String? description,
    String? college,
    String? branch,
    String? year,
    double? cgpa,
    List<String>? skills,
    String? minSalary,
    String? maxSalary,
    int? duration,
    JobStatus? status,
    int? applicants,
    DateTime? postedDate,
  }) {
    return Job(
      id: id ?? this.id,
      title: title ?? this.title,
      workType: workType ?? this.workType,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      description: description ?? this.description,
      college: college ?? this.college,
      branch: branch ?? this.branch,
      year: year ?? this.year,
      cgpa: cgpa ?? this.cgpa,
      skills: skills ?? this.skills,
      minSalary: minSalary ?? this.minSalary,
      maxSalary: maxSalary ?? this.maxSalary,
      duration: duration ?? this.duration,
      status: status ?? this.status,
      applicants: applicants ?? this.applicants,
      postedDate: postedDate ?? this.postedDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'workType': workType,
      'experienceLevel': experienceLevel,
      'description': description,
      'college': college,
      'branch': branch,
      'year': year,
      'cgpa': cgpa,
      'skills': skills,
      'minSalary': minSalary,
      'maxSalary': maxSalary,
      'duration': duration,
      'status': status.toString().split('.').last,
      'applicants': applicants,
      'postedDate': postedDate.toIso8601String(),
    };
  }

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'],
      title: json['title'],
      workType: json['workType'],
      experienceLevel: json['experienceLevel'],
      description: json['description'],
      college: json['college'],
      branch: json['branch'],
      year: json['year'],
      cgpa: json['cgpa'].toDouble(),
      skills: List<String>.from(json['skills']),
      minSalary: json['minSalary'],
      maxSalary: json['maxSalary'],
      duration: json['duration'],
      status: JobStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
      ),
      applicants: json['applicants'],
      postedDate: DateTime.parse(json['postedDate']),
    );
  }
}
