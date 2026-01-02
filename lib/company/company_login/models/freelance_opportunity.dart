// class FreelanceOpportunity {
//   final String id;
//   final CompanyInfo companyInfo;
//   final String title;
//   final String description;
//   final List<String> skills;
//   final String category;
//   final String workType;
//   final String employmentType;
//   final Timeline timeline;
//   final Payment payment;
//   final Eligibility eligibility;
//   final ApplicationSettings applicationSettings;
//   final FreelanceStatus status;
//   final int applicants;
//   final DateTime postedDate;

//   FreelanceOpportunity({
//     required this.id,
//     required this.companyInfo,
//     required this.title,
//     required this.description,
//     required this.skills,
//     required this.category,
//     required this.workType,
//     required this.employmentType,
//     required this.timeline,
//     required this.payment,
//     required this.eligibility,
//     required this.applicationSettings,
//     required this.status,
//     required this.applicants,
//     required this.postedDate,
//   });
// }

// class CompanyInfo {
//   final String logo;
//   final String name;
//   final String email;

//   CompanyInfo({required this.logo, required this.name, required this.email});
// }

// class Timeline {
//   final DateTime startDate;
//   final DateTime endDate;
//   final int hoursPerWeek;

//   Timeline({
//     required this.startDate,
//     required this.endDate,
//     required this.hoursPerWeek,
//   });
// }

// class Payment {
//   final String type;
//   final String amount;
//   final String mode;

//   Payment({required this.type, required this.amount, required this.mode});
// }

// class Eligibility {
//   final String education;
//   final String location;
//   final String experience;

//   Eligibility({
//     required this.education,
//     required this.location,
//     required this.experience,
//   });
// }

// class ApplicationSettings {
//   final int openings;
//   final DateTime lastDate;
//   final List<String> documents;
//   final List<String> screeningQuestions;

//   ApplicationSettings({
//     required this.openings,
//     required this.lastDate,
//     required this.documents,
//     required this.screeningQuestions,
//   });
// }

// enum FreelanceStatus { active, closed, draft }

import 'package:cloud_firestore/cloud_firestore.dart';

class FreelanceOpportunity {
  final String id;
  final CompanyInfo companyInfo;
  final String title;
  final String description;
  final List<String> skills;
  final String category;
  final String workType;
  final String employmentType;
  final Timeline timeline;
  final Payment payment;
  final Eligibility eligibility;
  final ApplicationSettings applicationSettings;
  final FreelanceStatus status;
  final int applicants;
  final DateTime postedDate;

  FreelanceOpportunity({
    required this.id,
    required this.companyInfo,
    required this.title,
    required this.description,
    required this.skills,
    required this.category,
    required this.workType,
    required this.employmentType,
    required this.timeline,
    required this.payment,
    required this.eligibility,
    required this.applicationSettings,
    required this.status,
    required this.applicants,
    required this.postedDate,
  });

  factory FreelanceOpportunity.fromJson(Map<String, dynamic> json) {
    return FreelanceOpportunity(
      id: json['id'],
      companyInfo: CompanyInfo.fromJson(json['companyInfo']),
      title: json['title'],
      description: json['description'],
      skills: List<String>.from(json['skills']),
      category: json['category'],
      workType: json['workType'],
      employmentType: json['employmentType'],
      timeline: Timeline.fromJson(json['timeline']),
      payment: Payment.fromJson(json['payment']),
      eligibility: Eligibility.fromJson(json['eligibility']),
      applicationSettings: ApplicationSettings.fromJson(
        json['applicationSettings'],
      ),
      status: FreelanceStatus.values.firstWhere(
        (e) => e.toString() == 'FreelanceStatus.' + json['status'],
      ),
      applicants: json['applicants'],
      postedDate: (json['postedDate'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyInfo': companyInfo.toJson(),
      'title': title,
      'description': description,
      'skills': skills,
      'category': category,
      'workType': workType,
      'employmentType': employmentType,
      'timeline': timeline.toJson(),
      'payment': payment.toJson(),
      'eligibility': eligibility.toJson(),
      'applicationSettings': applicationSettings.toJson(),
      'status': status.toString().split('.').last,
      'applicants': applicants,
      'postedDate': postedDate,
    };
  }
}

class CompanyInfo {
  final String logo;
  final String name;
  final String email;

  CompanyInfo({required this.logo, required this.name, required this.email});

  factory CompanyInfo.fromJson(Map<String, dynamic> json) {
    return CompanyInfo(
      logo: json['logo'],
      name: json['name'],
      email: json['email'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'logo': logo, 'name': name, 'email': email};
  }
}

class Timeline {
  final DateTime startDate;
  final DateTime endDate;
  final int hoursPerWeek;

  Timeline({
    required this.startDate,
    required this.endDate,
    required this.hoursPerWeek,
  });

  factory Timeline.fromJson(Map<String, dynamic> json) {
    return Timeline(
      startDate: (json['startDate'] as Timestamp).toDate(),
      endDate: (json['endDate'] as Timestamp).toDate(),
      hoursPerWeek: json['hoursPerWeek'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'startDate': startDate,
      'endDate': endDate,
      'hoursPerWeek': hoursPerWeek,
    };
  }
}

class Payment {
  final String type;
  final String amount;
  final String mode;

  Payment({required this.type, required this.amount, required this.mode});

  factory Payment.fromJson(Map<String, dynamic> json) {
    return Payment(
      type: json['type'],
      amount: json['amount'],
      mode: json['mode'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'type': type, 'amount': amount, 'mode': mode};
  }
}

class Eligibility {
  final String education;
  final String location;
  final String experience;

  Eligibility({
    required this.education,
    required this.location,
    required this.experience,
  });

  factory Eligibility.fromJson(Map<String, dynamic> json) {
    return Eligibility(
      education: json['education'],
      location: json['location'],
      experience: json['experience'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'education': education,
      'location': location,
      'experience': experience,
    };
  }
}

class ApplicationSettings {
  final int openings;
  final DateTime lastDate;
  final List<String> documents;
  final List<String> screeningQuestions;

  ApplicationSettings({
    required this.openings,
    required this.lastDate,
    required this.documents,
    required this.screeningQuestions,
  });

  factory ApplicationSettings.fromJson(Map<String, dynamic> json) {
    return ApplicationSettings(
      openings: json['openings'],
      lastDate: (json['lastDate'] as Timestamp).toDate(),
      documents: List<String>.from(json['documents']),
      screeningQuestions: List<String>.from(json['screeningQuestions']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'openings': openings,
      'lastDate': lastDate,
      'documents': documents,
      'screeningQuestions': screeningQuestions,
    };
  }
}

enum FreelanceStatus { active, closed, draft }


