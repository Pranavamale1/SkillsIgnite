// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../providers/fitness_providers.dart';

// class FeatureGrid extends ConsumerWidget {
//   const FeatureGrid({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final features = ref.watch(featuresProvider);

//     return GridView.builder(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 3,
//         crossAxisSpacing: 12,
//         mainAxisSpacing: 12,
//         childAspectRatio: 1,
//       ),
//       itemCount: features.length,
//       itemBuilder: (context, index) {
//         final feature = features[index];
//         return _FeatureCard(
//           title: feature.title,
//           icon: feature.icon,
//           color: feature.color,
//           onTap: () {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text('${feature.title} feature coming soon!'),
//                 duration: const Duration(seconds: 2),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

// class _FeatureCard extends StatelessWidget {
//   final String title;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   const _FeatureCard({
//     required this.title,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.1),
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(color: color.withOpacity(0.3)),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(icon, color: color, size: 32),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 color: color,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/fitness_providers.dart';

// 👇 Import your AI workout planner screen
import 'package:educourse/student_login/heaalth/ai_workout/screens/workout_planner_screen.dart';

class FeatureGrid extends ConsumerWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuresAsync = ref.watch(featuresProvider);

    return featuresAsync.when(
      data:
          (features) => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              childAspectRatio: 1,
            ),
            itemCount: features.length,
            itemBuilder: (context, index) {
              final feature = features[index];
              return AnimatedFeatureCard(
                title: feature.title,
                icon: feature.icon,
                color: feature.color,
                onTap: () {
                  // 👇 When user clicks the "Workouts" feature, open AI Workout Planner
                  if (feature.title.toLowerCase() == 'workouts') {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder:
                            (_, __, ___) => const WorkoutPlannerScreen(),
                        transitionsBuilder: (_, animation, __, child) {
                          const begin = Offset(1.0, 0.0);
                          const end = Offset.zero;
                          const curve = Curves.easeInOut;
                          final tween = Tween(
                            begin: begin,
                            end: end,
                          ).chain(CurveTween(curve: curve));

                          return SlideTransition(
                            position: animation.drive(tween),
                            child: FadeTransition(
                              opacity: animation,
                              child: child,
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    // 👇 Default behavior for other features
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${feature.title} feature coming soon!'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
              );
            },
          ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error:
          (_, __) => Center(
            child: Text(
              'Unable to load features.',
              style: TextStyle(color: Colors.red[400]),
            ),
          ),
    );
  }
}

class AnimatedFeatureCard extends StatefulWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const AnimatedFeatureCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
    super.key,
  });

  @override
  State<AnimatedFeatureCard> createState() => _AnimatedFeatureCardState();
}

class _AnimatedFeatureCardState extends State<AnimatedFeatureCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: widget.color.withOpacity(_hovered ? 0.19 : 0.12),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: widget.color.withOpacity(_hovered ? 0.4 : 0.27),
              width: _hovered ? 2.2 : 1.0,
            ),
            boxShadow:
                _hovered
                    ? [
                      BoxShadow(
                        color: widget.color.withOpacity(0.13),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ]
                    : [],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: _hovered ? 1.11 : 1.0,
                duration: const Duration(milliseconds: 200),
                child: Icon(widget.icon, color: widget.color, size: 38),
              ),
              const SizedBox(height: 10),
              Text(
                widget.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: widget.color,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
