// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../models/fitness_models.dart';

// // ========================================
// // Riverpod Providers
// // ========================================

// // Fitness Metrics Provider
// final fitnessMetricsProvider = FutureProvider<FitnessMetric>((ref) async {
//   // Simulate API call
//   await Future.delayed(const Duration(seconds: 1));
//   return FitnessMetric.mock();
// });

// // Weekly Stats Provider
// final weeklyStatsProvider = FutureProvider<WeeklyStats>((ref) async {
//   // Simulate API call
//   await Future.delayed(const Duration(milliseconds: 800));
//   return WeeklyStats.mock();
// });

// // AI Coach Advice Provider
// final aiCoachProvider = FutureProvider<String>((ref) async {
//   // Simulate AI generation
//   await Future.delayed(const Duration(milliseconds: 1200));
//   return "Great job on 8,245 steps! Your sleep quality improved 15% this week. Try a 5-min study break workout before lunch to boost energy.";
// });

// // Active Challenges Provider
// final challengesProvider = FutureProvider<List<Challenge>>((ref) async {
//   // Simulate Firebase query
//   await Future.delayed(const Duration(milliseconds: 600));
//   return Challenge.mockChallenges();
// });

// // Features Provider
// final featuresProvider = Provider<List<FeatureCard>>((ref) {
//   return FeatureCard.getFeatures();
// });

/************final code below************************************************/
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/fitness_models.dart';

// FITNESS METRICS PROVIDER
final fitnessMetricsProvider = StreamProvider<FitnessMetric>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    throw Exception("User not logged in");
  }
  return FirebaseFirestore.instance
      .collection('fitnessMetrics')
      .doc(userId)
      .snapshots()
      .map((doc) => FitnessMetric.fromFirestore(doc.data()));
});

// WEEKLY STATS PROVIDER
final weeklyStatsProvider = StreamProvider<WeeklyStats>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    throw Exception("User not logged in");
  }
  return FirebaseFirestore.instance
      .collection('weeklyStats')
      .doc(userId)
      .snapshots()
      .map((doc) => WeeklyStats.fromFirestore(doc.data()));
});

// AI COACH ADVICE PROVIDER
final aiCoachProvider = StreamProvider<String>((ref) {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    throw Exception("User not logged in");
  }
  return FirebaseFirestore.instance
      .collection('aiCoachAdvice')
      .doc(userId)
      .snapshots()
      .map((doc) => doc.data()?['advice'] ?? '');
});

// ACTIVE CHALLENGES PROVIDER with default initialization for new users
final challengesProvider = StreamProvider<List<Challenge>>((ref) async* {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) {
    throw Exception("User not logged in");
  }
  final userId = user.uid;
  final userEmail = user.email ?? '';

  final challengesRef = FirebaseFirestore.instance.collection('challenges');
  final querySnapshot =
      await challengesRef.where('userEmail', isEqualTo: userEmail).get();

  // If no challenges found, initialize default challenges for new user
  if (querySnapshot.docs.isEmpty) {
    final now = DateTime.now();
    final defaultChallengeId = 'challenge1-$userId';

    await challengesRef.doc(defaultChallengeId).set({
      'id': defaultChallengeId,
      'userId': userId,
      'userEmail': userEmail,
      'name': '10K Steps Daily',
      'description': 'Complete 10,000 steps daily for a week.',
      'type': 'steps',
      'goal': 10000,
      'currentProgress': 0,
      'rank': 0,
      'participants': 1,
      'startDate': now.toIso8601String(),
      'endDate': now.add(const Duration(days: 7)).toIso8601String(),
    });
    // Optionally add more default challenges here

    // Requery to get the new challenges
    final newQuery =
        await challengesRef.where('userEmail', isEqualTo: userEmail).get();
    yield newQuery.docs
        .map((doc) => Challenge.fromFirestore(doc.data()))
        .toList();
  } else {
    // If challenges exist, yield current data stream for real-time updates
    yield* challengesRef
        .where('userEmail', isEqualTo: userEmail)
        .snapshots()
        .map(
          (query) =>
              query.docs
                  .map((doc) => Challenge.fromFirestore(doc.data()))
                  .toList(),
        );
  }
});

// FEATURES PROVIDER
final featuresProvider = StreamProvider<List<FeatureCard>>((ref) {
  return FirebaseFirestore.instance
      .collection('featureGrid')
      .snapshots()
      .map(
        (query) =>
            query.docs
                .map((doc) => FeatureCard.fromFirestore(doc.data()))
                .toList(),
      );
});
