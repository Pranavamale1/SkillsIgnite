import 'package:cloud_firestore/cloud_firestore.dart'; // NAYA IMPORT

enum PitchStatus { pending, shortlisted, approved, rejected, funded }

enum PitchCategory {
  aiMl,
  iot,
  webMobile,
  fintech,
  healthtech,
  edtech,
  greentech,
  blockchain,
}

extension PitchCategoryExtension on PitchCategory {
  String get displayName {
    switch (this) {
      case PitchCategory.aiMl:
        return 'AI/ML';
      case PitchCategory.iot:
        return 'IoT';
      case PitchCategory.webMobile:
        return 'Web/Mobile';
      case PitchCategory.fintech:
        return 'FinTech';
      case PitchCategory.healthtech:
        return 'HealthTech';
      case PitchCategory.edtech:
        return 'EdTech';
      case PitchCategory.greentech:
        return 'GreenTech';
      case PitchCategory.blockchain:
        return 'Blockchain';
    }
  }
}

class Pitch {
  final String id;
  final String studentId;
  final String studentName;
  final String institutionName;
  final String title;
  final String tagline;
  final String description;
  final PitchCategory category;
  final double fundingRequested;
  final PitchStatus status;
  final String? pitchDeckUrl;
  final String? videoUrl;
  final String? aiSummary;
  final List<String> teamMembers;
  final DateTime createdAt;
  final int views;
  final List<String> shortlistedBy;
  final String? fundedBy;
  final String? fundedByCompany;
  final double? fundedAmount;

  Pitch({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.institutionName,
    required this.title,
    required this.tagline,
    required this.description,
    required this.category,
    required this.fundingRequested,
    required this.status,
    this.pitchDeckUrl,
    this.videoUrl,
    this.aiSummary,
    this.teamMembers = const [],
    required this.createdAt,
    this.views = 0,
    this.shortlistedBy = const [],
    this.fundedBy,
    this.fundedByCompany,
    this.fundedAmount,
  });

  factory Pitch.fromJson(Map<String, dynamic> json) {
    return Pitch(
      id: json['id'],
      studentId: json['studentId'],
      studentName: json['studentName'],
      institutionName: json['institutionName'],
      title: json['title'],
      tagline: json['tagline'],
      description: json['description'],
      category: PitchCategory.values.firstWhere(
        (e) => e.toString() == 'PitchCategory.${json['category']}',
        orElse: () => PitchCategory.webMobile, // Default value
      ),
      fundingRequested: (json['fundingRequested'] ?? 0).toDouble(),
      status: PitchStatus.values.firstWhere(
        (e) => e.toString() == 'PitchStatus.${json['status']}',
        orElse: () => PitchStatus.pending, // Default value
      ),
      pitchDeckUrl: json['pitchDeckUrl'],
      videoUrl: json['videoUrl'],
      aiSummary: json['aiSummary'],
      teamMembers: List<String>.from(json['teamMembers'] ?? []),
      // --- YEH LINE UPDATE HUI HAI ---
      createdAt: (json['createdAt'] as Timestamp? ?? Timestamp.now()).toDate(),
      // --- END UPDATE ---
      views: json['views'] ?? 0,
      shortlistedBy: List<String>.from(json['shortlistedBy'] ?? []),
      fundedBy: json['fundedBy'],
      fundedByCompany: json['fundedByCompany'],
      fundedAmount: json['fundedAmount']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'studentName': studentName,
      'institutionName': institutionName,
      'title': title,
      'tagline': tagline,
      'description': description,
      'category': category.toString().split('.').last,
      'fundingRequested': fundingRequested,
      'status': status.toString().split('.').last,
      'pitchDeckUrl': pitchDeckUrl,
      'videoUrl': videoUrl,
      'aiSummary': aiSummary,
      'teamMembers': teamMembers,
      'createdAt':
          FieldValue.serverTimestamp(), // NAYA CHANGE: Server time use karega
      'views': views,
      'shortlistedBy': shortlistedBy,
      'fundedBy': fundedBy,
      'fundedByCompany': fundedByCompany,
      'fundedAmount': fundedAmount,
    };
  }

  Pitch copyWith({
    String? id,
    String? studentId,
    String? studentName,
    String? institutionName,
    String? title,
    String? tagline,
    String? description,
    PitchCategory? category,
    double? fundingRequested,
    PitchStatus? status,
    String? pitchDeckUrl,
    String? videoUrl,
    String? aiSummary,
    List<String>? teamMembers,
    DateTime? createdAt,
    int? views,
    List<String>? shortlistedBy,
    String? fundedBy,
    String? fundedByCompany,
    double? fundedAmount,
  }) {
    return Pitch(
      id: id ?? this.id,
      studentId: studentId ?? this.studentId,
      studentName: studentName ?? this.studentName,
      institutionName: institutionName ?? this.institutionName,
      title: title ?? this.title,
      tagline: tagline ?? this.tagline,
      description: description ?? this.description,
      category: category ?? this.category,
      fundingRequested: fundingRequested ?? this.fundingRequested,
      status: status ?? this.status,
      pitchDeckUrl: pitchDeckUrl ?? this.pitchDeckUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      aiSummary: aiSummary ?? this.aiSummary,
      teamMembers: teamMembers ?? this.teamMembers,
      createdAt: createdAt ?? this.createdAt,
      views: views ?? this.views,
      shortlistedBy: shortlistedBy ?? this.shortlistedBy,
      fundedBy: fundedBy ?? this.fundedBy,
      fundedByCompany: fundedByCompany ?? this.fundedByCompany,
      fundedAmount: fundedAmount ?? this.fundedAmount,
    );
  }
}
