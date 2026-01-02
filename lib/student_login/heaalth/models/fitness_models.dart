// // ========================================
// // Data Models for Student Fitness App
// // ========================================

// import 'package:flutter/material.dart';

// class FitnessMetric {
//   final DateTime date;
//   final int steps;
//   final double distance;
//   final int calories;
//   final String activityType;
//   final int stepGoal;
//   final bool goalMet;

//   FitnessMetric({
//     required this.date,
//     required this.steps,
//     required this.distance,
//     required this.calories,
//     required this.activityType,
//     this.stepGoal = 10000,
//     this.goalMet = false,
//   });

//   factory FitnessMetric.mock() {
//     return FitnessMetric(
//       date: DateTime.now(),
//       steps: 8245,
//       distance: 6.2,
//       calories: 312,
//       activityType: 'moderate',
//       stepGoal: 10000,
//       goalMet: false,
//     );
//   }
// }

// class WeeklyStats {
//   final List<int> dailySteps;
//   final int maxSteps;

//   WeeklyStats({
//     required this.dailySteps,
//     required this.maxSteps,
//   });

//   factory WeeklyStats.mock() {
//     return WeeklyStats(
//       dailySteps: [7500, 9200, 8100, 10500, 6800, 11200, 8900],
//       maxSteps: 12000,
//     );
//   }
// }

// class Challenge {
//   final String id;
//   final String name;
//   final String description;
//   final String type;
//   final int goal;
//   final int currentProgress;
//   final int rank;
//   final int participants;
//   final DateTime startDate;
//   final DateTime? endDate;

//   Challenge({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.type,
//     required this.goal,
//     required this.currentProgress,
//     required this.rank,
//     required this.participants,
//     required this.startDate,
//     this.endDate,
//   });

//   double get progress => (currentProgress / goal).clamp(0.0, 1.0);

//   static List<Challenge> mockChallenges() {
//     return [
//       Challenge(
//         id: '1',
//         name: '10K Steps Challenge',
//         description: 'Walk 10,000 steps daily for 7 days',
//         type: 'steps',
//         goal: 10000,
//         currentProgress: 7821,
//         rank: 3,
//         participants: 12,
//         startDate: DateTime.now().subtract(const Duration(days: 2)),
//         endDate: DateTime.now().add(const Duration(days: 5)),
//       ),
//       Challenge(
//         id: '2',
//         name: 'Hydration Hero',
//         description: 'Drink 2L of water daily',
//         type: 'hydration',
//         goal: 2000,
//         currentProgress: 1650,
//         rank: 5,
//         participants: 8,
//         startDate: DateTime.now().subtract(const Duration(days: 1)),
//         endDate: DateTime.now().add(const Duration(days: 6)),
//       ),
//       Challenge(
//         id: '3',
//         name: 'Sleep Master',
//         description: 'Get 8 hours of sleep nightly',
//         type: 'sleep',
//         goal: 8,
//         currentProgress: 7,
//         rank: 2,
//         participants: 15,
//         startDate: DateTime.now(),
//         endDate: DateTime.now().add(const Duration(days: 7)),
//       ),
//     ];
//   }
// }

// class FeatureCard {
//   final String title;
//   final IconData icon;
//   final Color color;
//   final String route;

//   FeatureCard({
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.route,
//   });

//   static List<FeatureCard> getFeatures() {
//     return [
//       FeatureCard(
//         title: 'Steps',
//         icon: Icons.directions_walk,
//         color: const Color(0xFF00B894),
//         route: '/steps',
//       ),
//       FeatureCard(
//         title: 'Workouts',
//         icon: Icons.fitness_center,
//         color: const Color(0xFF6C5CE7),
//         route: '/workouts',
//       ),
//       FeatureCard(
//         title: 'Hydration',
//         icon: Icons.water_drop,
//         color: const Color(0xFF74B9FF),
//         route: '/hydration',
//       ),
//       FeatureCard(
//         title: 'Sleep',
//         icon: Icons.bedtime,
//         color: const Color(0xFF5F3DC4),
//         route: '/sleep',
//       ),
//       FeatureCard(
//         title: 'Mood',
//         icon: Icons.sentiment_satisfied,
//         color: const Color(0xFFFD79A8),
//         route: '/mood',
//       ),
//       FeatureCard(
//         title: 'Nutrition',
//         icon: Icons.restaurant,
//         color: const Color(0xFFFCAB6C),
//         route: '/nutrition',
//       ),
//       FeatureCard(
//         title: 'Challenges',
//         icon: Icons.emoji_events,
//         color: const Color(0xFFFFD93D),
//         route: '/challenges',
//       ),
//       FeatureCard(
//         title: 'AI Coach',
//         icon: Icons.psychology,
//         color: const Color(0xFFFF7675),
//         route: '/coach',
//       ),
//       FeatureCard(
//         title: 'Stress',
//         icon: Icons.favorite,
//         color: const Color(0xFFE17055),
//         route: '/stress',
//       ),
//       FeatureCard(
//         title: 'Posture',
//         icon: Icons.accessibility_new,
//         color: const Color(0xFFA29BFE),
//         route: '/posture',
//       ),
//       FeatureCard(
//         title: 'Study Breaks',
//         icon: Icons.schedule,
//         color: const Color(0xFF00CEC9),
//         route: '/breaks',
//       ),
//       FeatureCard(
//         title: 'Recovery',
//         icon: Icons.self_improvement,
//         color: const Color(0xFFB2BEC3),
//         route: '/recovery',
//       ),
//     ];
//   }
// }

// class ChatMessage {
//   final String text;
//   final bool isUser;
//   final DateTime timestamp;
//   final bool isTyping;

//   ChatMessage({
//     required this.text,
//     required this.isUser,
//     required this.timestamp,
//     this.isTyping = false,
//   });
// }
/*below code is working accurately ***********************************/


import 'package:flutter/material.dart';

// ========================================
// Data Models for Student Fitness App
// ========================================

class FitnessMetric {
  final DateTime date;
  final int steps;
  final double distance;
  final int calories;
  final String activityType;
  final int stepGoal;
  final bool goalMet;

  FitnessMetric({
    required this.date,
    required this.steps,
    required this.distance,
    required this.calories,
    required this.activityType,
    this.stepGoal = 10000,
    this.goalMet = false,
  });

  // Firebase mapping
  factory FitnessMetric.fromFirestore(Map<String, dynamic>? data) {
    if (data == null) return FitnessMetric.mock();
    return FitnessMetric(
      date: DateTime.parse(data['date'] ?? DateTime.now().toIso8601String()),
      steps: data['steps'] ?? 0,
      distance: (data['distance'] ?? 0.0).toDouble(),
      calories: data['calories'] ?? 0,
      activityType: data['activityType'] ?? '',
      stepGoal: data['stepGoal'] ?? 10000,
      goalMet: data['goalMet'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'date': date.toIso8601String(),
    'steps': steps,
    'distance': distance,
    'calories': calories,
    'activityType': activityType,
    'stepGoal': stepGoal,
    'goalMet': goalMet,
  };

  // Hardcoded mock for demo/testing
  factory FitnessMetric.mock() {
    return FitnessMetric(
      date: DateTime.now(),
      steps: 8245,
      distance: 6.2,
      calories: 312,
      activityType: 'moderate',
      stepGoal: 10000,
      goalMet: false,
    );
  }
}

class WeeklyStats {
  final List<int> dailySteps;
  final int maxSteps;

  WeeklyStats({required this.dailySteps, required this.maxSteps});

  // Firebase mapping
  factory WeeklyStats.fromFirestore(Map<String, dynamic>? data) {
    if (data == null) return WeeklyStats.mock();
    return WeeklyStats(
      dailySteps: List<int>.from(data['dailySteps'] ?? []),
      maxSteps: data['maxSteps'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'dailySteps': dailySteps,
    'maxSteps': maxSteps,
  };

  factory WeeklyStats.mock() {
    return WeeklyStats(
      dailySteps: [7500, 9200, 8100, 10500, 6800, 11200, 8900],
      maxSteps: 12000,
    );
  }
}

class Challenge {
  final String id;
  final String name;
  final String description;
  final String type;
  final int goal;
  final int currentProgress;
  final int rank;
  final int participants;
  final DateTime startDate;
  final DateTime? endDate;

  Challenge({
    required this.id,
    required this.name,
    required this.description,
    required this.type,
    required this.goal,
    required this.currentProgress,
    required this.rank,
    required this.participants,
    required this.startDate,
    this.endDate,
  });

  double get progress => (currentProgress / goal).clamp(0.0, 1.0);

  // Firebase mapping
  factory Challenge.fromFirestore(Map<String, dynamic>? data) {
    if (data == null) return Challenge.mockChallenges().first;
    return Challenge(
      id: data['id'] ?? '',
      name: data['name'] ?? '',
      description: data['description'] ?? '',
      type: data['type'] ?? '',
      goal: data['goal'] ?? 0,
      currentProgress: data['currentProgress'] ?? 0,
      rank: data['rank'] ?? 0,
      participants: data['participants'] ?? 0,
      startDate: DateTime.parse(
        data['startDate'] ?? DateTime.now().toIso8601String(),
      ),
      endDate: data['endDate'] != null ? DateTime.parse(data['endDate']) : null,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'id': id,
    'name': name,
    'description': description,
    'type': type,
    'goal': goal,
    'currentProgress': currentProgress,
    'rank': rank,
    'participants': participants,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
  };

  static List<Challenge> mockChallenges() {
    return [
      Challenge(
        id: '1',
        name: '10K Steps Challenge',
        description: 'Walk 10,000 steps daily for 7 days',
        type: 'steps',
        goal: 10000,
        currentProgress: 7821,
        rank: 3,
        participants: 12,
        startDate: DateTime.now().subtract(const Duration(days: 2)),
        endDate: DateTime.now().add(const Duration(days: 5)),
      ),
      Challenge(
        id: '2',
        name: 'Hydration Hero',
        description: 'Drink 2L of water daily',
        type: 'hydration',
        goal: 2000,
        currentProgress: 1650,
        rank: 5,
        participants: 8,
        startDate: DateTime.now().subtract(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 6)),
      ),
      Challenge(
        id: '3',
        name: 'Sleep Master',
        description: 'Get 8 hours of sleep nightly',
        type: 'sleep',
        goal: 8,
        currentProgress: 7,
        rank: 2,
        participants: 15,
        startDate: DateTime.now(),
        endDate: DateTime.now().add(const Duration(days: 7)),
      ),
    ];
  }
}

class FeatureCard {
  final String title;
  final IconData icon;
  final Color color;
  final String route;

  FeatureCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.route,
  });

  // Firebase mapping
  factory FeatureCard.fromFirestore(Map<String, dynamic>? data) {
    return FeatureCard(
      title: data?['title'] ?? '',
      icon: IconData(data?['iconCode'] ?? 0, fontFamily: 'MaterialIcons'),
      color: Color(data?['color'] ?? 0xFF6C5CE7),
      route: data?['route'] ?? '',
    );
  }

  Map<String, dynamic> toFirestore() => {
    'title': title,
    'iconCode': icon.codePoint,
    'color': color.value,
    'route': route,
  };

  static List<FeatureCard> getFeatures() {
    return [
      FeatureCard(
        title: 'Steps',
        icon: Icons.directions_walk,
        color: const Color(0xFF00B894),
        route: '/steps',
      ),
      // ...rest as before
    ];
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isTyping;

  ChatMessage({
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isTyping = false,
  });

  // Firebase mapping
  factory ChatMessage.fromFirestore(Map<String, dynamic>? data) {
    return ChatMessage(
      text: data?['text'] ?? '',
      isUser: data?['isUser'] ?? false,
      timestamp: DateTime.parse(
        data?['timestamp'] ?? DateTime.now().toIso8601String(),
      ),
      isTyping: data?['isTyping'] ?? false,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'text': text,
    'isUser': isUser,
    'timestamp': timestamp.toIso8601String(),
    'isTyping': isTyping,
  };
}
