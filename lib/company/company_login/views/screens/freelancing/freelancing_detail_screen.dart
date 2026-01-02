// // // lib/views/screens/freelancing/freelancing_detail_screen.dart

// // import 'package:flutter/material.dart';
// // import 'package:lucide_icons/lucide_icons.dart';
// // import 'package:provider/provider.dart';
// // import 'package:intl/intl.dart';
// // import '../../../controllers/freelancing_controller.dart';
// // import '../../../theme/app_theme.dart';
// // import '../../widgets/top_app_bar.dart';
// // import '../../widgets/status_chip.dart';
// // import '../../widgets/gradient_button.dart';
// // import 'freelancing_creation_screen.dart';

// // class FreelancingDetailScreen extends StatelessWidget {
// //   final String opportunityId;

// //   const FreelancingDetailScreen({super.key, required this.opportunityId});

// //   @override
// //   Widget build(BuildContext context) {
// //     final freelancingController = Provider.of<FreelancingController>(context);
// //     final opportunity = freelancingController.getOpportunityById(opportunityId);

// //     if (opportunity == null) {
// //       return Scaffold(
// //         appBar: const TopAppBar(
// //           centerTitle: true,
// //           title: 'Opportunity Not Found',
// //         ),
// //         body: const Center(child: Text('Opportunity not found')),
// //       );
// //     }

// //     return Scaffold(
// //       appBar: TopAppBar(
// //         centerTitle: true,
// //         title: 'Opportunity Details',
// //         onBackPressed: () => Navigator.pop(context),
// //         actions: [
// //           IconButton(
// //             icon: const Icon(LucideIcons.edit),
// //             onPressed: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (_) => FreelancingCreationScreen(
// //                     editingOpportunity: opportunity,
// //                   ),
// //                 ),
// //               );
// //             },
// //           ),
// //           IconButton(
// //             icon: const Icon(LucideIcons.trash2),
// //             onPressed: () {
// //               showDialog(
// //                 context: context,
// //                 builder: (context) => AlertDialog(
// //                   title: const Text('Delete Opportunity'),
// //                   content: const Text(
// //                     'Are you sure you want to delete this opportunity?',
// //                   ),
// //                   actions: [
// //                     TextButton(
// //                       onPressed: () => Navigator.pop(context),
// //                       child: const Text('Cancel'),
// //                     ),
// //                     TextButton(
// //                       onPressed: () {
// //                         freelancingController.deleteOpportunity(opportunityId);
// //                         Navigator.pop(context); // Close dialog
// //                         Navigator.pop(context); // Go back to list
// //                       },
// //                       style: TextButton.styleFrom(
// //                         foregroundColor: AppTheme.errorColor,
// //                       ),
// //                       child: const Text('Delete'),
// //                     ),
// //                   ],
// //                 ),
// //               );
// //             },
// //           ),
// //         ],
// //       ),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // Header Section (Gradient Background)
// //             Container(
// //               width: double.infinity,
// //               padding: const EdgeInsets.all(24),
// //               decoration: BoxDecoration(
// //                 // Assuming AppTheme.tealBlueGradient is defined
// //                 gradient: AppTheme.purpleTealGradient,
// //               ),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   Row(
// //                     children: [
// //                       Container(
// //                         width: 60,
// //                         height: 60,
// //                         decoration: BoxDecoration(
// //                           color: Colors.white,
// //                           borderRadius: BorderRadius.circular(16),
// //                         ),
// //                         child: Center(
// //                           child: Text(
// //                             opportunity.companyInfo.name
// //                                 .substring(0, 1)
// //                                 .toUpperCase(),
// //                             style: const TextStyle(
// //                               color: AppTheme.secondaryColor,
// //                               fontSize: 28,
// //                               fontWeight: FontWeight.w500,
// //                             ),
// //                           ),
// //                         ),
// //                       ),
// //                       const SizedBox(width: 16),
// //                       Expanded(
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //                             Text(
// //                               opportunity.companyInfo.name,
// //                               style: const TextStyle(
// //                                 color: Colors.white,
// //                                 fontSize: 18,
// //                                 fontWeight: FontWeight.w500,
// //                               ),
// //                             ),
// //                             const SizedBox(height: 4),
// //                             Text(
// //                               opportunity.companyInfo.email,
// //                               style: TextStyle(
// //                                 color: Colors.white.withOpacity(0.9),
// //                                 fontSize: 13,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                   const SizedBox(height: 16),
// //                   StatusChip(
// //                     text: opportunity.status
// //                         .toString()
// //                         .split('.')
// //                         .last
// //                         .toUpperCase(),
// //                     color: Colors.white,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   Text(
// //                     opportunity.title,
// //                     style: const TextStyle(
// //                       color: Colors.white,
// //                       fontSize: 28,
// //                       fontWeight: FontWeight.w500,
// //                     ),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     opportunity.category,
// //                     style: TextStyle(
// //                       color: Colors.white.withOpacity(0.9),
// //                       fontSize: 14,
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),

// //             // Content Section
// //             Padding(
// //               padding: const EdgeInsets.all(24),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   // Stats
// //                   Row(
// //                     children: [
// //                       Expanded(
// //                         child: _InfoCard(
// //                           icon: LucideIcons.users,
// //                           title: 'Applicants',
// //                           value: opportunity.applicants.toString(),
// //                         ),
// //                       ),
// //                       const SizedBox(width: 12),
// //                       Expanded(
// //                         child: _InfoCard(
// //                           icon: LucideIcons.briefcase,
// //                           title: 'Openings',
// //                           value: opportunity.applicationSettings.openings
// //                               .toString(),
// //                         ),
// //                       ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Description
// //                   const Text(
// //                     'Description',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 8),
// //                   Text(
// //                     opportunity.description,
// //                     style: TextStyle(
// //                       fontSize: 14,
// //                       color: AppTheme.mutedForeground,
// //                       height: 1.5,
// //                     ),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Payment Details
// //                   const Text(
// //                     'Payment Details',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 12),

// //                   Container(
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.all(16),
// //                     decoration: BoxDecoration(
// //                       gradient: LinearGradient(
// //                         colors: [
// //                           AppTheme.secondaryColor.withOpacity(0.1),
// //                           AppTheme.primaryColor.withOpacity(0.1),
// //                         ],
// //                       ),
// //                       borderRadius: BorderRadius.circular(12),
// //                       border: Border.all(
// //                         color: AppTheme.secondaryColor.withOpacity(0.3),
// //                       ),
// //                     ),
// //                     child: Row(
// //                       children: [
// //                         Icon(
// //                           LucideIcons.dollarSign,
// //                           color: AppTheme.secondaryColor,
// //                           size: 32,
// //                         ),
// //                         const SizedBox(width: 16),
// //                         Expanded(
// //                           child: Column(
// //                             crossAxisAlignment: CrossAxisAlignment.start,
// //                             children: [
// //                               Text(
// //                                 opportunity.payment.amount,
// //                                 style: const TextStyle(
// //                                   fontSize: 24,
// //                                   fontWeight: FontWeight.w500,
// //                                   color: AppTheme.secondaryColor,
// //                                 ),
// //                               ),
// //                               const SizedBox(height: 4),
// //                               Text(
// //                                 '${opportunity.payment.type} • ${opportunity.payment.mode}',
// //                                 style: TextStyle(
// //                                   fontSize: 13,
// //                                   color: AppTheme.mutedForeground,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Work Details
// //                   const Text(
// //                     'Work Details',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 12),

// //                   _InfoRow(
// //                     icon: LucideIcons.mapPin,
// //                     label: 'Work Type',
// //                     value: opportunity.workType,
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.briefcase,
// //                     label: 'Employment Type',
// //                     value: opportunity.employmentType,
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.clock,
// //                     label: 'Hours per Week',
// //                     value: '${opportunity.timeline.hoursPerWeek} hours',
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Timeline
// //                   const Text(
// //                     'Project Timeline',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 12),

// //                   _InfoRow(
// //                     icon: LucideIcons.calendar,
// //                     label: 'Start Date',
// //                     value: DateFormat(
// //                       'MMM dd, yyyy',
// //                     ).format(opportunity.timeline.startDate),
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.calendar,
// //                     label: 'End Date',
// //                     value: DateFormat(
// //                       'MMM dd, yyyy',
// //                     ).format(opportunity.timeline.endDate),
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.clock,
// //                     label: 'Application Deadline',
// //                     value: DateFormat(
// //                       'MMM dd, yyyy',
// //                     ).format(opportunity.applicationSettings.lastDate),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Skills Required
// //                   const Text(
// //                     'Skills Required',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 12),
// //                   Wrap(
// //                     spacing: 8,
// //                     runSpacing: 8,
// //                     children: opportunity.skills
// //                         .map<Widget>(
// //                           (skill) => Container(
// //                             padding: const EdgeInsets.symmetric(
// //                               horizontal: 16,
// //                               vertical: 8,
// //                             ),
// //                             decoration: BoxDecoration(
// //                               color: AppTheme.primaryColor.withOpacity(0.1),
// //                               border: Border.all(color: AppTheme.primaryColor),
// //                               borderRadius: BorderRadius.circular(20),
// //                             ),
// //                             child: Text(
// //                               skill,
// //                               style: const TextStyle(
// //                                 fontSize: 14,
// //                                 color: AppTheme.primaryColor,
// //                               ),
// //                             ),
// //                           ),
// //                         )
// //                         .toList(),
// //                   ),

// //                   const SizedBox(height: 24),

// //                   // Eligibility
// //                   const Text(
// //                     'Eligibility Criteria',
// //                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
// //                   ),
// //                   const SizedBox(height: 12),

// //                   _InfoRow(
// //                     icon: LucideIcons.graduationCap,
// //                     label: 'Education',
// //                     value: opportunity.eligibility.education,
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.mapPin,
// //                     label: 'Location',
// //                     value: opportunity.eligibility.location,
// //                   ),
// //                   _InfoRow(
// //                     icon: LucideIcons.briefcase,
// //                     label: 'Experience',
// //                     value: opportunity.eligibility.experience,
// //                   ),

// //                   if (opportunity.applicationSettings.documents.isNotEmpty) ...[
// //                     const SizedBox(height: 24),
// //                     const Text(
// //                       'Required Documents',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 12),
// //                     ...opportunity.applicationSettings.documents.map(
// //                       (doc) => Padding(
// //                         padding: const EdgeInsets.only(bottom: 8),
// //                         child: Row(
// //                           children: [
// //                             Icon(
// //                               LucideIcons.fileText,
// //                               size: 20,
// //                               color: AppTheme.primaryColor,
// //                             ),
// //                             const SizedBox(width: 12),
// //                             Text(
// //                               doc,
// //                               style: TextStyle(
// //                                 fontSize: 14,
// //                                 color: AppTheme.mutedForeground,
// //                               ),
// //                             ),
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   ],

// //                   if (opportunity
// //                       .applicationSettings
// //                       .screeningQuestions
// //                       .isNotEmpty) ...[
// //                     const SizedBox(height: 24),
// //                     const Text(
// //                       'Screening Questions',
// //                       style: TextStyle(
// //                         fontSize: 20,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 12),
// //                     ...opportunity.applicationSettings.screeningQuestions
// //                         .asMap()
// //                         .entries
// //                         .map(
// //                           (entry) => Padding(
// //                             padding: const EdgeInsets.only(bottom: 12),
// //                             child: Row(
// //                               crossAxisAlignment: CrossAxisAlignment.start,
// //                               children: [
// //                                 Container(
// //                                   margin: const EdgeInsets.only(top: 4),
// //                                   width: 24,
// //                                   height: 24,
// //                                   decoration: BoxDecoration(
// //                                     color: AppTheme.primaryColor,
// //                                     borderRadius: BorderRadius.circular(12),
// //                                   ),
// //                                   child: Center(
// //                                     child: Text(
// //                                       '${entry.key + 1}',
// //                                       style: const TextStyle(
// //                                         color: Colors.white,
// //                                         fontSize: 12,
// //                                         fontWeight: FontWeight.w500,
// //                                       ),
// //                                     ),
// //                                   ),
// //                                 ),
// //                                 const SizedBox(width: 12),
// //                                 Expanded(
// //                                   child: Text(
// //                                     entry.value,
// //                                     style: TextStyle(
// //                                       fontSize: 14,
// //                                       color: AppTheme.mutedForeground,
// //                                     ),
// //                                   ),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                   ],

// //                   const SizedBox(height: 32),

// //                   // Action Buttons
// //                   GradientButton(
// //                     text: 'View Applicants',
// //                     onPressed: () {},
// //                     width: double.infinity,
// //                   ),
// //                   const SizedBox(height: 12),
// //                   OutlinedButton(
// //                     onPressed: () {},
// //                     style: OutlinedButton.styleFrom(
// //                       minimumSize: const Size(double.infinity, 56),
// //                     ),
// //                     child: const Text('Share Opportunity'),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _InfoCard extends StatelessWidget {
// //   final IconData icon;
// //   final String title;
// //   final String value;

// //   const _InfoCard({
// //     required this.icon,
// //     required this.title,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Card(
// //       child: Padding(
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           children: [
// //             Icon(icon, color: AppTheme.primaryColor, size: 24),
// //             const SizedBox(height: 8),
// //             Text(
// //               value,
// //               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
// //             ),
// //             const SizedBox(height: 4),
// //             Text(
// //               title,
// //               style: TextStyle(fontSize: 12, color: AppTheme.mutedForeground),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // class _InfoRow extends StatelessWidget {
// //   final IconData icon;
// //   final String label;
// //   final String value;

// //   const _InfoRow({
// //     required this.icon,
// //     required this.label,
// //     required this.value,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     return Padding(
// //       padding: const EdgeInsets.only(bottom: 12),
// //       child: Row(
// //         children: [
// //           Icon(icon, size: 20, color: AppTheme.mutedForeground),
// //           const SizedBox(width: 8),
// //           Text(
// //             '$label: ',
// //             style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
// //           ),
// //           Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
// //         ],
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';
// import '../../../controllers/freelancing_controller.dart';
// import '../../../theme/app_theme.dart';
// import '../../widgets/top_app_bar.dart';
// import '../../widgets/status_chip.dart';
// import '../../widgets/gradient_button.dart';
// import 'freelancing_creation_screen.dart';

// class FreelancingDetailScreen extends StatelessWidget {
//   final String opportunityId;

//   const FreelancingDetailScreen({super.key, required this.opportunityId});

//   @override
//   Widget build(BuildContext context) {
//     final freelancingController = Provider.of<FreelancingController>(context);
//     final opportunity = freelancingController.getOpportunityById(opportunityId);

//     if (opportunity == null) {
//       return Scaffold(
//         appBar: const TopAppBar(
//           centerTitle: true,
//           title: 'Opportunity Not Found', backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
//         ),
//         body: const Center(child: Text('Opportunity not found')),
//       );
//     }

//     return Scaffold(
//       appBar: TopAppBar(
//         centerTitle: true,
//         title: 'Opportunity Details',
//         onBackPressed: () => Navigator.pop(context),
//         actions: [
//           IconButton(
//             icon: const Icon(LucideIcons.edit),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder:
//                       (_) => FreelancingCreationScreen(
//                         editingOpportunity: opportunity,
//                       ),
//                 ),
//               );
//             },
//           ),
//           IconButton(
//             icon: const Icon(LucideIcons.trash2),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder:
//                     (context) => AlertDialog(
//                       title: const Text('Delete Opportunity'),
//                       content: const Text(
//                         'Are you sure you want to delete this opportunity?',
//                       ),
//                       actions: [
//                         TextButton(
//                           onPressed: () => Navigator.pop(context),
//                           child: const Text('Cancel'),
//                         ),
//                         TextButton(
//                           onPressed: () {
//                             freelancingController.deleteOpportunity(
//                               opportunityId,
//                             );
//                             Navigator.pop(context);
//                             Navigator.pop(context);
//                           },
//                           style: TextButton.styleFrom(
//                             foregroundColor: AppTheme.errorColor,
//                           ),
//                           child: const Text('Delete'),
//                         ),
//                       ],
//                     ),
//               );
//             },
//           ),
//         ], backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Header Section
//             Container(
//               width: double.infinity,
//               padding: const EdgeInsets.all(24),
//               decoration: BoxDecoration(gradient: AppTheme.purpleTealGradient),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Container(
//                         width: 60,
//                         height: 60,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Center(
//                           child: Text(
//                             opportunity.companyInfo.name
//                                 .substring(0, 1)
//                                 .toUpperCase(),
//                             style: const TextStyle(
//                               color: AppTheme.secondaryColor,
//                               fontSize: 28,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(width: 16),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               opportunity.companyInfo.name,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             const SizedBox(height: 4),
//                             Text(
//                               opportunity.companyInfo.email,
//                               style: TextStyle(
//                                 color: Colors.white.withOpacity(0.9),
//                                 fontSize: 13,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 16),
//                   StatusChip(
//                     text:
//                         opportunity.status
//                             .toString()
//                             .split('.')
//                             .last
//                             .toUpperCase(),
//                     color: Colors.white, fontSize: 10, backgroundColor: Colors.transparent,
//                         borderColor: Colors.white,
//                   ),
//                   const SizedBox(height: 16),
//                   Text(
//                     opportunity.title,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 28,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     opportunity.category,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.9),
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             // Stats Section
//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _InfoCard(
//                           icon: LucideIcons.users,
//                           title: 'Applicants',
//                           value: opportunity.applicants.toString(),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: _InfoCard(
//                           icon: LucideIcons.briefcase,
//                           title: 'Openings',
//                           value:
//                               opportunity.applicationSettings.openings
//                                   .toString(),
//                         ),
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   // Description
//                   const Text(
//                     'Description',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     opportunity.description,
//                     style: TextStyle(
//                       fontSize: 14,
//                       color: AppTheme.mutedForeground,
//                       height: 1.5,
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Payment Details
//                   const Text(
//                     'Payment Details',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 12),
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppTheme.secondaryColor.withOpacity(0.1),
//                           AppTheme.primaryColor.withOpacity(0.1),
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                       border: Border.all(
//                         color: AppTheme.secondaryColor.withOpacity(0.3),
//                       ),
//                     ),
//                     child: Row(
//                       children: [
//                         Icon(
//                           LucideIcons.dollarSign,
//                           color: AppTheme.secondaryColor,
//                           size: 32,
//                         ),
//                         const SizedBox(width: 16),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 opportunity.payment.amount,
//                                 style: const TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.w500,
//                                   color: AppTheme.secondaryColor,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 '${opportunity.payment.type} • ${opportunity.payment.mode}',
//                                 style: TextStyle(
//                                   fontSize: 13,
//                                   color: AppTheme.mutedForeground,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // Work Details
//                   const Text(
//                     'Work Details',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 12),
//                   _InfoRow(
//                     icon: LucideIcons.mapPin,
//                     label: 'Work Type',
//                     value: opportunity.workType,
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.briefcase,
//                     label: 'Employment Type',
//                     value: opportunity.employmentType,
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.clock,
//                     label: 'Hours per Week',
//                     value: '${opportunity.timeline.hoursPerWeek} hours',
//                   ),

//                   const SizedBox(height: 24),

//                   // Timeline
//                   const Text(
//                     'Project Timeline',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 12),
//                   _InfoRow(
//                     icon: LucideIcons.calendar,
//                     label: 'Start Date',
//                     value: DateFormat(
//                       'MMM dd, yyyy',
//                     ).format(opportunity.timeline.startDate),
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.calendar,
//                     label: 'End Date',
//                     value: DateFormat(
//                       'MMM dd, yyyy',
//                     ).format(opportunity.timeline.endDate),
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.clock,
//                     label: 'Application Deadline',
//                     value: DateFormat(
//                       'MMM dd, yyyy',
//                     ).format(opportunity.applicationSettings.lastDate),
//                   ),

//                   const SizedBox(height: 24),

//                   // Skills Required
//                   const Text(
//                     'Skills Required',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 12),
//                   Wrap(
//                     spacing: 8,
//                     runSpacing: 8,
//                     children:
//                         opportunity.skills.map<Widget>((skill) {
//                           return Container(
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 16,
//                               vertical: 8,
//                             ),
//                             decoration: BoxDecoration(
//                               color: AppTheme.primaryColor.withOpacity(0.1),
//                               border: Border.all(color: AppTheme.primaryColor),
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Text(
//                               skill,
//                               style: const TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.primaryColor,
//                               ),
//                             ),
//                           );
//                         }).toList(),
//                   ),

//                   const SizedBox(height: 24),

//                   // Eligibility Criteria
//                   const Text(
//                     'Eligibility Criteria',
//                     style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                   ),
//                   const SizedBox(height: 12),
//                   _InfoRow(
//                     icon: LucideIcons.graduationCap,
//                     label: 'Education',
//                     value: opportunity.eligibility.education,
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.mapPin,
//                     label: 'Location',
//                     value: opportunity.eligibility.location,
//                   ),
//                   _InfoRow(
//                     icon: LucideIcons.briefcase,
//                     label: 'Experience',
//                     value: opportunity.eligibility.experience,
//                   ),

//                   if (opportunity.applicationSettings.documents.isNotEmpty) ...[
//                     const SizedBox(height: 24),
//                     const Text(
//                       'Required Documents',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     ...opportunity.applicationSettings.documents.map((doc) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 8),
//                         child: Row(
//                           children: [
//                             Icon(
//                               LucideIcons.fileText,
//                               size: 20,
//                               color: AppTheme.primaryColor,
//                             ),
//                             const SizedBox(width: 12),
//                             Text(
//                               doc,
//                               style: TextStyle(
//                                 fontSize: 14,
//                                 color: AppTheme.mutedForeground,
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }),
//                   ],

//                   if (opportunity
//                       .applicationSettings
//                       .screeningQuestions
//                       .isNotEmpty) ...[
//                     const SizedBox(height: 24),
//                     const Text(
//                       'Screening Questions',
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 12),
//                     ...opportunity.applicationSettings.screeningQuestions
//                         .asMap()
//                         .entries
//                         .map((entry) {
//                           return Padding(
//                             padding: const EdgeInsets.only(bottom: 12),
//                             child: Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   margin: const EdgeInsets.only(top: 4),
//                                   width: 24,
//                                   height: 24,
//                                   decoration: BoxDecoration(
//                                     color: AppTheme.primaryColor,
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   child: Center(
//                                     child: Text(
//                                       '${entry.key + 1}',
//                                       style: const TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 12,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(width: 12),
//                                 Expanded(
//                                   child: Text(
//                                     entry.value,
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: AppTheme.mutedForeground,
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           );
//                         }),
//                   ],

//                   const SizedBox(height: 32),

//                   GradientButton(
//                     text: 'View Applicants',
//                     onPressed: () {},
//                     width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 12),
//                   OutlinedButton(
//                     onPressed: () {},
//                     style: OutlinedButton.styleFrom(
//                       minimumSize: const Size(double.infinity, 56),
//                     ),
//                     child: const Text('Share Opportunity'),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _InfoCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _InfoCard({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Icon(icon, color: AppTheme.primaryColor, size: 24),
//             const SizedBox(height: 8),
//             Text(
//               value,
//               style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
//             ),
//             const SizedBox(height: 4),
//             Text(
//               title,
//               style: TextStyle(fontSize: 12, color: AppTheme.mutedForeground),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _InfoRow extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;

//   const _InfoRow({
//     required this.icon,
//     required this.label,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Row(
//         children: [
//           Icon(icon, size: 20, color: AppTheme.mutedForeground),
//           const SizedBox(width: 8),
//           Text(
//             '$label: ',
//             style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
//           ),
//           Expanded(child: Text(value, style: const TextStyle(fontSize: 14))),
//         ],
//       ),
//     );
//   }
// }
