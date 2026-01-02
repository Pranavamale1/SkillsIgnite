// import 'package:flutter/material.dart';
// import '../models/fitness_models.dart';

// class TodayOverviewCard extends StatelessWidget {
//   final FitnessMetric metrics;

//   const TodayOverviewCard({super.key, required this.metrics});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.grey[50],
//       child: Padding(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Today\'s Progress',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _MetricCircle(
//                   value: metrics.steps,
//                   goal: metrics.stepGoal,
//                   label: 'Steps',
//                   icon: Icons.directions_walk,
//                   color: const Color(0xFF00B894),
//                 ),
//                 _MetricCircle(
//                   value: metrics.calories,
//                   goal: 500,
//                   label: 'Calories',
//                   icon: Icons.local_fire_department,
//                   color: const Color(0xFFFF7675),
//                 ),
//                 _MetricCircle(
//                   value: (metrics.distance * 1000).toInt(),
//                   goal: 5000,
//                   label: 'Meters',
//                   icon: Icons.straighten,
//                   color: const Color(0xFF74B9FF),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _MetricCircle extends StatelessWidget {
//   final int value;
//   final int goal;
//   final String label;
//   final IconData icon;
//   final Color color;

//   const _MetricCircle({
//     required this.value,
//     required this.goal,
//     required this.label,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final progress = (value / goal).clamp(0.0, 1.0);

//     return Column(
//       children: [
//         SizedBox(
//           width: 80,
//           height: 80,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               SizedBox(
//                 width: 80,
//                 height: 80,
//                 child: CircularProgressIndicator(
//                   value: progress,
//                   strokeWidth: 6,
//                   backgroundColor: color.withOpacity(0.2),
//                   valueColor: AlwaysStoppedAnimation(color),
//                 ),
//               ),
//               Icon(icon, color: color, size: 28),
//             ],
//           ),
//         ),
//         const SizedBox(height: 8),
//         Text(
//           value.toString(),
//           style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
//         ),
//         Text(
//           label,
//           style: TextStyle(color: Colors.grey[600], fontSize: 12),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../models/fitness_models.dart';

// class TodayOverviewCard extends StatelessWidget {
//   final FitnessMetric metrics;
//   final VoidCallback? onEdit; // Added editable handler (optional)

//   const TodayOverviewCard({super.key, required this.metrics, this.onEdit});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       color: Colors.grey[50],
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       elevation: 2,
//       shadowColor: Colors.black12,
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 const Text(
//                   "Today's Progress",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//                 const Spacer(),
//                 if (onEdit != null)
//                   IconButton(
//                     icon: const Icon(Icons.edit_outlined, color: Color(0xFF6C5CE7)),
//                     tooltip: 'Edit today\'s stats',
//                     onPressed: onEdit,
//                   ),
//               ],
//             ),
//             const SizedBox(height: 18),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 AnimatedMetricCircle(
//                   value: metrics.steps,
//                   goal: metrics.stepGoal,
//                   label: 'Steps',
//                   icon: Icons.directions_walk,
//                   color: const Color(0xFF00B894),
//                 ),
//                 AnimatedMetricCircle(
//                   value: metrics.calories,
//                   goal: 500,
//                   label: 'Calories',
//                   icon: Icons.local_fire_department,
//                   color: const Color(0xFFFF7675),
//                 ),
//                 AnimatedMetricCircle(
//                   value: (metrics.distance * 1000).toInt(),
//                   goal: 5000,
//                   label: 'Meters',
//                   icon: Icons.straighten,
//                   color: const Color(0xFF74B9FF),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 10),
//             // Stylish goal status bar (optional)
//             LinearProgressIndicator(
//               value: metrics.steps / metrics.stepGoal,
//               backgroundColor: Colors.grey[300],
//               valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF00B894)),
//               minHeight: 7,
//             ),
//             const SizedBox(height: 8),
//             Text(
//               metrics.goalMet ? "Goal reached 🎉" : "Keep going!",
//               style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: metrics.goalMet ? Colors.green : Colors.grey[600],
//                   fontSize: 14),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // Circular metric display with animated transitions
// class AnimatedMetricCircle extends StatelessWidget {
//   final int value;
//   final int goal;
//   final String label;
//   final IconData icon;
//   final Color color;

//   const AnimatedMetricCircle({
//     required this.value,
//     required this.goal,
//     required this.label,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final progress = (value / goal).clamp(0.0, 1.0);

//     return Column(
//       children: [
//         SizedBox(
//           width: 86,
//           height: 86,
//           child: TweenAnimationBuilder<double>(
//             tween: Tween(begin: 0.0, end: progress),
//             duration: const Duration(milliseconds: 600),
//             curve: Curves.easeOutCubic,
//             builder: (context, animValue, _) => Stack(
//               alignment: Alignment.center,
//               children: [
//                 SizedBox(
//                   width: 80,
//                   height: 80,
//                   child: CircularProgressIndicator(
//                     value: animValue,
//                     strokeWidth: 6,
//                     backgroundColor: color.withOpacity(0.15),
//                     valueColor: AlwaysStoppedAnimation(color),
//                   ),
//                 ),
//                 Icon(icon, color: color, size: 32),
//               ],
//             ),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Text(
//           value.toString(),
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 18,
//               color: color
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(
//             color: Colors.grey[700],
//             fontSize: 13,
//             letterSpacing: 0.1,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../models/fitness_models.dart';

// class TodayOverviewCard extends StatelessWidget {
//   final FitnessMetric metrics;
//   final VoidCallback? onEdit;

//   const TodayOverviewCard({super.key, required this.metrics, this.onEdit});

//   @override
//   Widget build(BuildContext context) {
//     // Make progress is always a double
//     final double progress =
//         metrics.stepGoal == 0
//             ? 0.0
//             : (metrics.steps / metrics.stepGoal).clamp(0.0, 1.0);

//     return Card(
//       color: Colors.white,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       elevation: 3,
//       shadowColor: Colors.black12,
//       child: Padding(
//         padding: const EdgeInsets.all(24),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Text(
//                   "Today's Progress",
//                   style: GoogleFonts.poppins(
//                     fontSize: 21,
//                     color: Color(0xFF172748),
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const Spacer(),
//                 if (onEdit != null)
//                   IconButton(
//                     icon: const Icon(
//                       Icons.edit_outlined,
//                       color: Color(0xFF6C5CE7),
//                     ),
//                     tooltip: 'Edit today\'s stats',
//                     onPressed: onEdit,
//                   ),
//               ],
//             ),
//             const SizedBox(height: 17),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 AnimatedMetricCircle(
//                   value: metrics.steps,
//                   goal: metrics.stepGoal,
//                   label: 'Steps',
//                   icon: Icons.directions_walk,
//                   color: const Color(0xFF00B894),
//                 ),
//                 AnimatedMetricCircle(
//                   value: metrics.calories,
//                   goal: 500,
//                   label: 'Calories',
//                   icon: Icons.local_fire_department,
//                   color: const Color(0xFFFF7675),
//                 ),
//                 AnimatedMetricCircle(
//                   value: (metrics.distance * 1000).toInt(),
//                   goal: 5000,
//                   label: 'Meters',
//                   icon: Icons.straighten,
//                   color: const Color(0xFF74B9FF),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 14),
//             TweenAnimationBuilder<double>(
//               tween: Tween<double>(begin: 0.0, end: progress),
//               curve: Curves.easeOut,
//               duration: const Duration(milliseconds: 800),
//               builder:
//                   (context, value, _) => LinearProgressIndicator(
//                     value: value,
//                     backgroundColor: Colors.grey[200],
//                     valueColor: const AlwaysStoppedAnimation<Color>(
//                       Color(0xFF00B894),
//                     ),
//                     minHeight: 8,
//                     borderRadius: BorderRadius.circular(20),
//                   ),
//             ),
//             const SizedBox(height: 10),
//             Row(
//               children: [
//                 Icon(
//                   metrics.goalMet ? Icons.verified : Icons.trending_up_rounded,
//                   color: metrics.goalMet ? Colors.green : Colors.grey[500],
//                   size: 18,
//                 ),
//                 const SizedBox(width: 8),
//                 Text(
//                   metrics.goalMet ? "Goal reached 🎉" : "Keep going!",
//                   style: GoogleFonts.poppins(
//                     fontWeight: FontWeight.w600,
//                     color: metrics.goalMet ? Colors.green : Colors.grey[600],
//                     fontSize: 15,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class AnimatedMetricCircle extends StatelessWidget {
//   final int value;
//   final int goal;
//   final String label;
//   final IconData icon;
//   final Color color;

//   const AnimatedMetricCircle({
//     required this.value,
//     required this.goal,
//     required this.label,
//     required this.icon,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Ensure the progress value is a double and clamped
//     final double progress = (goal > 0 ? value / goal : 0.0).clamp(0.0, 1.0);

//     return Column(
//       children: [
//         SizedBox(
//           width: 82,
//           height: 82,
//           child: TweenAnimationBuilder<double>(
//             tween: Tween<double>(begin: 0.0, end: progress),
//             duration: const Duration(milliseconds: 600),
//             curve: Curves.easeOutCubic,
//             builder:
//                 (context, animValue, _) => Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     SizedBox(
//                       width: 77,
//                       height: 77,
//                       child: CircularProgressIndicator(
//                         value: animValue,
//                         strokeWidth: 7,
//                         backgroundColor: color.withOpacity(0.13),
//                         valueColor: AlwaysStoppedAnimation(color),
//                       ),
//                     ),
//                     Icon(icon, color: color, size: 30),
//                   ],
//                 ),
//           ),
//         ),
//         const SizedBox(height: 7),
//         Text(
//           value.toString(),
//           style: GoogleFonts.poppins(
//             fontWeight: FontWeight.bold,
//             fontSize: 17,
//             color: color,
//           ),
//         ),
//         Text(
//           label,
//           style: GoogleFonts.poppins(
//             color: Colors.grey[700],
//             fontSize: 13,
//             letterSpacing: 0.1,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/fitness_models.dart';

class TodayOverviewCard extends StatelessWidget {
  final FitnessMetric metrics;
  final VoidCallback? onEdit;

  const TodayOverviewCard({super.key, required this.metrics, this.onEdit});

  @override
  Widget build(BuildContext context) {
    final double progress =
        metrics.stepGoal == 0
            ? 0.0
            : (metrics.steps / metrics.stepGoal).clamp(0.0, 1.0);

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 3,
      shadowColor: Colors.black12,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  "Today's Progress",
                  style: GoogleFonts.poppins(
                    fontSize: 21,
                    color: Color(0xFF172748),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(
                    Icons.edit_outlined,
                    color: Color(0xFF6C5CE7),
                  ),
                  tooltip: 'Edit today\'s stats',
                  onPressed: () async {
                    final result = await showDialog<_MetricsEditResult>(
                      context: context,
                      builder:
                          (context) => _MetricsEditDialog(initial: metrics),
                    );
                    if (result != null) {
                      final userId = FirebaseAuth.instance.currentUser?.uid;
                      if (userId != null) {
                        await FirebaseFirestore.instance
                            .collection('fitnessMetrics')
                            .doc(userId)
                            .update({
                              'steps': result.steps,
                              'calories': result.calories,
                              'distance': result.distance,
                            });
                      }
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 17),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AnimatedMetricCircle(
                  value: metrics.steps,
                  goal: metrics.stepGoal,
                  label: 'Steps',
                  icon: Icons.directions_walk,
                  color: const Color(0xFF00B894),
                ),
                AnimatedMetricCircle(
                  value: metrics.calories,
                  goal: 500,
                  label: 'Calories',
                  icon: Icons.local_fire_department,
                  color: const Color(0xFFFF7675),
                ),
                AnimatedMetricCircle(
                  value: (metrics.distance * 1000).toInt(),
                  goal: 5000,
                  label: 'Meters',
                  icon: Icons.straighten,
                  color: const Color(0xFF74B9FF),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.0, end: progress),
              curve: Curves.easeOut,
              duration: const Duration(milliseconds: 800),
              builder:
                  (context, value, _) => LinearProgressIndicator(
                    value: value,
                    backgroundColor: Colors.grey[200],
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Color(0xFF00B894),
                    ),
                    minHeight: 8,
                    borderRadius: BorderRadius.circular(20),
                  ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(
                  metrics.goalMet ? Icons.verified : Icons.trending_up_rounded,
                  color: metrics.goalMet ? Colors.green : Colors.grey[500],
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  metrics.goalMet ? "Goal reached 🎉" : "Keep going!",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: metrics.goalMet ? Colors.green : Colors.grey[600],
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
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
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        "Edit Today's Progress",
        style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
      ),
      content: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
              controller: _steps,
              decoration: InputDecoration(labelText: 'Steps'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _calories,
              decoration: InputDecoration(labelText: 'Calories'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: _distance,
              decoration: InputDecoration(labelText: 'Distance (km)'),
              keyboardType: TextInputType.numberWithOptions(decimal: true),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          child: Text('Cancel'),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: Color(0xFF6C5CE7)),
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

class AnimatedMetricCircle extends StatelessWidget {
  final int value;
  final int goal;
  final String label;
  final IconData icon;
  final Color color;

  const AnimatedMetricCircle({
    required this.value,
    required this.goal,
    required this.label,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = (goal > 0 ? value / goal : 0.0).clamp(0.0, 1.0);

    return Column(
      children: [
        SizedBox(
          width: 82,
          height: 82,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0.0, end: progress),
            duration: const Duration(milliseconds: 600),
            curve: Curves.easeOutCubic,
            builder:
                (context, animValue, _) => Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 77,
                      height: 77,
                      child: CircularProgressIndicator(
                        value: animValue,
                        strokeWidth: 7,
                        backgroundColor: color.withOpacity(0.13),
                        valueColor: AlwaysStoppedAnimation(color),
                      ),
                    ),
                    Icon(icon, color: color, size: 30),
                  ],
                ),
          ),
        ),
        const SizedBox(height: 7),
        Text(
          value.toString(),
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            color: Colors.grey[700],
            fontSize: 13,
            letterSpacing: 0.1,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
