import 'package:cloud_firestore/cloud_firestore.dart';

class HealthSetup {
  static final _fitnessMetricsCollection = FirebaseFirestore.instance
      .collection('fitnessMetrics');
  static final _weeklyStatsCollection = FirebaseFirestore.instance.collection(
    'weeklyStats',
  );
  static final _aiCoachCollection = FirebaseFirestore.instance.collection(
    'aiCoachAdvice',
  );
  static final _challengesCollection = FirebaseFirestore.instance.collection(
    'challenges',
  );
  static final _featureGridCollection = FirebaseFirestore.instance.collection(
    'featureGrid',
  );

  /// Call this utility with the user's ID and email (from Firebase Auth) to set up default health analytics documents.
  static Future<void> initializeUserData(
    String userId,
    String userEmail,
  ) async {
    // Setup fitnessMetrics document if not exists
    final fitnessDoc = _fitnessMetricsCollection.doc(userId);
    if (!(await fitnessDoc.get()).exists) {
      await fitnessDoc.set({
        "date": DateTime.now().toIso8601String(),
        "steps": 0,
        "distance": 0.0,
        "calories": 0,
        "activityType": "",
        "stepGoal": 10000,
        "goalMet": false,
      });
    }

    // Setup weeklyStats document if not exists
    final weeklyDoc = _weeklyStatsCollection.doc(userId);
    if (!(await weeklyDoc.get()).exists) {
      await weeklyDoc.set({
        "dailySteps": [0, 0, 0, 0, 0, 0, 0],
        "maxSteps": 0,
      });
    }

    // Setup aiCoachAdvice doc if not exists
    final aiCoachDoc = _aiCoachCollection.doc(userId);
    if (!(await aiCoachDoc.get()).exists) {
      await aiCoachDoc.set({
        "advice":
            "Welcome! Start tracking your health and receive coaching tips here.",
      });
    }

    // Setup sample challenge for the user if not exists
    final challengeDocId = 'challenge1-$userId';
    final challengeDoc = _challengesCollection.doc(challengeDocId);
    if (!(await challengeDoc.get()).exists) {
      final now = DateTime.now();
      await challengeDoc.set({
        "id": challengeDocId,
        "userId": userId,
        "userEmail": userEmail,
        "name": "10K Step Challenge",
        "description": "Complete 10,000 steps daily for 7 days.",
        "type": "steps",
        "goal": 10000,
        "currentProgress": 0,
        "rank": 1,
        "participants": 1,
        "startDate": now.toIso8601String(),
        "endDate": now.add(const Duration(days: 7)).toIso8601String(),
      });
    }

    // Setup featureGrid documents if not exists (example expanded features)
    final features = [
      {
        'id': 'steps',
        'title': 'Steps',
        'iconCode': 58726,
        'color': 0xFF00B894,
        'route': '/steps',
      }, // Icons.directions_walk
      {
        'id': 'workouts',
        'title': 'Workouts',
        'iconCode': 59952,
        'color': 0xFF6C5CE7,
        'route': '/workouts',
      }, // Icons.fitness_center
      {
        'id': 'sleep',
        'title': 'Sleep',
        'iconCode': 58848,
        'color': 0xFF0984E3,
        'route': '/sleep',
      }, // Icons.bedtime
      {
        'id': 'hydration',
        'title': 'Hydration',
        'iconCode': 61200,
        'color': 0xFF00CEC9,
        'route': '/hydration',
      }, // Icons.local_drink
      {
        'id': 'meditation',
        'title': 'Meditation',
        'iconCode': 59949,
        'color': 0xFF55EFC4,
        'route': '/meditation',
      }, // Icons.self_improvement
      {
        'id': 'nutrition',
        'title': 'Nutrition',
        'iconCode': 61447,
        'color': 0xFFFF7675,
        'route': '/nutrition',
      }, // Icons.restaurant
    ];

    for (final feature in features) {
      final docRef = _featureGridCollection.doc(
        feature['id'] as String,
      ); // cast to String
      if (!(await docRef.get()).exists) {
        await docRef.set({
          "title": feature['title'],
          "iconCode": feature['iconCode'],
          "color": feature['color'],
          "route": feature['route'],
        });
      }
    }
  }
}
