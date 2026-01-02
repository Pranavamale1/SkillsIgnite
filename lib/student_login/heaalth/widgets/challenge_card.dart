// import 'package:flutter/material.dart';
// import '../models/fitness_models.dart';

// class ChallengeCard extends StatelessWidget {
//   final Challenge challenge;

//   const ChallengeCard({super.key, required this.challenge});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFFFFD93D).withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: const Icon(
//                     Icons.emoji_events,
//                     color: Color(0xFFFFD93D),
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         challenge.name,
//                         style: const TextStyle(fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         '${challenge.participants} participants',
//                         style: TextStyle(color: Colors.grey[600], fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Text(
//                   '#${challenge.rank}',
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w600,
//                     color: Color(0xFF6C5CE7),
//                     fontSize: 16,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 12),
//             ClipRRect(
//               borderRadius: BorderRadius.circular(4),
//               child: LinearProgressIndicator(
//                 value: challenge.progress,
//                 minHeight: 8,
//                 backgroundColor: Colors.grey[200],
//                 valueColor: const AlwaysStoppedAnimation(Color(0xFF00B894)),
//               ),
//             ),
//             const SizedBox(height: 8),
//             Text(
//               '${challenge.currentProgress} / ${challenge.goal} ${challenge.type}',
//               style: TextStyle(fontSize: 12, color: Colors.grey[600]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import '../models/fitness_models.dart';

// class ChallengeCard extends StatelessWidget {
//   final Challenge challenge;
//   final VoidCallback? onEdit; // Optional action for editing

//   const ChallengeCard({super.key, required this.challenge, this.onEdit});

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 350),
//       curve: Curves.easeInOut,
//       decoration: BoxDecoration(
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 14,
//             offset: const Offset(0, 6),
//           ),
//         ],
//         borderRadius: BorderRadius.circular(18),
//       ),
//       child: Card(
//         color: Colors.white,
//         elevation: 0,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//         child: Padding(
//           padding: const EdgeInsets.all(18),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 children: [
//                   Container(
//                     padding: const EdgeInsets.all(9),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFFFD93D).withOpacity(0.19),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: const Icon(
//                       Icons.emoji_events,
//                       color: Color(0xFFFFD93D),
//                       size: 26,
//                     ),
//                   ),
//                   const SizedBox(width: 13),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           challenge.name,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 16,
//                           ),
//                         ),
//                         const SizedBox(height: 3),
//                         Text(
//                           '${challenge.participants} participants',
//                           style: TextStyle(
//                             color: Colors.grey[600],
//                             fontSize: 13,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Text(
//                     '#${challenge.rank}',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.bold,
//                       color: Color(0xFF6C5CE7),
//                       fontSize: 17,
//                     ),
//                   ),
//                   if (onEdit != null)
//                     IconButton(
//                       icon: const Icon(Icons.edit, color: Color(0xFF6C5CE7)),
//                       tooltip: "Edit challenge",
//                       onPressed: onEdit,
//                     ),
//                 ],
//               ),
//               const SizedBox(height: 15),
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(5),
//                 child: TweenAnimationBuilder<double>(
//                   tween: Tween(begin: 0, end: challenge.progress),
//                   duration: const Duration(milliseconds: 750),
//                   curve: Curves.decelerate,
//                   builder:
//                       (context, animValue, _) => LinearProgressIndicator(
//                         value: animValue,
//                         minHeight: 9,
//                         backgroundColor: Colors.grey[200],
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           challenge.progress >= 1.0
//                               ? const Color(0xFF00B894)
//                               : const Color(0xFFFFD93D),
//                         ),
//                       ),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Row(
//                 children: [
//                   Text(
//                     '${challenge.currentProgress} / ${challenge.goal} ${challenge.type}',
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: Colors.grey[600],
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const Spacer(),
//                   if (challenge.progress >= 1.0)
//                     Row(
//                       children: const [
//                         Icon(
//                           Icons.verified,
//                           color: Color(0xFF00B894),
//                           size: 16,
//                         ),
//                         SizedBox(width: 3),
//                         Text(
//                           "Completed",
//                           style: TextStyle(
//                             color: Color(0xFF00B894),
//                             fontWeight: FontWeight.bold,
//                             fontSize: 12,
//                           ),
//                         ),
//                       ],
//                     ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/fitness_models.dart';

class ChallengeCard extends StatelessWidget {
  final Challenge challenge;
  final VoidCallback? onEdit;

  const ChallengeCard({super.key, required this.challenge, this.onEdit});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      decoration: BoxDecoration(
        gradient:
            challenge.progress >= 1.0
                ? LinearGradient(
                  colors: [Color(0xFF00B894).withOpacity(0.12), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
                : LinearGradient(
                  colors: [Color(0xFFF8D568).withOpacity(0.14), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
        borderRadius: BorderRadius.circular(19),
      ),
      child: Card(
        color: Colors.transparent,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(19)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFFD93D).withOpacity(0.35),
                          Colors.white.withOpacity(0.08),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      color: Color(0xFFFFD93D),
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          challenge.name,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w700,
                            fontSize: 16.5,
                            color: Color(0xFF172748),
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          '${challenge.participants} participants',
                          style: GoogleFonts.poppins(
                            color: Colors.grey[700],
                            fontSize: 13.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '#${challenge.rank}',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF6C5CE7),
                      fontSize: 18,
                    ),
                  ),
                  if (onEdit != null)
                    IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFF6C5CE7)),
                      tooltip: "Edit challenge",
                      onPressed: onEdit,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: challenge.progress),
                  duration: const Duration(milliseconds: 820),
                  curve: Curves.easeInOut,
                  builder:
                      (context, animValue, _) => LinearProgressIndicator(
                        value: animValue,
                        minHeight: 10,
                        backgroundColor: Colors.grey[200],
                        valueColor: AlwaysStoppedAnimation<Color>(
                          challenge.progress >= 1.0
                              ? Color(0xFF00B894)
                              : Color(0xFFFFD93D),
                        ),
                      ),
                ),
              ),
              const SizedBox(height: 9),
              Row(
                children: [
                  Text(
                    '${challenge.currentProgress} / ${challenge.goal} ${challenge.type}',
                    style: GoogleFonts.poppins(
                      fontSize: 13.5,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  if (challenge.progress >= 1.0)
                    Row(
                      children: [
                        const Icon(
                          Icons.verified,
                          color: Color(0xFF00B894),
                          size: 16,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "Completed",
                          style: GoogleFonts.poppins(
                            color: Color(0xFF00B894),
                            fontWeight: FontWeight.bold,
                            fontSize: 13.4,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
