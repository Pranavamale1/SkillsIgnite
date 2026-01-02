import 'package:cloud_firestore/cloud_firestore.dart';

// --- ENUM ---
enum HackathonStatus { active, upcoming, completed, draft }

// --- HACKATHON PRIZES CLASS ---
class HackathonPrizes {
  final String first;
  final String second;
  final String third;

  HackathonPrizes({
    required this.first,
    required this.second,
    required this.third,
  });
  
  // Factory to create HackathonPrizes from a JSON map
  factory HackathonPrizes.fromJson(Map<String, dynamic> json) {
    return HackathonPrizes(
      first: json['first'] as String? ?? 'N/A',
      second: json['second'] as String? ?? 'N/A',
      third: json['third'] as String? ?? 'N/A',
    );
  }

  // Method to convert HackathonPrizes to a JSON map
  Map<String, dynamic> toJson() {
    return {'first': first, 'second': second, 'third': third};
  }

  // 💡 FIX: Implemented the index operator to correctly return a String
  String operator [](int other) {
    switch (other) {
      case 0:
        return first;
      case 1:
        return second;
      case 2:
        return third;
      default:
        // Must return a non-null String, so return a placeholder or throw.
        // Returning empty string is safer than throwing for display purposes.
        return ''; 
    }
  }
}

// --- HACKATHON TIMELINE CLASS ---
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
  
  // Factory to create HackathonTimeline from a JSON map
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

  // Method to convert HackathonTimeline to a JSON map
  Map<String, dynamic> toJson() {
    return {
      'regStart': Timestamp.fromDate(regStart),
      'regEnd': Timestamp.fromDate(regEnd),
      'subStart': Timestamp.fromDate(subStart),
      'subEnd': Timestamp.fromDate(subEnd),
      'judgStart': Timestamp.fromDate(judgStart),
      'results': Timestamp.fromDate(results),
    };
  }
}

// --- HACKATHON MAIN CLASS ---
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

  // Primary Constructor: Includes all fields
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
  
  // Helper function to convert status string to enum
  static HackathonStatus _statusFromString(String? status) {
    if (status == null) return HackathonStatus.draft;
    switch (status.toLowerCase()) {
      case 'active':
        return HackathonStatus.active;
      case 'upcoming':
        return HackathonStatus.upcoming;
      case 'completed':
        return HackathonStatus.completed;
      case 'draft':
      default:
        return HackathonStatus.draft;
    }
  }

  // Factory to create Hackathon from Firestore DocumentSnapshot
  factory Hackathon.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    if (data == null) {
      throw StateError('Cannot map data from null document ${doc.id}');
    }

    // Safely parse nested objects from JSON data
    final prizesJson = data['prizes'] as Map<String, dynamic>? ?? {};
    final timelineJson = data['timeline'] as Map<String, dynamic>? ?? {};

    return Hackathon(
      id: doc.id,
      title: data['title'] as String? ?? 'Untitled',
      tagline: data['tagline'] as String? ?? '',
      description: data['description'] as String? ?? '',
      
      // Instantiate nested model classes
      prizes: HackathonPrizes.fromJson(prizesJson),
      timeline: HackathonTimeline.fromJson(timelineJson), 

      mode: data['mode'] as String? ?? 'Online',
      branch: data['branch'] as String? ?? 'All',
      year: data['year'] as String? ?? 'All',
      
      skills: List<String>.from(data['skills'] as List? ?? []),
      teamSize: data['teamSize'] as int? ?? 1,
      rules: List<String>.from(data['rules'] as List? ?? []),
      judgingCriteria: List<String>.from(data['judgingCriteria'] as List? ?? []),
      
      status: _statusFromString(data['status'] as String?),
      participants: data['participants'] as int? ?? 0,
      
      postedDate: (data['postedDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      participantIds: List<String>.from(data['participantIds'] as List? ?? []),
    );
  }

  // Method to convert the Hackathon model to a JSON map for storage/serialization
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
      'postedDate': Timestamp.fromDate(postedDate),
      'participantIds': participantIds,
    };
  }

  // copyWith method (Useful for local state updates)
  Hackathon copyWith({
    String? id,
    String? title,
    String? tagline,
    String? description,
    HackathonPrizes? prizes,
    HackathonTimeline? timeline,
    String? mode, 
    String? branch,
    String? year,
    List<String>? skills,
    int? teamSize,
    List<String>? rules,
    List<String>? judgingCriteria,
    HackathonStatus? status,
    int? participants,
    DateTime? postedDate,
    List<String>? participantIds, 
  }) {
    return Hackathon(
      id: id ?? this.id,
      title: title ?? this.title,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      prizes: prizes ?? this.prizes,
      timeline: timeline ?? this.timeline,
      mode: mode ?? this.mode,
      branch: branch ?? this.branch,
      year: year ?? this.year,
      skills: skills ?? this.skills,
      teamSize: teamSize ?? this.teamSize,
      rules: rules ?? this.rules,
      judgingCriteria: judgingCriteria ?? this.judgingCriteria,
      status: status ?? this.status,
      participants: participants ?? this.participants,
      postedDate: postedDate ?? this.postedDate,
      participantIds: participantIds ?? this.participantIds, 
    );
  }
}