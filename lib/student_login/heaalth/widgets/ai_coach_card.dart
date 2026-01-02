// import 'package:flutter/material.dart';

// class AICoachCard extends StatelessWidget {
//   final String advice;

//   const AICoachCard({super.key, required this.advice});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFFFD79A8), Color(0xFFFCAB6C)],
//         ),
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: const Color(0xFFFD79A8).withOpacity(0.3),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: Colors.white.withOpacity(0.3),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Icon(Icons.psychology, color: Colors.white),
//               ),
//               const SizedBox(width: 12),
//               const Text(
//                 'AI Coach',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 18,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           Text(
//             advice,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 15,
//               height: 1.5,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class AICoachCard extends StatelessWidget {
  final String advice;
  final VoidCallback? onTap; // Optional future action for custom interactivity

  const AICoachCard({super.key, required this.advice, this.onTap});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeOut,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFD79A8), Color(0xFFFCAB6C)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFD79A8).withOpacity(0.14),
            blurRadius: 26,
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.38),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 1.0, end: 1.2),
                    duration: const Duration(milliseconds: 650),
                    curve: Curves.easeInOut,
                    builder:
                        (context, scale, _) => Transform.scale(
                          scale: scale,
                          child: const Icon(
                            Icons.psychology,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                  ),
                ),
                const SizedBox(width: 13),
                const Text(
                  'AI Coach',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.2,
                  ),
                ),
                const Spacer(),
                Icon(Icons.ssid_chart, color: Colors.white70, size: 20),
              ],
            ),
            const SizedBox(height: 15),
            Text(
              advice,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w500,
                height: 1.5,
                shadows: [
                  Shadow(
                    blurRadius: 10,
                    color: Color(0xFFFD79A8),
                    offset: Offset(0, 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
