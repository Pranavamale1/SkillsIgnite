class Test {
  final String id;
  final String title;
  final String difficulty;
  final String testType;
  final int duration; // in minutes
  final int questions;
  final bool isProctored;
  final TestTimeline timeline;
  final String environment;
  final List<String> languages;
  final bool hasRestrictions; // Compiler restrictions
  final List<String> instructions;
  final TestStatus status;
  final int candidates;
  final DateTime postedDate;

  Test({
    required this.id,
    required this.title,
    required this.difficulty,
    required this.testType,
    required this.duration,
    required this.questions,
    required this.isProctored,
    required this.timeline,
    required this.environment,
    required this.languages,
    required this.hasRestrictions,
    required this.instructions,
    required this.status,
    required this.candidates,
    required this.postedDate,
  });

  Test copyWith({
    String? id,
    String? title,
    String? difficulty,
    String? testType,
    int? duration,
    int? questions,
    bool? isProctored,
    TestTimeline? timeline,
    String? environment,
    List<String>? languages,
    bool? hasRestrictions,
    List<String>? instructions,
    TestStatus? status,
    int? candidates,
    DateTime? postedDate,
  }) {
    return Test(
      id: id ?? this.id,
      title: title ?? this.title,
      difficulty: difficulty ?? this.difficulty,
      testType: testType ?? this.testType,
      duration: duration ?? this.duration,
      questions: questions ?? this.questions,
      isProctored: isProctored ?? this.isProctored,
      timeline: timeline ?? this.timeline,
      environment: environment ?? this.environment,
      languages: languages ?? this.languages,
      hasRestrictions: hasRestrictions ?? this.hasRestrictions,
      instructions: instructions ?? this.instructions,
      status: status ?? this.status,
      candidates: candidates ?? this.candidates,
      postedDate: postedDate ?? this.postedDate,
    );
  }
}

class TestTimeline {
  final DateTime regStart;
  final DateTime regEnd;
  final DateTime testStart;
  final DateTime testEnd;
  final DateTime results;

  TestTimeline({
    required this.regStart,
    required this.regEnd,
    required this.testStart,
    required this.testEnd,
    required this.results,
  });
}

enum TestStatus { active, upcoming, completed, draft }
