// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import '../providers/fitness_providers.dart';
// // import '../models/fitness_models.dart';
// // import '../widgets/ai_coach_card.dart';
// // import '../widgets/today_overview_card.dart';
// // import '../widgets/feature_grid.dart';
// // import '../widgets/weekly_chart_card.dart';
// // import '../widgets/challenge_card.dart';

// // class StudentFitnessPage extends ConsumerWidget {
// //   const StudentFitnessPage({super.key});

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final metricsAsync = ref.watch(fitnessMetricsProvider);
// //     final weeklyAsync = ref.watch(weeklyStatsProvider);
// //     final coachAsync = ref.watch(aiCoachProvider);
// //     final challengesAsync = ref.watch(challengesProvider);

// //     return Scaffold(
// //       body: CustomScrollView(
// //         slivers: [
// //           _buildAppBar(context),
// //           SliverToBoxAdapter(
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // AI Coach Card
// //                   coachAsync.when(
// //                     data: (advice) => AICoachCard(advice: advice),
// //                     loading: () => const _LoadingCard(),
// //                     error: (_, __) => const SizedBox.shrink(),
// //                   ),

// //                   const SizedBox(height: 16),

// //                   // Today's Overview
// //                   metricsAsync.when(
// //                     data: (metrics) => TodayOverviewCard(metrics: metrics),
// //                     loading: () => const _LoadingCard(),
// //                     error: (_, __) => const _ErrorCard(),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // 12 Feature Cards Grid
// //                   const FeatureGrid(),

// //                   const SizedBox(height: 24),

// //                   // Weekly Chart
// //                   weeklyAsync.when(
// //                     data: (stats) => WeeklyChartCard(stats: stats),
// //                     loading: () => const _LoadingCard(),
// //                     error: (_, __) => const SizedBox.shrink(),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Active Challenges Section
// //                   _buildChallengesSection(challengesAsync),

// //                   const SizedBox(height: 80), // Bottom padding for FAB
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //       floatingActionButton: FloatingActionButton.extended(
// //         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
// //         icon: const Icon(Icons.chat_bubble_outline),
// //         label: const Text('Ask Coach'),
// //         backgroundColor: const Color(0xFF6C5CE7),
// //       ),
// //     );
// //   }

// //   Widget _buildAppBar(BuildContext context) {
// //     return SliverAppBar(
// //       expandedHeight: 100,
// //       pinned: true,
// //       backgroundColor: const Color(0xFF6C5CE7),
// //       flexibleSpace: FlexibleSpaceBar(
// //         title: const Text(
// //           'Fitness Hub',
// //           style: TextStyle(fontWeight: FontWeight.w600),
// //         ),
// //         background: Container(
// //           decoration: const BoxDecoration(
// //             gradient: LinearGradient(
// //               begin: Alignment.topLeft,
// //               end: Alignment.bottomRight,
// //               colors: [Color(0xFF6C5CE7), Color(0xFF5F3DC4)],
// //             ),
// //           ),
// //           child: Align(
// //             alignment: Alignment.bottomLeft,
// //             child: Padding(
// //               padding: const EdgeInsets.all(16),
// //               child: Row(
// //                 children: const [
// //                   Icon(Icons.fitness_center, color: Colors.white70, size: 20),
// //                   SizedBox(width: 8),
// //                   Text(
// //                     '100% AI-Automated',
// //                     style: TextStyle(fontSize: 14, color: Colors.white70),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //         ),
// //       ),
// //       actions: [
// //         IconButton(
// //           icon: const Icon(Icons.notifications_outlined),
// //           onPressed: () {},
// //         ),
// //         IconButton(
// //           icon: const Icon(Icons.settings_outlined),
// //           onPressed: () {},
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildChallengesSection(AsyncValue<List<Challenge>> challengesAsync) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             const Text(
// //               'Active Challenges',
// //               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
// //             ),
// //             TextButton(
// //               onPressed: () {},
// //               child: const Text('View All'),
// //             ),
// //           ],
// //         ),
// //         const SizedBox(height: 12),
// //         challengesAsync.when(
// //           data: (challenges) {
// //             if (challenges.isEmpty) {
// //               return _buildNoChallenges();
// //             }
// //             return Column(
// //               children: challenges
// //                   .take(3)
// //                   .map((c) => Padding(
// //                         padding: const EdgeInsets.only(bottom: 12),
// //                         child: ChallengeCard(challenge: c),
// //                       ))
// //                   .toList(),
// //             );
// //           },
// //           loading: () => const _LoadingCard(),
// //           error: (_, __) => const SizedBox.shrink(),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _buildNoChallenges() {
// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(24),
// //         child: Column(
// //           children: [
// //             Icon(Icons.emoji_events_outlined, size: 48, color: Colors.grey[400]),
// //             const SizedBox(height: 12),
// //             Text(
// //               'No active challenges',
// //               style: TextStyle(color: Colors.grey[600]),
// //             ),
// //             const SizedBox(height: 8),
// //             Text(
// //               'Join a challenge to compete with friends!',
// //               style: TextStyle(fontSize: 12, color: Colors.grey[500]),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // Loading Card Widget
// // class _LoadingCard extends StatelessWidget {
// //   const _LoadingCard();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(40),
// //         child: Center(
// //           child: CircularProgressIndicator(
// //             color: Theme.of(context).colorScheme.primary,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // Error Card Widget
// // class _ErrorCard extends StatelessWidget {
// //   const _ErrorCard();

// //   @override
// //   Widget build(BuildContext context) {
// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(20),
// //         child: Text(
// //           'Unable to load data',
// //           style: TextStyle(color: Colors.grey[600]),
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/fitness_providers.dart';
// import '../models/fitness_models.dart';
// import '../widgets/ai_coach_card.dart';
// import '../widgets/today_overview_card.dart';
// import '../widgets/feature_grid.dart';
// import '../widgets/weekly_chart_card.dart';
// import '../widgets/challenge_card.dart';

// class StudentFitnessPage extends ConsumerWidget {
//   const StudentFitnessPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final metricsAsync = ref.watch(fitnessMetricsProvider); // Firebase-powered
//     final weeklyAsync = ref.watch(weeklyStatsProvider); // Firebase-powered
//     final coachAsync = ref.watch(aiCoachProvider); // Firebase-powered
//     final challengesAsync = ref.watch(challengesProvider); // Firebase-powered

//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           _buildAppBar(context),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Animated AI Coach Card
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: coachAsync.when(
//                       data: (advice) => AICoachCard(advice: advice),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 18),

//                   // Animated Today's Overview (editable for user progress)
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: metricsAsync.when(
//                       data:
//                           (metrics) => TodayOverviewCard(
//                             metrics: metrics,
//                             onEdit: () {
//                               // Open an editable dialog or page
//                               // Pass metrics to allow user edit and save to Firebase
//                             },
//                           ),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const _ErrorCard(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),

//                   // Stylish Feature Grid entrance animation
//                   AnimatedSlide(
//                     offset: const Offset(0, 0.1),
//                     curve: Curves.easeOut,
//                     duration: const Duration(milliseconds: 500),
//                     child: const FeatureGrid(),
//                   ),
//                   const SizedBox(height: 24),

//                   // Animated Weekly Chart (progress analytics)
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 350),
//                     child: weeklyAsync.when(
//                       data: (stats) => WeeklyChartCard(stats: stats),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),

//                   // Active Challenges section (editable, animated)
//                   _buildChallengesSection(challengesAsync),

//                   const SizedBox(height: 80), // Bottom F.A.B padding
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
//         icon: const Icon(Icons.chat_bubble_outline),
//         label: const Text('Ask Coach'),
//         backgroundColor: const Color(0xFF6C5CE7),
//         elevation: 8,
//       ),
//     );
//   }

//   Widget _buildAppBar(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 110,
//       pinned: true,
//       backgroundColor: const Color(0xFF172748),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
//       ),
//       flexibleSpace: FlexibleSpaceBar(
//         title: const Text(
//           'Fitness Hub',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//             fontSize: 21,
//             letterSpacing: 0.4,
//           ),
//         ),
//         background: Stack(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                   colors: [Color(0xFF172748), Color(0xFF5F3DC4)],
//                 ),
//               ),
//             ),
//             Align(
//               alignment: Alignment.bottomLeft,
//               child: Padding(
//                 padding: const EdgeInsets.all(18),
//                 child: Row(
//                   children: const [
//                     Icon(Icons.fitness_center, color: Colors.white70, size: 22),
//                     SizedBox(width: 12),
//                     Text(
//                       '100% AI-Automated',
//                       style: TextStyle(fontSize: 15, color: Colors.white70),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//       shadowColor: Colors.black87,
//       elevation: 8,
//     );
//   }

//   Widget _buildChallengesSection(AsyncValue<List<Challenge>> challengesAsync) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Active Challenges',
//               style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
//             ),
//             TextButton(
//               style: TextButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//               ),
//               onPressed: () {
//                 // Navigate to a dynamic challenges management page or dialog
//               },
//               child: const Text(
//                 'Edit/View All',
//                 style: TextStyle(
//                   color: Color(0xFF6C5CE7),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         challengesAsync.when(
//           data: (challenges) {
//             if (challenges.isEmpty) {
//               return _buildNoChallenges();
//             }
//             return Column(
//               children:
//                   challenges
//                       .take(3)
//                       .map(
//                         (c) => Padding(
//                           padding: const EdgeInsets.only(bottom: 12),
//                           child: MouseRegion(
//                             cursor: SystemMouseCursors.click,
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 220),
//                               curve: Curves.easeInOut,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 12,
//                                     spreadRadius: 0,
//                                     offset: const Offset(0, 6),
//                                   ),
//                                 ],
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: ChallengeCard(
//                                 challenge: c,
//                                 onEdit: () {
//                                   // opens challenge edit dialog and saves updates to Firebase
//                                 },
//                               ),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (_, __) => const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoChallenges() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Icon(
//               Icons.emoji_events_outlined,
//               size: 48,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'No active challenges',
//               style: TextStyle(
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Join a challenge to compete with friends!',
//               style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Loading Card Widget
// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(40),
//         child: Center(
//           child: CircularProgressIndicator(
//             color: Theme.of(context).colorScheme.primary,
//           ),
//         ),
//       ),
//     );
//   }
// }

// // Error Card Widget
// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Text(
//           'Unable to load data',
//           style: TextStyle(color: Colors.grey[600]),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/fitness_providers.dart';
// import '../models/fitness_models.dart';
// import '../widgets/ai_coach_card.dart';
// import '../widgets/today_overview_card.dart';
// import '../widgets/feature_grid.dart';
// import '../widgets/weekly_chart_card.dart';
// import '../widgets/challenge_card.dart';

// class StudentFitnessPage extends ConsumerWidget {
//   const StudentFitnessPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final metricsAsync = ref.watch(fitnessMetricsProvider);
//     final weeklyAsync = ref.watch(weeklyStatsProvider);
//     final coachAsync = ref.watch(aiCoachProvider);
//     final challengesAsync = ref.watch(challengesProvider);

//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           _buildAppBar(context),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: coachAsync.when(
//                       data: (advice) => AICoachCard(advice: advice),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 18),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 300),
//                     child: metricsAsync.when(
//                       data:
//                           (metrics) => TodayOverviewCard(
//                             metrics: metrics,
//                             onEdit: () {},
//                           ),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const _ErrorCard(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),
//                   AnimatedSlide(
//                     offset: const Offset(0, 0.1),
//                     curve: Curves.easeOut,
//                     duration: const Duration(milliseconds: 500),
//                     child: const FeatureGrid(),
//                   ),
//                   const SizedBox(height: 24),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 350),
//                     child: weeklyAsync.when(
//                       data: (stats) => WeeklyChartCard(stats: stats),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),
//                   _buildChallengesSection(challengesAsync),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
//         icon: const Icon(Icons.chat_bubble_outline),
//         label: const Text('Ask Coach'),
//         backgroundColor: const Color(0xFF6C5CE7),
//         elevation: 8,
//       ),
//     );
//   }

//   Widget _buildAppBar(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 120,
//       pinned: true,
//       backgroundColor: const Color(0xFF6C5CE7),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
//       ),
//       flexibleSpace: FlexibleSpaceBar(
//         titlePadding: const EdgeInsets.only(left: 24, bottom: 16),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.fitness_center, color: Colors.white70, size: 22),
//                 const SizedBox(width: 8),
//                 Text(
//                   '100% AI-Automated',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white70,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 2),
//             Text(
//               'Fitness Hub',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 26,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.6,
//               ),
//             ),
//           ],
//         ),
//         background: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF6C5CE7), Color(0xFF5F3DC4)],
//             ),
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//       shadowColor: Colors.black87,
//       elevation: 8,
//     );
//   }

//   Widget _buildChallengesSection(AsyncValue<List<Challenge>> challengesAsync) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               'Active Challenges',
//               style: TextStyle(fontSize: 19, fontWeight: FontWeight.w600),
//             ),
//             TextButton(
//               style: TextButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//               ),
//               onPressed: () {},
//               child: const Text(
//                 'Edit/View All',
//                 style: TextStyle(
//                   color: Color(0xFF6C5CE7),
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         challengesAsync.when(
//           data: (challenges) {
//             if (challenges.isEmpty) {
//               return _buildNoChallenges();
//             }
//             return Column(
//               children:
//                   challenges
//                       .take(3)
//                       .map(
//                         (c) => Padding(
//                           padding: const EdgeInsets.only(bottom: 12),
//                           child: MouseRegion(
//                             cursor: SystemMouseCursors.click,
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 220),
//                               curve: Curves.easeInOut,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 12,
//                                     spreadRadius: 0,
//                                     offset: const Offset(0, 6),
//                                   ),
//                                 ],
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: ChallengeCard(challenge: c, onEdit: () {}),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (_, __) => const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoChallenges() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Icon(
//               Icons.emoji_events_outlined,
//               size: 48,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'No active challenges',
//               style: TextStyle(
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Join a challenge to compete with friends!',
//               style: TextStyle(fontSize: 12, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(40),
//         child: Center(
//           child: CircularProgressIndicator(
//             color: Theme.of(context).colorScheme.primary,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Text(
//           'Unable to load data',
//           style: TextStyle(color: Colors.grey[600]),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/fitness_providers.dart';
// import '../models/fitness_models.dart';
// import '../widgets/ai_coach_card.dart';
// import '../widgets/today_overview_card.dart';
// import '../widgets/feature_grid.dart';
// import '../widgets/weekly_chart_card.dart';
// import '../widgets/challenge_card.dart';

// class StudentFitnessPage extends ConsumerWidget {
//   const StudentFitnessPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final metricsAsync = ref.watch(fitnessMetricsProvider);
//     final weeklyAsync = ref.watch(weeklyStatsProvider);
//     final coachAsync = ref.watch(aiCoachProvider);
//     final challengesAsync = ref.watch(challengesProvider);

//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F6FD),
//       body: CustomScrollView(
//         slivers: [
//           _buildAppBar(context),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 380),
//                     child: coachAsync.when(
//                       data: (advice) => AICoachCard(advice: advice),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 18),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 350),
//                     child: metricsAsync.when(
//                       data:
//                           (metrics) => TodayOverviewCard(
//                             metrics: metrics,
//                             onEdit: () {
//                               // Open edit dialog, handle save to Firestore here
//                             },
//                           ),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const _ErrorCard(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),
//                   AnimatedSlide(
//                     offset: const Offset(0, 0.1),
//                     curve: Curves.easeOut,
//                     duration: const Duration(milliseconds: 450),
//                     child: const FeatureGrid(),
//                   ),
//                   const SizedBox(height: 24),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 360),
//                     child: weeklyAsync.when(
//                       data: (stats) => WeeklyChartCard(stats: stats),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 28),
//                   _buildChallengesSection(challengesAsync),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
//         icon: const Icon(Icons.chat_bubble_outline),
//         label: Text(
//           'Ask Coach',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF6C5CE7),
//         elevation: 10,
//       ),
//     );
//   }

//   Widget _buildAppBar(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 122,
//       pinned: true,
//       backgroundColor: const Color(0xFF6C5CE7),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
//       ),
//       flexibleSpace: FlexibleSpaceBar(
//         titlePadding: const EdgeInsets.only(left: 22, bottom: 16),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.fitness_center, color: Colors.white70, size: 21),
//                 const SizedBox(width: 8),
//                 Text(
//                   '100% AI-Automated',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white70,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 3),
//             Text(
//               'Fitness Hub',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 25,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.6,
//               ),
//             ),
//           ],
//         ),
//         background: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF6C5CE7), Color(0xFF5F3DC4)],
//             ),
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//       shadowColor: Colors.black54,
//       elevation: 12,
//     );
//   }

//   Widget _buildChallengesSection(AsyncValue<List<Challenge>> challengesAsync) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'Active Challenges',
//               style: GoogleFonts.poppins(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             TextButton(
//               style: TextButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//               ),
//               onPressed: () {
//                 // Go to full challenges page or editor
//               },
//               child: Text(
//                 'Edit/View All',
//                 style: GoogleFonts.poppins(
//                   color: Color(0xFF6C5CE7),
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         challengesAsync.when(
//           data: (challenges) {
//             if (challenges.isEmpty) {
//               return _buildNoChallenges();
//             }
//             return Column(
//               children:
//                   challenges
//                       .take(3)
//                       .map(
//                         (c) => Padding(
//                           padding: const EdgeInsets.only(bottom: 13),
//                           child: MouseRegion(
//                             cursor: SystemMouseCursors.click,
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 230),
//                               curve: Curves.easeInOut,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 14,
//                                     offset: const Offset(0, 8),
//                                   ),
//                                 ],
//                                 borderRadius: BorderRadius.circular(19),
//                               ),
//                               child: ChallengeCard(challenge: c, onEdit: () {}),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (_, __) => const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoChallenges() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Icon(
//               Icons.emoji_events_outlined,
//               size: 48,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'No active challenges',
//               style: GoogleFonts.poppins(
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Join a challenge to compete with friends!',
//               style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(38),
//         child: Center(
//           child: CircularProgressIndicator(
//             color: Theme.of(context).colorScheme.primary,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard();

// ignore_for_file: deprecated_member_use

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Text(
//           'Unable to load data',
//           style: GoogleFonts.poppins(color: Colors.grey[600]),
//         ),
//       ),
//     );
//   }
// }
/*******************final below code ******************************************************************************************* */
// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/fitness_providers.dart';
// import '../models/fitness_models.dart';
// import '../widgets/ai_coach_card.dart';
// import '../widgets/today_overview_card.dart';
// import '../widgets/feature_grid.dart';
// import '../widgets/weekly_chart_card.dart';
// import '../widgets/challenge_card.dart';

// class StudentFitnessPage extends ConsumerWidget {
//   const StudentFitnessPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final metricsAsync = ref.watch(fitnessMetricsProvider);
//     final weeklyAsync = ref.watch(weeklyStatsProvider);
//     final coachAsync = ref.watch(aiCoachProvider);
//     final challengesAsync = ref.watch(challengesProvider);

//     final isLoading =
//         metricsAsync.isLoading ||
//         weeklyAsync.isLoading ||
//         coachAsync.isLoading ||
//         challengesAsync.isLoading;

//     if (isLoading) {
//       return const Scaffold(
//         backgroundColor: Color(0xFFF7F6FD),
//         body: Center(
//           child: CircularProgressIndicator(
//             color: Color(0xFF6C5CE7), // blue loader color
//           ),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F6FD),
//       body: CustomScrollView(
//         slivers: [
//           _buildAppBar(context),
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 380),
//                     child: coachAsync.when(
//                       data: (advice) => AICoachCard(advice: advice),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 18),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 350),
//                     child: metricsAsync.when(
//                       data:
//                           (metrics) => TodayOverviewCard(
//                             metrics: metrics,
//                             onEdit: () async {
//                               final result =
//                                   await showDialog<_MetricsEditResult>(
//                                     context: context,
//                                     builder:
//                                         (context) => _MetricsEditDialog(
//                                           initial: metrics,
//                                         ),
//                                   );
//                               if (result != null) {
//                                 final userId =
//                                     FirebaseAuth.instance.currentUser?.uid;
//                                 if (userId != null) {
//                                   await FirebaseFirestore.instance
//                                       .collection('fitnessMetrics')
//                                       .doc(userId)
//                                       .update({
//                                         'steps': result.steps,
//                                         'calories': result.calories,
//                                         'distance': result.distance,
//                                       });
//                                 }
//                               }
//                             },
//                           ),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const _ErrorCard(),
//                     ),
//                   ),
//                   const SizedBox(height: 26),
//                   AnimatedSlide(
//                     offset: const Offset(0, 0.1),
//                     curve: Curves.easeOut,
//                     duration: const Duration(milliseconds: 450),
//                     child: const FeatureGrid(),
//                   ),
//                   const SizedBox(height: 24),
//                   AnimatedSwitcher(
//                     duration: const Duration(milliseconds: 360),
//                     child: weeklyAsync.when(
//                       data: (stats) => WeeklyChartCard(stats: stats),
//                       loading: () => const _LoadingCard(),
//                       error: (_, __) => const SizedBox.shrink(),
//                     ),
//                   ),
//                   const SizedBox(height: 28),
//                   _buildChallengesSection(challengesAsync),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
//         icon: const Icon(Icons.chat_bubble_outline),
//         label: Text(
//           'Ask Coach',
//           style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: const Color(0xFF6C5CE7),
//         elevation: 10,
//       ),
//     );
//   }

//   Widget _buildAppBar(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 122,
//       pinned: true,
//       backgroundColor: const Color(0xFF6C5CE7),
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
//       ),
//       flexibleSpace: FlexibleSpaceBar(
//         titlePadding: const EdgeInsets.only(left: 22, bottom: 16),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.fitness_center, color: Colors.white70, size: 21),
//                 const SizedBox(width: 8),
//                 Text(
//                   '100% AI-Automated',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white70,
//                     fontSize: 14,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 3),
//             Text(
//               'Fitness Hub',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 25,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.6,
//               ),
//             ),
//           ],
//         ),
//         background: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF6C5CE7), Color(0xFF5F3DC4)],
//             ),
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//       shadowColor: Colors.black54,
//       elevation: 12,
//     );
//   }

//   Widget _buildChallengesSection(AsyncValue<List<Challenge>> challengesAsync) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               'Active Challenges',
//               style: GoogleFonts.poppins(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             TextButton(
//               style: TextButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//               ),
//               onPressed: () {
//                 // Go to full challenges page or editor
//               },
//               child: Text(
//                 'Edit/View All',
//                 style: GoogleFonts.poppins(
//                   color: Color(0xFF6C5CE7),
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 12),
//         challengesAsync.when(
//           data: (challenges) {
//             if (challenges.isEmpty) {
//               return _buildNoChallenges();
//             }
//             return Column(
//               children:
//                   challenges
//                       .take(3)
//                       .map(
//                         (c) => Padding(
//                           padding: const EdgeInsets.only(bottom: 13),
//                           child: MouseRegion(
//                             cursor: SystemMouseCursors.click,
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 230),
//                               curve: Curves.easeInOut,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 14,
//                                     offset: const Offset(0, 8),
//                                   ),
//                                 ],
//                                 borderRadius: BorderRadius.circular(19),
//                               ),
//                               child: ChallengeCard(challenge: c, onEdit: () {}),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (_, __) => const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoChallenges() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Icon(
//               Icons.emoji_events_outlined,
//               size: 48,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'No active challenges',
//               style: GoogleFonts.poppins(
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Join a challenge to compete with friends!',
//               style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _MetricsEditResult {
//   final int steps;
//   final int calories;
//   final double distance;
//   _MetricsEditResult({
//     required this.steps,
//     required this.calories,
//     required this.distance,
//   });
// }

// class _MetricsEditDialog extends StatefulWidget {
//   final FitnessMetric initial;
//   const _MetricsEditDialog({required this.initial});

//   @override
//   State<_MetricsEditDialog> createState() => _MetricsEditDialogState();
// }

// class _MetricsEditDialogState extends State<_MetricsEditDialog> {
//   late TextEditingController _steps;
//   late TextEditingController _calories;
//   late TextEditingController _distance;

//   @override
//   void initState() {
//     super.initState();
//     _steps = TextEditingController(text: widget.initial.steps.toString());
//     _calories = TextEditingController(text: widget.initial.calories.toString());
//     _distance = TextEditingController(
//       text: widget.initial.distance.toStringAsFixed(2),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(
//         "Edit Today's Progress",
//         style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
//       ),
//       content: SingleChildScrollView(
//         child: Column(
//           children: [
//             TextField(
//               controller: _steps,
//               decoration: InputDecoration(labelText: 'Steps'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: _calories,
//               decoration: InputDecoration(labelText: 'Calories'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: _distance,
//               decoration: InputDecoration(labelText: 'Distance (km)'),
//               keyboardType: TextInputType.numberWithOptions(decimal: true),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: Text('Cancel'),
//           onPressed: () => Navigator.pop(context),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6C5CE7)),
//           child: Text('Save', style: GoogleFonts.poppins(color: Colors.white)),
//           onPressed: () {
//             Navigator.pop(
//               context,
//               _MetricsEditResult(
//                 steps: int.tryParse(_steps.text) ?? widget.initial.steps,
//                 calories:
//                     int.tryParse(_calories.text) ?? widget.initial.calories,
//                 distance:
//                     double.tryParse(_distance.text) ?? widget.initial.distance,
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(38),
//         child: Center(
//           child: CircularProgressIndicator(
//             color: Theme.of(context).colorScheme.primary,
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Text(
//           'Unable to load data',
//           style: GoogleFonts.poppins(color: Colors.grey[600]),
//         ),
//       ),
//     );
//   }
// }
/**************final above code **********************/

/*==============================================================================*/

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:pedometer/pedometer.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'dart:async';
// import '../providers/fitness_providers.dart';
// import '../models/fitness_models.dart';
// import '../widgets/ai_coach_card.dart';
// import '../widgets/today_overview_card.dart';
// import '../widgets/feature_grid.dart';
// import '../widgets/weekly_chart_card.dart';
// import '../widgets/challenge_card.dart';

// // Logger utility
// class PedometerLogger {
//   static final List<String> _logs = [];

//   static void log(String message) {
//     final timestamp = DateTime.now().toString();
//     final logEntry = '[$timestamp] $message';
//     _logs.add(logEntry);
//     print(logEntry);

//     if (_logs.length > 100) {
//       _logs.removeAt(0);
//     }
//   }

//   static List<String> getLogs() => _logs;
//   static void clearLogs() => _logs.clear();
// }

// Future<bool> requestActivityRecognitionPermission() async {
//   PedometerLogger.log('🔍 Checking Activity Recognition permission...');

//   if (await Permission.activityRecognition.isGranted) {
//     PedometerLogger.log('✅ Activity Recognition permission already granted');
//     return true;
//   } else {
//     PedometerLogger.log(
//       '📱 Requesting Activity Recognition permission from user...',
//     );
//     final status = await Permission.activityRecognition.request();
//     PedometerLogger.log('📋 Permission request status: $status');
//     return status.isGranted;
//   }
// }

// // Upload steps to Firebase AND refresh UI
// Future<void> uploadStepsToFirebaseInstant(int steps) async {
//   try {
//     final userId = FirebaseAuth.instance.currentUser?.uid;
//     if (userId != null && steps > 0) {
//       PedometerLogger.log('📤 Uploading steps to Firebase: $steps steps');

//       await FirebaseFirestore.instance
//           .collection('fitnessMetrics')
//           .doc(userId)
//           .set({
//             'steps': steps,
//             'lastUpdated': FieldValue.serverTimestamp(),
//             'updatedAt': DateTime.now().toIso8601String(),
//           }, SetOptions(merge: true));

//       PedometerLogger.log('✅ Firebase sync successful: $steps steps uploaded');
//     }
//   } catch (e) {
//     PedometerLogger.log('❌ Firebase upload error: $e');
//   }
// }

// // Stream to listen to real-time Firebase updates
// Stream<int> getStepsStream() {
//   final userId = FirebaseAuth.instance.currentUser?.uid;
//   if (userId == null) {
//     return Stream.value(0);
//   }

//   return FirebaseFirestore.instance
//       .collection('fitnessMetrics')
//       .doc(userId)
//       .snapshots()
//       .map((snapshot) {
//         final steps = snapshot.data()?['steps'] ?? 0;
//         PedometerLogger.log(
//           '📡 Real-time Firebase update received: $steps steps',
//         );
//         return steps as int;
//       });
// }

// class StudentFitnessPage extends ConsumerWidget {
//   const StudentFitnessPage({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final metricsAsync = ref.watch(fitnessMetricsProvider);
//     final weeklyAsync = ref.watch(weeklyStatsProvider);
//     final coachAsync = ref.watch(aiCoachProvider);
//     final challengesAsync = ref.watch(challengesProvider);

//     final isLoading =
//         metricsAsync.isLoading ||
//         weeklyAsync.isLoading ||
//         coachAsync.isLoading ||
//         challengesAsync.isLoading;

//     if (isLoading) {
//       return const Scaffold(
//         backgroundColor: Color(0xFFF7F6FD),
//         body: Center(
//           child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
//         ),
//       );
//     }

//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F6FD),
//       body: RefreshIndicator(
//         onRefresh: () async {
//           PedometerLogger.log('🔄 Refreshing fitness data...');
//           await Future.wait([
//             ref.refresh(fitnessMetricsProvider.future),
//             ref.refresh(weeklyStatsProvider.future),
//             ref.refresh(aiCoachProvider.future),
//             ref.refresh(challengesProvider.future),
//           ]);
//           PedometerLogger.log('✅ Fitness data refresh complete');
//         },
//         child: CustomScrollView(
//           slivers: [
//             _buildAppBar(context),
//             SliverToBoxAdapter(
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 12,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 380),
//                       child: coachAsync.when(
//                         data: (advice) => AICoachCard(advice: advice),
//                         loading: () => const SizedBox.shrink(),
//                         error: (_, __) => const SizedBox.shrink(),
//                       ),
//                     ),
//                     const SizedBox(height: 18),
//                     AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 350),
//                       child: metricsAsync.when(
//                         data:
//                             (metrics) => Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 TodayOverviewCard(
//                                   metrics: metrics,
//                                   onEdit: () async {
//                                     final result =
//                                         await showDialog<_MetricsEditResult>(
//                                           context: context,
//                                           builder:
//                                               (context) => _MetricsEditDialog(
//                                                 initial: metrics,
//                                               ),
//                                         );
//                                     if (result != null) {
//                                       final userId =
//                                           FirebaseAuth
//                                               .instance
//                                               .currentUser
//                                               ?.uid;
//                                       if (userId != null) {
//                                         PedometerLogger.log(
//                                           '✏️ Manually editing metrics - Steps: ${result.steps}, Calories: ${result.calories}, Distance: ${result.distance}',
//                                         );
//                                         await FirebaseFirestore.instance
//                                             .collection('fitnessMetrics')
//                                             .doc(userId)
//                                             .update({
//                                               'steps': result.steps,
//                                               'calories': result.calories,
//                                               'distance': result.distance,
//                                               'lastUpdated':
//                                                   FieldValue.serverTimestamp(),
//                                             });
//                                         PedometerLogger.log(
//                                           '✅ Manual metrics update completed',
//                                         );
//                                       }
//                                     }
//                                   },
//                                 ),
//                                 const SizedBox(height: 16),
//                                 const StepCounterWidget(),
//                               ],
//                             ),
//                         loading: () => const SizedBox.shrink(),
//                         error: (_, __) => const _ErrorCard(),
//                       ),
//                     ),
//                     const SizedBox(height: 26),
//                     const FeatureGrid(),
//                     const SizedBox(height: 24),
//                     AnimatedSwitcher(
//                       duration: const Duration(milliseconds: 360),
//                       child: weeklyAsync.when(
//                         data: (stats) => WeeklyChartCard(stats: stats),
//                         loading: () => const SizedBox.shrink(),
//                         error: (_, __) => const SizedBox.shrink(),
//                       ),
//                     ),
//                     const SizedBox(height: 28),
//                     _buildChallengesSection(challengesAsync, context),
//                     const SizedBox(height: 80),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => Navigator.pushNamed(context, '/chatbot'),
//         icon: const Icon(Icons.chat_bubble_outline),
//         label: Text(
//           'Ask Coach',
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             // color: Colors.white,
//           ),
//         ),
//         // backgroundColor: const Color(0xFF6C5CE7),
//         backgroundColor: Color(0xFF163968),
//         foregroundColor: Colors.white,
//         elevation: 10,
//       ),
//     );
//   }

//   Widget _buildAppBar(BuildContext context) {
//     return SliverAppBar(
//       expandedHeight: 134,
//       pinned: true,

//       /*****************etha change kela aheya me ******************************** */
//       //backgroundColor: const Color(0xFF6C5CE7),
//       backgroundColor: Color(0xFF163968),
//       foregroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
//       ),
//       flexibleSpace: FlexibleSpaceBar(
//         titlePadding: const EdgeInsets.only(left: 22, bottom: 18),
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Row(
//               children: [
//                 Icon(Icons.fitness_center, color: Colors.white70, size: 24),
//                 const SizedBox(width: 10),
//                 Text(
//                   '100% AI-Automated',
//                   style: GoogleFonts.poppins(
//                     color: Colors.white70,
//                     fontSize: 17,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 5),
//             Text(
//               'Fitness Hub',
//               style: GoogleFonts.poppins(
//                 color: Colors.white,
//                 fontSize: 30,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.6,
//               ),
//             ),
//           ],
//         ),
//         background: Container(
//           decoration: const BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [Color(0xFF6C5CE7), Color(0xFF5F3DC4)],
//             ),
//           ),
//         ),
//       ),
//       actions: [
//         IconButton(
//           icon: const Icon(Icons.notifications_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//         IconButton(
//           icon: const Icon(Icons.settings_outlined, color: Colors.white),
//           onPressed: () {},
//         ),
//       ],
//       shadowColor: Colors.black54,
//       elevation: 14,
//     );
//   }

//   Widget _buildChallengesSection(
//     AsyncValue<List<Challenge>> challengesAsync,
//     BuildContext context,
//   ) {
//     final userEmail = FirebaseAuth.instance.currentUser?.email ?? '';
//     final activeCount = challengesAsync.maybeWhen(
//       data: (list) => list.length,
//       orElse: () => 0,
//     );

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         LayoutBuilder(
//           builder: (context, constraints) {
//             if (constraints.maxWidth > 550) {
//               return Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: ShaderMask(
//                       shaderCallback:
//                           (bounds) => const LinearGradient(
//                             colors: [Color(0xFF6C5CE7), Color(0xFF81DAF5)],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ).createShader(
//                             Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//                           ),
//                       child: Text(
//                         'Active Challenges',
//                         style: GoogleFonts.poppins(
//                           fontSize: 26,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.white,
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Text(
//                       '$activeCount ongoing  |  $userEmail',
//                       style: GoogleFonts.poppins(
//                         fontSize: 18,
//                         color: Colors.blueGrey.shade600,
//                         fontWeight: FontWeight.w600,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.edit_outlined, size: 24),
//                     label: Text(
//                       'Edit / View All',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 18,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF6C5CE7),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 20,
//                         vertical: 12,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       elevation: 10,
//                       shadowColor: Colors.deepPurpleAccent.withOpacity(0.7),
//                       foregroundColor: Colors.white,
//                       textStyle: const TextStyle(fontSize: 16),
//                       animationDuration: const Duration(milliseconds: 300),
//                     ),
//                     onPressed:
//                         () => Navigator.pushNamed(context, '/challenges_full'),
//                   ),
//                 ],
//               );
//             } else {
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   ShaderMask(
//                     shaderCallback:
//                         (bounds) => const LinearGradient(
//                           colors: [Color(0xFF6C5CE7), Color(0xFF81DAF5)],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ).createShader(
//                           Rect.fromLTWH(0, 0, bounds.width, bounds.height),
//                         ),
//                     child: Text(
//                       'Active Challenges',
//                       style: GoogleFonts.poppins(
//                         fontSize: 24,
//                         fontWeight: FontWeight.w700,
//                         color: Colors.white,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     '$activeCount ongoing  |  $userEmail',
//                     style: GoogleFonts.poppins(
//                       fontSize: 16,
//                       color: Colors.blueGrey.shade600,
//                       fontWeight: FontWeight.w600,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                   const SizedBox(height: 12),
//                   ElevatedButton.icon(
//                     icon: const Icon(Icons.edit_outlined, size: 22),
//                     label: Text(
//                       'Edit / View All',
//                       style: GoogleFonts.poppins(
//                         fontWeight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF6C5CE7),
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 14,
//                         vertical: 10,
//                       ),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       elevation: 10,
//                       shadowColor: Colors.deepPurpleAccent.withOpacity(0.7),
//                       foregroundColor: Colors.white,
//                       textStyle: const TextStyle(fontSize: 16),
//                       animationDuration: const Duration(milliseconds: 300),
//                     ),
//                     onPressed:
//                         () => Navigator.pushNamed(context, '/challenges_full'),
//                   ),
//                 ],
//               );
//             }
//           },
//         ),
//         const SizedBox(height: 12),
//         Text(
//           'Join challenges to compete, stay motivated & track progress',
//           style: GoogleFonts.poppins(
//             fontSize: 15,
//             color: Colors.blueGrey.shade300,
//           ),
//         ),
//         const SizedBox(height: 16),
//         challengesAsync.when(
//           data: (challenges) {
//             if (challenges.isEmpty) {
//               return _buildNoChallenges();
//             }
//             return Column(
//               children:
//                   challenges
//                       .take(3)
//                       .map(
//                         (c) => Padding(
//                           padding: const EdgeInsets.only(bottom: 15),
//                           child: MouseRegion(
//                             cursor: SystemMouseCursors.click,
//                             child: AnimatedContainer(
//                               duration: const Duration(milliseconds: 230),
//                               curve: Curves.easeInOut,
//                               decoration: BoxDecoration(
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black12,
//                                     blurRadius: 18,
//                                     offset: const Offset(0, 8),
//                                   ),
//                                 ],
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: ChallengeCard(challenge: c, onEdit: () {}),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             );
//           },
//           loading: () => const _LoadingCard(),
//           error: (_, __) => const SizedBox.shrink(),
//         ),
//       ],
//     );
//   }

//   Widget _buildNoChallenges() {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           children: [
//             Icon(
//               Icons.emoji_events_outlined,
//               size: 48,
//               color: Colors.grey[400],
//             ),
//             const SizedBox(height: 12),
//             Text(
//               'No active challenges',
//               style: GoogleFonts.poppins(
//                 color: Colors.grey[600],
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               'Join a challenge to compete with friends!',
//               style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // UPDATED: Real-time Firebase fetch with StreamBuilder
// class StepCounterWidget extends StatefulWidget {
//   const StepCounterWidget({Key? key}) : super(key: key);

//   @override
//   _StepCounterWidgetState createState() => _StepCounterWidgetState();
// }

// class _StepCounterWidgetState extends State<StepCounterWidget> {
//   late Stream<StepCount> _stepCountStream;
//   late StreamSubscription<StepCount> _subscription;
//   int _steps = 0;
//   bool _permissionDenied = false;
//   int _lastUploadedSteps = 0;

//   @override
//   void initState() {
//     super.initState();
//     PedometerLogger.log('🚀 StepCounterWidget initialized');
//     _initializePedometer();
//   }

//   void _initializePedometer() {
//     PedometerLogger.log('⚙️ Initializing Pedometer...');
//     requestActivityRecognitionPermission().then((granted) {
//       if (granted) {
//         PedometerLogger.log(
//           '📡 Permission granted! Starting pedometer stream...',
//         );
//         _stepCountStream = Pedometer.stepCountStream;
//         _subscription = _stepCountStream.listen(
//           _onStepCount,
//           onError: _onStepCountError,
//         );
//         PedometerLogger.log(
//           '✅ Pedometer stream successfully initialized and listening',
//         );
//       } else {
//         PedometerLogger.log('❌ Permission denied - Pedometer unavailable');
//         setState(() {
//           _permissionDenied = true;
//         });
//       }
//     });
//   }

//   void _onStepCount(StepCount event) {
//     if (mounted) {
//       if (_steps != event.steps) {
//         final stepDifference = event.steps - _steps;
//         PedometerLogger.log(
//           '👟 Step detected! Current: ${event.steps} | Added: $stepDifference | Timestamp: ${event.timeStamp}',
//         );
//       }

//       setState(() {
//         _steps = event.steps;
//       });

//       if (_steps != _lastUploadedSteps && _steps > 0) {
//         _lastUploadedSteps = _steps;
//         PedometerLogger.log('🔄 Triggering Firebase upload for step: $_steps');
//         uploadStepsToFirebaseInstant(_steps);
//       }
//     }
//   }

//   void _onStepCountError(dynamic error) {
//     PedometerLogger.log('⚠️ Pedometer error detected: $error');
//     if (mounted) {
//       setState(() {
//         _permissionDenied = true;
//       });
//     }
//   }

//   void _addTestSteps(int count) {
//     PedometerLogger.log('🧪 TEST MODE: Adding $count test steps');
//     setState(() {
//       _steps += count;
//       _lastUploadedSteps = _steps;
//     });
//     uploadStepsToFirebaseInstant(_steps);
//   }

//   @override
//   void dispose() {
//     PedometerLogger.log(
//       '🛑 StepCounterWidget disposing - closing pedometer stream',
//     );
//     _subscription.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (_permissionDenied) {
//       return Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: Colors.red.shade50,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: Colors.red.shade300),
//         ),
//         child: Row(
//           children: [
//             Icon(Icons.warning_outlined, color: Colors.red.shade700),
//             const SizedBox(width: 12),
//             Expanded(
//               child: Text(
//                 'Enable permissions to track steps',
//                 style: GoogleFonts.poppins(
//                   fontSize: 14,
//                   color: Colors.red.shade700,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       );
//     }

//     // StreamBuilder to listen to real-time Firebase updates
//     return StreamBuilder<int>(
//       stream: getStepsStream(),
//       initialData: _steps,
//       builder: (context, snapshot) {
//         int firebaseSteps = snapshot.data ?? _steps;
//         PedometerLogger.log(
//           '🎯 UI Updated - Local: $_steps | Firebase: $firebaseSteps',
//         );

//         return Column(
//           children: [
//             Container(
//               padding: const EdgeInsets.all(16),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF6C5CE7).withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(12),
//                 border: Border.all(
//                   color: const Color(0xFF6C5CE7).withOpacity(0.3),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'Real-time Steps',
//                         style: GoogleFonts.poppins(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         'Local: $_steps | Firebase: $firebaseSteps',
//                         style: GoogleFonts.poppins(
//                           fontSize: 12,
//                           color: Colors.grey[600],
//                         ),
//                       ),
//                     ],
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.end,
//                     children: [
//                       Text(
//                         '$firebaseSteps',
//                         style: GoogleFonts.poppins(
//                           fontSize: 32,
//                           fontWeight: FontWeight.w700,
//                           color: const Color(0xFF6C5CE7),
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 8,
//                           vertical: 4,
//                         ),
//                         decoration: BoxDecoration(
//                           color: Colors.green.shade100,
//                           borderRadius: BorderRadius.circular(6),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(
//                               Icons.cloud_done,
//                               size: 14,
//                               color: Colors.green[700],
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               'Live Sync',
//                               style: GoogleFonts.poppins(
//                                 fontSize: 11,
//                                 color: Colors.green[700],
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 12),
//             // TEST BUTTONS
//             Row(
//               children: [
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () => _addTestSteps(10),
//                     icon: const Icon(Icons.add),
//                     label: Text(
//                       'Add +10 Steps',
//                       style: GoogleFonts.poppins(fontSize: 12),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.orange,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     onPressed: () => _addTestSteps(50),
//                     icon: const Icon(Icons.add_circle),
//                     label: Text(
//                       'Add +50 Steps',
//                       style: GoogleFonts.poppins(fontSize: 12),
//                     ),
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.orange,
//                       foregroundColor: Colors.white,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               '✅ Steps syncing to Firebase in real-time',
//               style: GoogleFonts.poppins(
//                 fontSize: 12,
//                 color: Colors.green.shade700,
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }

// class _MetricsEditResult {
//   final int steps;
//   final int calories;
//   final double distance;

//   _MetricsEditResult({
//     required this.steps,
//     required this.calories,
//     required this.distance,
//   });
// }

// class _MetricsEditDialog extends StatefulWidget {
//   final FitnessMetric initial;

//   const _MetricsEditDialog({required this.initial});

//   @override
//   State<_MetricsEditDialog> createState() => _MetricsEditDialogState();
// }

// class _MetricsEditDialogState extends State<_MetricsEditDialog> {
//   late TextEditingController _steps;
//   late TextEditingController _calories;
//   late TextEditingController _distance;

//   @override
//   void initState() {
//     super.initState();
//     _steps = TextEditingController(text: widget.initial.steps.toString());
//     _calories = TextEditingController(text: widget.initial.calories.toString());
//     _distance = TextEditingController(
//       text: widget.initial.distance.toStringAsFixed(2),
//     );
//   }

//   @override
//   void dispose() {
//     _steps.dispose();
//     _calories.dispose();
//     _distance.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AlertDialog(
//       title: Text(
//         'Edit Today\'s Progress',
//         style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
//       ),
//       content: SingleChildScrollView(
//         child: Column(
//           children: [
//             TextField(
//               controller: _steps,
//               decoration: const InputDecoration(labelText: 'Steps'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: _calories,
//               decoration: const InputDecoration(labelText: 'Calories'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: _distance,
//               decoration: const InputDecoration(labelText: 'Distance (km)'),
//               keyboardType: const TextInputType.numberWithOptions(
//                 decimal: true,
//               ),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         TextButton(
//           child: const Text('Cancel'),
//           onPressed: () => Navigator.pop(context),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: const Color(0xFF6C5CE7),
//           ),
//           child: Text('Save', style: GoogleFonts.poppins(color: Colors.white)),
//           onPressed: () {
//             Navigator.pop(
//               context,
//               _MetricsEditResult(
//                 steps: int.tryParse(_steps.text) ?? widget.initial.steps,
//                 calories:
//                     int.tryParse(_calories.text) ?? widget.initial.calories,
//                 distance:
//                     double.tryParse(_distance.text) ?? widget.initial.distance,
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }
// }

// class _LoadingCard extends StatelessWidget {
//   const _LoadingCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: const Padding(
//         padding: EdgeInsets.all(38),
//         child: Center(
//           child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
//         ),
//       ),
//     );
//   }
// }

// class _ErrorCard extends StatelessWidget {
//   const _ErrorCard();

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Text(
//           'Unable to load data',
//           style: GoogleFonts.poppins(color: Colors.grey[600]),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pedometer/pedometer.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:async';
import '../providers/fitness_providers.dart';
import '../models/fitness_models.dart';
import '../widgets/ai_coach_card.dart';
import '../widgets/today_overview_card.dart';
import '../widgets/feature_grid.dart';
import '../widgets/weekly_chart_card.dart';
import '../widgets/challenge_card.dart';

// Logger utility
class PedometerLogger {
  static final List<String> _logs = [];

  static void log(String message) {
    final timestamp = DateTime.now().toString();
    final logEntry = '[$timestamp] $message';
    _logs.add(logEntry);
    print(logEntry);

    if (_logs.length > 100) {
      _logs.removeAt(0);
    }
  }

  static List<String> getLogs() => _logs;
  static void clearLogs() => _logs.clear();
}

Future<bool> requestActivityRecognitionPermission() async {
  PedometerLogger.log('🔍 Checking Activity Recognition permission...');

  if (await Permission.activityRecognition.isGranted) {
    PedometerLogger.log('✅ Activity Recognition permission already granted');
    return true;
  } else {
    PedometerLogger.log(
      '📱 Requesting Activity Recognition permission from user...',
    );
    final status = await Permission.activityRecognition.request();
    PedometerLogger.log('📋 Permission request status: $status');
    return status.isGranted;
  }
}

// Upload steps to Firebase AND refresh UI
Future<void> uploadStepsToFirebaseInstant(int steps) async {
  try {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId != null && steps > 0) {
      PedometerLogger.log('📤 Uploading steps to Firebase: $steps steps');

      await FirebaseFirestore.instance
          .collection('fitnessMetrics')
          .doc(userId)
          .set({
            'steps': steps,
            'lastUpdated': FieldValue.serverTimestamp(),
            'updatedAt': DateTime.now().toIso8601String(),
          }, SetOptions(merge: true));

      PedometerLogger.log('✅ Firebase sync successful: $steps steps uploaded');
    }
  } catch (e) {
    PedometerLogger.log('❌ Firebase upload error: $e');
  }
}

// Stream to listen to real-time Firebase updates
Stream<int> getStepsStream() {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    return Stream.value(0);
  }

  return FirebaseFirestore.instance
      .collection('fitnessMetrics')
      .doc(userId)
      .snapshots()
      .map((snapshot) {
        final steps = snapshot.data()?['steps'] ?? 0;
        PedometerLogger.log(
          '📡 Real-time Firebase update received: $steps steps',
        );
        return steps as int;
      });
}

class StudentFitnessPage extends ConsumerWidget {
  const StudentFitnessPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final metricsAsync = ref.watch(fitnessMetricsProvider);
    final weeklyAsync = ref.watch(weeklyStatsProvider);
    final coachAsync = ref.watch(aiCoachProvider);
    final challengesAsync = ref.watch(challengesProvider);

    final isLoading =
        metricsAsync.isLoading ||
        weeklyAsync.isLoading ||
        coachAsync.isLoading ||
        challengesAsync.isLoading;

    if (isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFFF7F6FD),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FD),
      body: RefreshIndicator(
        onRefresh: () async {
          PedometerLogger.log('🔄 Refreshing fitness data...');
          await Future.wait([
            ref.refresh(fitnessMetricsProvider.future),
            ref.refresh(weeklyStatsProvider.future),
            ref.refresh(aiCoachProvider.future),
            ref.refresh(challengesProvider.future),
          ]);
          PedometerLogger.log('✅ Fitness data refresh complete');
        },
        child: CustomScrollView(
          slivers: [
            _buildAppBar(context),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 380),
                      child: coachAsync.when(
                        data: (advice) => AICoachCard(advice: advice),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                    ),
                    const SizedBox(height: 18),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      child: metricsAsync.when(
                        data:
                            (metrics) => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TodayOverviewCard(
                                  metrics: metrics,
                                  onEdit: () async {
                                    final result =
                                        await showDialog<_MetricsEditResult>(
                                          context: context,
                                          builder:
                                              (context) => _MetricsEditDialog(
                                                initial: metrics,
                                              ),
                                        );
                                    if (result != null) {
                                      final userId =
                                          FirebaseAuth
                                              .instance
                                              .currentUser
                                              ?.uid;
                                      if (userId != null) {
                                        PedometerLogger.log(
                                          '✏️ Manually editing metrics - Steps: ${result.steps}, Calories: ${result.calories}, Distance: ${result.distance}',
                                        );
                                        await FirebaseFirestore.instance
                                            .collection('fitnessMetrics')
                                            .doc(userId)
                                            .update({
                                              'steps': result.steps,
                                              'calories': result.calories,
                                              'distance': result.distance,
                                              'lastUpdated':
                                                  FieldValue.serverTimestamp(),
                                            });
                                        PedometerLogger.log(
                                          '✅ Manual metrics update completed',
                                        );
                                      }
                                    }
                                  },
                                ),
                                const SizedBox(height: 16),
                                const StepCounterWidget(),
                              ],
                            ),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const _ErrorCard(),
                      ),
                    ),
                    const SizedBox(height: 26),
                    const FeatureGrid(),
                    const SizedBox(height: 24),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 360),
                      child: weeklyAsync.when(
                        data: (stats) => WeeklyChartCard(stats: stats),
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                      ),
                    ),
                    const SizedBox(height: 28),
                    _buildChallengesSection(challengesAsync, context),
                    const SizedBox(height: 80),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/chatbot'),
        icon: const Icon(Icons.chat_bubble_outline),
        label: Text(
          'Ask Coach',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            // color: Colors.white,
          ),
        ),
        // backgroundColor: const Color(0xFF6C5CE7),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
        elevation: 10,
      ),
    );
  }

  // // ✅ UPDATED _buildAppBar for consistent gradient display (Fixes scrolling issue)
  // Widget _buildAppBar(BuildContext context) {
  //   // Original Gradient Colors from FlexibleSpaceBar background
  //   const List<Color> appBarGradientColors = [
  //     Color(0xFF6C5CE7),
  //     Color(0xFF5F3DC4),
  //   ];
  //   // Pinned color set to the gradient start color
  //   const Color _pinnedColor = Color(0xFF6C5CE7);

  //   return SliverAppBar(
  //     expandedHeight: 134,
  //     pinned: true,

  //     // ✅ FIX: Set backgroundColor to the gradient's base color.
  //     // This ensures the AppBar remains colored when pinned (scrolled up).
  //     backgroundColor: _pinnedColor,

  //     foregroundColor: Colors.white,
  //     shape: const RoundedRectangleBorder(
  //       borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
  //     ),

  //     flexibleSpace: FlexibleSpaceBar(
  //       titlePadding: const EdgeInsets.only(left: 22, bottom: 18),
  //       title: Column(
  //         crossAxisAlignment: CrossAxisAlignment.start,
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           Row(
  //             children: [
  //               Icon(Icons.fitness_center, color: Colors.white70, size: 24),
  //               const SizedBox(width: 10),
  //               Text(
  //                 '100% AI-Automated',
  //                 style: GoogleFonts.poppins(
  //                   color: Colors.white70,
  //                   fontSize: 17,
  //                   fontWeight: FontWeight.w500,
  //                 ),
  //               ),
  //             ],
  //           ),
  //           const SizedBox(height: 5),
  //           Text(
  //             'Fitness Hub',
  //             style: GoogleFonts.poppins(
  //               color: Colors.white,
  //               fontSize: 30,
  //               fontWeight: FontWeight.w700,
  //               letterSpacing: 0.6,
  //             ),
  //           ),
  //         ],
  //       ),
  //       // ✅ FIX: Use background property of FlexibleSpaceBar for the gradient.
  //       // This gradient covers the pinned background color when expanded.
  //       background: Container(
  //         decoration: const BoxDecoration(
  //           gradient: LinearGradient(
  //             begin: Alignment.topLeft,
  //             end: Alignment.bottomRight,
  //             colors: appBarGradientColors, // Using the defined gradient colors
  //           ),
  //         ),
  //       ),
  //     ),
  //     actions: [
  //       IconButton(
  //         icon: const Icon(Icons.notifications_outlined, color: Colors.white),
  //         onPressed: () {},
  //       ),
  //       IconButton(
  //         icon: const Icon(Icons.settings_outlined, color: Colors.white),
  //         onPressed: () {},
  //       ),
  //     ],
  //     shadowColor: Colors.black54,
  //     elevation: 14,
  //   );
  // }

  Widget _buildAppBar(BuildContext context) {
    // ✅ REQUIRED COLOR: Dark Blue Solid Color
    const Color requiredAppBarColor = Color(0xFF163968);

    return SliverAppBar(
      expandedHeight: 134,
      pinned: true,

      // ✅ CORRECTION 1: Set backgroundColor to the required solid color.
      // Yeh color Pinned state aur expanded state (background) dono mein dikhega.
      backgroundColor: requiredAppBarColor,

      foregroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(26)),
      ),

      flexibleSpace: FlexibleSpaceBar(
        titlePadding: const EdgeInsets.only(left: 22, bottom: 18),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(Icons.fitness_center, color: Colors.white70, size: 24),
                const SizedBox(width: 10),
                Text(
                  '100% AI-Automated',
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                    fontSize: 17,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              'Fitness Hub',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
              ),
            ),
          ],
        ),
        // ✅ CORRECTION 2: Background ko solid color Container set karna.
        // Purane gradient logic ko is solid color se replace kiya.
        background: Container(color: requiredAppBarColor),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications_outlined, color: Colors.white),
          onPressed: () {},
        ),
        IconButton(
          icon: const Icon(Icons.settings_outlined, color: Colors.white),
          onPressed: () {},
        ),
      ],
      shadowColor: Colors.black54,
      elevation: 14,
    );
  }

  Widget _buildChallengesSection(
    AsyncValue<List<Challenge>> challengesAsync,
    BuildContext context,
  ) {
    final userEmail = FirebaseAuth.instance.currentUser?.email ?? '';
    final activeCount = challengesAsync.maybeWhen(
      data: (list) => list.length,
      orElse: () => 0,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 550) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: ShaderMask(
                      shaderCallback:
                          (bounds) => const LinearGradient(
                            colors: [Color(0xFF6C5CE7), Color(0xFF81DAF5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(
                            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                          ),
                      child: Text(
                        'Active Challenges',
                        style: GoogleFonts.poppins(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      '$activeCount ongoing  |  $userEmail',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        color: Colors.blueGrey.shade600,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.edit_outlined, size: 24),
                    label: Text(
                      'Edit / View All',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 10,
                      shadowColor: Colors.deepPurpleAccent.withOpacity(0.7),
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(fontSize: 16),
                      animationDuration: const Duration(milliseconds: 300),
                    ),
                    onPressed:
                        () => Navigator.pushNamed(context, '/challenges_full'),
                  ),
                ],
              );
            } else {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ShaderMask(
                    shaderCallback:
                        (bounds) => const LinearGradient(
                          colors: [Color(0xFF6C5CE7), Color(0xFF81DAF5)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(
                          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                        ),
                    child: Text(
                      'Active Challenges',
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$activeCount ongoing  |  $userEmail',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.blueGrey.shade600,
                      fontWeight: FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton.icon(
                    icon: const Icon(Icons.edit_outlined, size: 22),
                    label: Text(
                      'Edit / View All',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C5CE7),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 10,
                      shadowColor: Colors.deepPurpleAccent.withOpacity(0.7),
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(fontSize: 16),
                      animationDuration: const Duration(milliseconds: 300),
                    ),
                    onPressed:
                        () => Navigator.pushNamed(context, '/challenges_full'),
                  ),
                ],
              );
            }
          },
        ),
        const SizedBox(height: 12),
        Text(
          'Join challenges to compete, stay motivated & track progress',
          style: GoogleFonts.poppins(
            fontSize: 15,
            color: Colors.blueGrey.shade300,
          ),
        ),
        const SizedBox(height: 16),
        challengesAsync.when(
          data: (challenges) {
            if (challenges.isEmpty) {
              return _buildNoChallenges();
            }
            return Column(
              children:
                  challenges
                      .take(3)
                      .map(
                        (c) => Padding(
                          padding: const EdgeInsets.only(bottom: 15),
                          child: MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 230),
                              curve: Curves.easeInOut,
                              decoration: BoxDecoration(
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black12,
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: ChallengeCard(challenge: c, onEdit: () {}),
                            ),
                          ),
                        ),
                      )
                      .toList(),
            );
          },
          loading: () => const _LoadingCard(),
          error: (_, __) => const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildNoChallenges() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(
              Icons.emoji_events_outlined,
              size: 48,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 12),
            Text(
              'No active challenges',
              style: GoogleFonts.poppins(
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Join a challenge to compete with friends!',
              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}

// UPDATED: Real-time Firebase fetch with StreamBuilder
class StepCounterWidget extends StatefulWidget {
  const StepCounterWidget({Key? key}) : super(key: key);

  @override
  _StepCounterWidgetState createState() => _StepCounterWidgetState();
}

class _StepCounterWidgetState extends State<StepCounterWidget> {
  late Stream<StepCount> _stepCountStream;
  late StreamSubscription<StepCount> _subscription;
  int _steps = 0;
  bool _permissionDenied = false;
  int _lastUploadedSteps = 0;

  @override
  void initState() {
    super.initState();
    PedometerLogger.log('🚀 StepCounterWidget initialized');
    _initializePedometer();
  }

  void _initializePedometer() {
    PedometerLogger.log('⚙️ Initializing Pedometer...');
    requestActivityRecognitionPermission().then((granted) {
      if (granted) {
        PedometerLogger.log(
          '📡 Permission granted! Starting pedometer stream...',
        );
        _stepCountStream = Pedometer.stepCountStream;
        _subscription = _stepCountStream.listen(
          _onStepCount,
          onError: _onStepCountError,
        );
        PedometerLogger.log(
          '✅ Pedometer stream successfully initialized and listening',
        );
      } else {
        PedometerLogger.log('❌ Permission denied - Pedometer unavailable');
        setState(() {
          _permissionDenied = true;
        });
      }
    });
  }

  void _onStepCount(StepCount event) {
    if (mounted) {
      if (_steps != event.steps) {
        final stepDifference = event.steps - _steps;
        PedometerLogger.log(
          '👟 Step detected! Current: ${event.steps} | Added: $stepDifference | Timestamp: ${event.timeStamp}',
        );
      }

      setState(() {
        _steps = event.steps;
      });

      if (_steps != _lastUploadedSteps && _steps > 0) {
        _lastUploadedSteps = _steps;
        PedometerLogger.log('🔄 Triggering Firebase upload for step: $_steps');
        uploadStepsToFirebaseInstant(_steps);
      }
    }
  }

  void _onStepCountError(dynamic error) {
    PedometerLogger.log('⚠️ Pedometer error detected: $error');
    if (mounted) {
      setState(() {
        _permissionDenied = true;
      });
    }
  }

  void _addTestSteps(int count) {
    PedometerLogger.log('🧪 TEST MODE: Adding $count test steps');
    setState(() {
      _steps += count;
      _lastUploadedSteps = _steps;
    });
    uploadStepsToFirebaseInstant(_steps);
  }

  @override
  void dispose() {
    PedometerLogger.log(
      '🛑 StepCounterWidget disposing - closing pedometer stream',
    );
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_permissionDenied) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.red.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.red.shade300),
        ),
        child: Row(
          children: [
            Icon(Icons.warning_outlined, color: Colors.red.shade700),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Enable permissions to track steps',
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Colors.red.shade700,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      );
    }

    // StreamBuilder to listen to real-time Firebase updates
    return StreamBuilder<int>(
      stream: getStepsStream(),
      initialData: _steps,
      builder: (context, snapshot) {
        int firebaseSteps = snapshot.data ?? _steps;
        PedometerLogger.log(
          '🎯 UI Updated - Local: $_steps | Firebase: $firebaseSteps',
        );

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF6C5CE7).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF6C5CE7).withOpacity(0.3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Real-time Steps',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Local: $_steps | Firebase: $firebaseSteps',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '$firebaseSteps',
                        style: GoogleFonts.poppins(
                          fontSize: 32,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF6C5CE7),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.cloud_done,
                              size: 14,
                              color: Colors.green[700],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Live Sync',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                color: Colors.green[700],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            // TEST BUTTONS
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _addTestSteps(10),
                    icon: const Icon(Icons.add),
                    label: Text(
                      'Add +10 Steps',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _addTestSteps(50),
                    icon: const Icon(Icons.add_circle),
                    label: Text(
                      'Add +50 Steps',
                      style: GoogleFonts.poppins(fontSize: 12),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Text(
            //   '✅ Steps syncing to Firebase in real-time',
            //   style: GoogleFonts.poppins(
            //     fontSize: 12,
            //     color: Colors.green.shade700,
            //     fontStyle: FontStyle.italic,
            //   ),
            // ),
          ],
        );
      },
    );
  }
}

class _MetricsEditResult {
  final int steps;
  final int calories;
  final double distance;

  _MetricsEditResult({
    required this.steps,
    required this.calories,
    required this.distance,
  });
}

class _MetricsEditDialog extends StatefulWidget {
  final FitnessMetric initial;

  const _MetricsEditDialog({required this.initial});

  @override
  State<_MetricsEditDialog> createState() => _MetricsEditDialogState();
}

class _MetricsEditDialogState extends State<_MetricsEditDialog> {
  late TextEditingController _steps;
  late TextEditingController _calories;
  late TextEditingController _distance;

  @override
  void initState() {
    super.initState();
    _steps = TextEditingController(text: widget.initial.steps.toString());
    _calories = TextEditingController(text: widget.initial.calories.toString());
    _distance = TextEditingController(
      text: widget.initial.distance.toStringAsFixed(2),
    );
  }

  @override
  void dispose() {
    _steps.dispose();
    _calories.dispose();
    _distance.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Edit Today\'s Progress',
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _steps,
              decoration: const InputDecoration(labelText: 'Steps'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _calories,
              decoration: const InputDecoration(labelText: 'Calories'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _distance,
              decoration: const InputDecoration(labelText: 'Distance (km)'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          child: const Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6C5CE7),
          ),
          child: Text('Save', style: GoogleFonts.poppins(color: Colors.white)),
          onPressed: () {
            Navigator.pop(
              context,
              _MetricsEditResult(
                steps: int.tryParse(_steps.text) ?? widget.initial.steps,
                calories:
                    int.tryParse(_calories.text) ?? widget.initial.calories,
                distance:
                    double.tryParse(_distance.text) ?? widget.initial.distance,
              ),
            );
          },
        ),
      ],
    );
  }
}

class _LoadingCard extends StatelessWidget {
  const _LoadingCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: const Padding(
        padding: EdgeInsets.all(38),
        child: Center(
          child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          'Unable to load data',
          style: GoogleFonts.poppins(color: Colors.grey[600]),
        ),
      ),
    );
  }
}
