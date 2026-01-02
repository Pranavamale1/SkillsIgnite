// class Hackathon {
//   final String id;
//   final String title;
//   final String organizer;
//   final String organizerId;
//   final String description;
//   final String theme;
//   final List<String> categories;
//   final DateTime startDate;
//   final DateTime endDate;
//   final DateTime registrationDeadline;
//   final String mode; // online, offline, hybrid
//   final String? location;
//   final String? venue;
//   final double? prizeMoney;
//   final List<Prize> prizes;
//   final int maxTeamSize;
//   final int minTeamSize;
//   final List<String> eligibilityCriteria;
//   final List<String> rules;
//   final List<String> technologies;
//   final List<String> sponsors;
//   final String status; // upcoming, ongoing, completed, cancelled
//   final int registrationsCount;
//   final int maxParticipants;
//   final String? bannerUrl;
//   final String? logoUrl;
//   final List<String> judges;
//   final List<String> mentors;
//   final String difficulty; // beginner, intermediate, advanced
//   final bool isFeatured;

//   Hackathon({
//     required this.id,
//     required this.title,
//     required this.organizer,
//     required this.organizerId,
//     required this.description,
//     required this.theme,
//     required this.categories,
//     required this.startDate,
//     required this.endDate,
//     required this.registrationDeadline,
//     required this.mode,
//     this.location,
//     this.venue,
//     this.prizeMoney,
//     required this.prizes,
//     this.maxTeamSize = 4,
//     this.minTeamSize = 1,
//     required this.eligibilityCriteria,
//     required this.rules,
//     required this.technologies,
//     required this.sponsors,
//     required this.status,
//     this.registrationsCount = 0,
//     this.maxParticipants = 500,
//     this.bannerUrl,
//     this.logoUrl,
//     required this.judges,
//     required this.mentors,
//     this.difficulty = 'intermediate',
//     this.isFeatured = false,
//   });

//   factory Hackathon.fromJson(Map<String, dynamic> json) {
//     return Hackathon(
//       id: json['id'],
//       title: json['title'],
//       organizer: json['organizer'],
//       organizerId: json['organizerId'],
//       description: json['description'],
//       theme: json['theme'],
//       categories: List<String>.from(json['categories']),
//       startDate: DateTime.parse(json['startDate']),
//       endDate: DateTime.parse(json['endDate']),
//       registrationDeadline: DateTime.parse(json['registrationDeadline']),
//       mode: json['mode'],
//       location: json['location'],
//       venue: json['venue'],
//       prizeMoney: json['prizeMoney']?.toDouble(),
//       prizes: (json['prizes'] as List).map((e) => Prize.fromJson(e)).toList(),
//       maxTeamSize: json['maxTeamSize'] ?? 4,
//       minTeamSize: json['minTeamSize'] ?? 1,
//       eligibilityCriteria: List<String>.from(json['eligibilityCriteria']),
//       rules: List<String>.from(json['rules']),
//       technologies: List<String>.from(json['technologies']),
//       sponsors: List<String>.from(json['sponsors']),
//       status: json['status'],
//       registrationsCount: json['registrationsCount'] ?? 0,
//       maxParticipants: json['maxParticipants'] ?? 500,
//       bannerUrl: json['bannerUrl'],
//       logoUrl: json['logoUrl'],
//       judges: List<String>.from(json['judges']),
//       mentors: List<String>.from(json['mentors']),
//       difficulty: json['difficulty'] ?? 'intermediate',
//       isFeatured: json['isFeatured'] ?? false,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'title': title,
//       'organizer': organizer,
//       'organizerId': organizerId,
//       'description': description,
//       'theme': theme,
//       'categories': categories,
//       'startDate': startDate.toIso8601String(),
//       'endDate': endDate.toIso8601String(),
//       'registrationDeadline': registrationDeadline.toIso8601String(),
//       'mode': mode,
//       'location': location,
//       'venue': venue,
//       'prizeMoney': prizeMoney,
//       'prizes': prizes.map((e) => e.toJson()).toList(),
//       'maxTeamSize': maxTeamSize,
//       'minTeamSize': minTeamSize,
//       'eligibilityCriteria': eligibilityCriteria,
//       'rules': rules,
//       'technologies': technologies,
//       'sponsors': sponsors,
//       'status': status,
//       'registrationsCount': registrationsCount,
//       'maxParticipants': maxParticipants,
//       'bannerUrl': bannerUrl,
//       'logoUrl': logoUrl,
//       'judges': judges,
//       'mentors': mentors,
//       'difficulty': difficulty,
//       'isFeatured': isFeatured,
//     };
//   }
// }

// class Prize {
//   final String position;
//   final double amount;
//   final String description;
//   final String? additional;

//   Prize({
//     required this.position,
//     required this.amount,
//     required this.description,
//     this.additional,
//   });

//   factory Prize.fromJson(Map<String, dynamic> json) {
//     return Prize(
//       position: json['position'],
//       amount: json['amount'].toDouble(),
//       description: json['description'],
//       additional: json['additional'],
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'position': position,
//       'amount': amount,
//       'description': description,
//       'additional': additional,
//     };
//   }
// }
import 'package:cloud_firestore/cloud_firestore.dart';

class Hackathon {
  final String id;
  final String title;
  final String tagline;
  final String description;
  final HackathonPrizes prizes;
  final HackathonTimeline timeline;
  final String mode;
  final String branch;
  final String year;
  final List<String> skills;
  final int teamSize;
  final List<String> rules;
  final List<String> judgingCriteria;
  final HackathonStatus status;
  final int participants;
  final DateTime postedDate;
  final List<String> participantIds;

  Hackathon({
    required this.id,
    required this.title,
    required this.tagline,
    required this.description,
    required this.prizes,
    required this.timeline,
    required this.mode,
    required this.branch,
    required this.year,
    required this.skills,
    required this.teamSize,
    required this.rules,
    required this.judgingCriteria,
    required this.status,
    required this.participants,
    required this.postedDate,
    required this.participantIds,
  });

  factory Hackathon.fromJson(Map<String, dynamic> json) {
    return Hackathon(
      id: json['id'] as String,
      title: json['title'] as String,
      tagline: json['tagline'] as String,
      description: json['description'] as String,
      prizes: HackathonPrizes.fromJson(json['prizes']),
      timeline: HackathonTimeline.fromJson(json['timeline']),
      mode: json['mode'] as String,
      branch: json['branch'] as String,
      year: json['year'] as String,
      skills: List<String>.from(json['skills'] ?? []),
      teamSize: json['teamSize'] as int,
      rules: List<String>.from(json['rules'] ?? []),
      judgingCriteria: List<String>.from(json['judgingCriteria'] ?? []),
      status: HackathonStatus.values.firstWhere(
        (e) => e.toString() == 'HackathonStatus.' + (json['status'] as String),
        orElse: () => HackathonStatus.draft,
      ),
      participants: json['participants'] as int? ?? 0,
      postedDate: (json['postedDate'] as Timestamp).toDate(),
      participantIds: List<String>.from(json['participantIds'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'tagline': tagline,
      'description': description,
      'prizes': prizes.toJson(),
      'timeline': timeline.toJson(),
      'mode': mode,
      'branch': branch,
      'year': year,
      'skills': skills,
      'teamSize': teamSize,
      'rules': rules,
      'judgingCriteria': judgingCriteria,
      'status': status.toString().split('.').last,
      'participants': participants,
      'postedDate': postedDate,
      'participantIds': participantIds,
    };
  }
}

// Enum for HackathonStatus
enum HackathonStatus { draft, active, upcoming, completed }

// HackathonPrizes class to hold prize info
class HackathonPrizes {
  final String first;
  final String second;
  final String third;

  HackathonPrizes({
    required this.first,
    required this.second,
    required this.third,
  });

  factory HackathonPrizes.fromJson(Map<String, dynamic> json) {
    return HackathonPrizes(
      first: json['first'] ?? '',
      second: json['second'] ?? '',
      third: json['third'] ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'first': first,
    'second': second,
    'third': third,
  };
}

// HackathonTimeline class to hold timeline info
class HackathonTimeline {
  final DateTime regStart;
  final DateTime regEnd;
  final DateTime subStart;
  final DateTime subEnd;
  final DateTime judgStart;
  final DateTime results;

  HackathonTimeline({
    required this.regStart,
    required this.regEnd,
    required this.subStart,
    required this.subEnd,
    required this.judgStart,
    required this.results,
  });

  factory HackathonTimeline.fromJson(Map<String, dynamic> json) {
    return HackathonTimeline(
      regStart: (json['regStart'] as Timestamp).toDate(),
      regEnd: (json['regEnd'] as Timestamp).toDate(),
      subStart: (json['subStart'] as Timestamp).toDate(),
      subEnd: (json['subEnd'] as Timestamp).toDate(),
      judgStart: (json['judgStart'] as Timestamp).toDate(),
      results: (json['results'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'regStart': regStart,
      'regEnd': regEnd,
      'subStart': subStart,
      'subEnd': subEnd,
      'judgStart': judgStart,
      'results': results,
    };
  }
}
