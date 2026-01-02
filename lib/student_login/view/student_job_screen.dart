// // // ignore_for_file: sort_child_properties_last

// // import 'package:flutter/material.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:firebase_core/firebase_core.dart';
// // import 'dart:developer' as developer;
// // import 'package:flutter/foundation.dart';
// // import 'dart:io';
// // // NOTE: You must add file_picker: ^latest_version to your pubspec.yaml
// // import 'package:file_picker/file_picker.dart';

// // // =========================================================================
// // // GLOBAL HELPER FUNCTIONS (Safe parsing methods and formatting)
// // // =========================================================================

// // DateTime parseDate(dynamic data) {
// //   if (data is Timestamp) return data.toDate();
// //   if (data is String) return DateTime.tryParse(data) ?? DateTime(1970);
// //   return DateTime(1970);
// // }

// // String? _safeStringCast(dynamic data, {String? defaultValue}) {
// //   if (data == null) return defaultValue;
// //   if (data is List && data.isNotEmpty) {
// //     // If it's a list, join the elements into a single string for display
// //     return data.map((e) => e.toString()).join(', ');
// //   }
// //   // Safely cast any other type to string
// //   return data.toString();
// // }

// // List<String> parseStringList(dynamic data) {
// //   if (data == null) return [];
// //   if (data is List) {
// //     // Safely cast all list elements to String
// //     return data.map((e) => e.toString()).toList();
// //   }
// //   // If it's a single item (String or dynamic), treat it as a list with one item
// //   return [data.toString()];
// // }

// // String _formatDate(DateTime date) {
// //   return '${date.day}/${date.month}/${date.year}';
// // }

// // // Global variable to simulate applied status for the 'Applied' tab logic
// // final Set<String> _mockAppliedJobs = {};

// // // =========================================================================
// // // 2. DATA MODELS (Job Model)
// // // =========================================================================

// // class Job {
// //   final String id;
// //   final String title;
// //   final String company;
// //   final String companyId;
// //   final String description;
// //   final String location;
// //   final String
// //   jobType; // Full-time, Internship, Part-time (Mapped from workType)
// //   final String experienceLevel; // Entry, Mid, Senior
// //   final String salaryRange; // Formatted salary text (from min/max)
// //   final List<String> requiredSkills; // Mapped from 'skills'
// //   final DateTime postedDate;
// //   final bool isFeatured;
// //   final bool isApplied; // Student-specific status
// //   final String jobStatus; // Open, Closed, Filled (Mapped from 'status')

// //   // Fields based on final provided structure:
// //   final int applicantsCount; // Mapped from 'applicants'
// //   final String branch;
// //   final double requiredCgpa;
// //   final String requiredCollege; // Mapped from 'college'
// //   final int durationDays; // From 'duration'
// //   final String workType; // From 'workType'
// //   final String requiredYear; // From 'year'

// //   Job({
// //     required this.id,
// //     required this.title,
// //     required this.company,
// //     required this.companyId,
// //     required this.description,
// //     required this.location,
// //     required this.jobType,
// //     required this.experienceLevel,
// //     required this.salaryRange,
// //     required this.requiredSkills,
// //     required this.postedDate,
// //     this.isFeatured = false,
// //     required this.isApplied,
// //     required this.jobStatus,
// //     // New fields
// //     this.applicantsCount = 0,
// //     required this.branch,
// //     required this.requiredCgpa,
// //     required this.requiredCollege,
// //     required this.durationDays,
// //     required this.workType,
// //     required this.requiredYear,
// //   });

// //   // Factory to map Firestore DocumentSnapshot data from 'jobs' collection
// //   factory Job.fromFirestore(DocumentSnapshot doc) {
// //     final json = doc.data() as Map<String, dynamic>;

// //     // Safety mapping for common fields
// //     String parseSalaryRange(Map<String, dynamic> data) {
// //       // NOTE: Using provided string fields 'minSalary' and 'maxSalary'
// //       final min =
// //           (data['minSalary'] as String?)?.isNotEmpty == true
// //               ? double.tryParse(data['minSalary'] as String)
// //               : null;
// //       final max =
// //           (data['maxSalary'] as String?)?.isNotEmpty == true
// //               ? double.tryParse(data['maxSalary'] as String)
// //               : null;

// //       if (min != null && max != null) {
// //         return '\$${min.toInt()} - \$${max.toInt()}';
// //       } else if (min != null) {
// //         return 'From \$${min.toInt()}';
// //       }
// //       return 'Salary Disclosed';
// //     }

// //     const bool isCurrentlyApplied = false; // Must be dynamically checked

// //     return Job(
// //       id: doc.id,
// //       title: _safeStringCast(json['title'], defaultValue: 'Untitled Job')!,
// //       company:
// //           _safeStringCast(
// //             json['company'] ?? 'Confidential',
// //             defaultValue: 'Confidential',
// //           )!,
// //       companyId: _safeStringCast(json['companyId'], defaultValue: 'N/A')!,
// //       description:
// //           _safeStringCast(
// //             json['description'],
// //             defaultValue: 'No description provided.',
// //           )!,
// //       location:
// //           _safeStringCast(
// //             json['location'] ?? 'Remote',
// //             defaultValue: 'Remote',
// //           )!, // Location fallback
// //       jobType:
// //           _safeStringCast(
// //             json['workType'],
// //             defaultValue: 'Full-time',
// //           )!, // Mapped workType to jobType
// //       experienceLevel:
// //           _safeStringCast(json['experienceLevel'], defaultValue: 'Entry')!,
// //       salaryRange: parseSalaryRange(json),
// //       requiredSkills: parseStringList(
// //         json['skills'] ?? json['requiredSkills'],
// //       ), // Check 'skills' first
// //       postedDate: parseDate(json['postedDate']),
// //       isFeatured:
// //           json['isFeatured'] as bool? ??
// //           false, // Assuming 'isFeatured' might still be used.
// //       isApplied: isCurrentlyApplied,
// //       jobStatus: _safeStringCast(json['status'], defaultValue: 'active')!,

// //       // New fields mapped directly from provided list:
// //       applicantsCount: json['applicants'] as int? ?? 0,
// //       branch: _safeStringCast(json['branch'], defaultValue: 'General')!,
// //       requiredCgpa: (json['cgpa'] as num?)?.toDouble() ?? 0.0,
// //       // The Company screen saves these as simple strings, so we retrieve them as simple strings
// //       requiredCollege: _safeStringCast(json['college'], defaultValue: 'N/A')!,
// //       durationDays:
// //           (json['duration'] as num?)?.toInt() ??
// //           0, // Ensure duration is integer
// //       workType: _safeStringCast(json['workType'], defaultValue: 'Hybrid')!,
// //       requiredYear: _safeStringCast(json['year'], defaultValue: 'N/A')!,
// //     );
// //   }
// // }

// // // =========================================================================
// // // 3. FIREBASE SERVICE IMPLEMENTATION (Live data fetch)
// // // =========================================================================

// // final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// // // Fetches data directly from Firebase 'jobs' collection
// // Future<List<Job>> fetchJobs(
// //   String status, {
// //   Source source = Source.serverAndCache,
// // }) async {
// //   try {
// //     if (Firebase.apps.isEmpty) {
// //       throw Exception('Firebase not initialized—restart app.');
// //     }

// //     // TARGET THE 'jobs' COLLECTION
// //     Query query = _firestore.collection('jobs');

// //     // Sort by postedDate to ensure fresh jobs appear first
// //     query = query.orderBy('postedDate', descending: true);

// //     query = query.limit(100);

// //     final snapshot = await query.get(GetOptions(source: source));

// //     developer.log(
// //       'Fetched ${snapshot.docs.length} jobs from Firestore (Source: $source)',
// //       name: 'Firestore',
// //     );

// //     final List<Job> allJobs =
// //         snapshot.docs.map((doc) => Job.fromFirestore(doc)).toList();

// //     // === Client-Side Filtering for 'Applied' Tab ===
// //     final List<Job> processedList =
// //         allJobs.map((j) {
// //           final isApplied = _mockAppliedJobs.contains(j.id);
// //           return Job(
// //             id: j.id,
// //             title: j.title,
// //             company: j.company,
// //             companyId: j.companyId,
// //             description: j.description,
// //             location: j.location,
// //             jobType: j.jobType,
// //             experienceLevel: j.experienceLevel,
// //             salaryRange: j.salaryRange,
// //             requiredSkills: j.requiredSkills,
// //             postedDate: j.postedDate,
// //             isFeatured: j.isFeatured,
// //             jobStatus: j.jobStatus,
// //             isApplied: isApplied,
// //             applicantsCount: j.applicantsCount,
// //             branch: j.branch,
// //             requiredCgpa: j.requiredCgpa,
// //             requiredCollege: j.requiredCollege,
// //             durationDays: j.durationDays,
// //             workType: j.workType,
// //             requiredYear: j.requiredYear,
// //           );
// //         }).toList();

// //     if (status == 'Applied') {
// //       return processedList.where((j) => j.isApplied).toList();
// //     }

// //     return processedList; // 'All Jobs' returns all.
// //   } on FirebaseException catch (e) {
// //     developer.log(
// //       'Firebase-specific error: ${e.code} - ${e.message}',
// //       name: 'Firestore',
// //       error: e,
// //     );
// //     rethrow;
// //   } catch (e, stackTrace) {
// //     developer.log(
// //       'General Firestore error: ${e.runtimeType} - $e',
// //       name: 'Firestore',
// //       stackTrace: stackTrace,
// //       error: e,
// //     );
// //     rethrow;
// //   }
// // }

// // // =========================================================================
// // // 4. STUDENT JOB LIST SCREEN (Main Widget)
// // // =========================================================================

// // class StudentJobListScreen extends StatefulWidget {
// //   const StudentJobListScreen({super.key});

// //   @override
// //   State<StudentJobListScreen> createState() => _StudentJobListScreenState();
// // }

// // class _StudentJobListScreenState extends State<StudentJobListScreen>
// //     with TickerProviderStateMixin {
// //   final List<String> _tabs = ['All Jobs', 'Applied']; // Updated tabs
// //   final List<String> _chips = [
// //     'All',
// //     'Full-time',
// //     'Internship',
// //     'Remote',
// //     'Entry',
// //     'Senior',
// //   ]; // Job specific chips

// //   late TabController _tabController;
// //   AnimationController? _listAnimationController;

// //   final TextEditingController _searchController = TextEditingController();
// //   String _currentFilter = 'All Jobs'; // Updated default filter
// //   String _currentChipFilter = 'All';
// //   Key _futureBuilderKey = UniqueKey();

// //   bool _forceServerFetch = true;

// //   @override
// //   void initState() {
// //     super.initState();
// //     _tabController = TabController(length: _tabs.length, vsync: this);
// //     _tabController.addListener(_handleTabSelection);
// //   }

// //   void _handleTabSelection() {
// //     if (!_tabController.indexIsChanging) {
// //       setState(() {
// //         _currentFilter = _tabs[_tabController.index];
// //         _futureBuilderKey = UniqueKey();
// //         _forceServerFetch = false;
// //       });
// //       _listAnimationController?.reset();
// //       _listAnimationController?.forward();
// //     }
// //   }

// //   void _handleChipFilter(String chip) {
// //     setState(() {
// //       _currentChipFilter = chip;
// //     });
// //   }

// //   // --- Helper Widgets and Functions (Defined within State to access state variables) ---

// //   Widget _buildDetailRow(
// //     String label,
// //     String value,
// //     IconData icon, {
// //     Color? color,
// //   }) {
// //     return Padding(
// //       padding: const EdgeInsets.only(bottom: 12.0),
// //       child: Row(
// //         crossAxisAlignment: CrossAxisAlignment.start,
// //         children: [
// //           Icon(icon, size: 20, color: color ?? Colors.indigo.shade700),
// //           const SizedBox(width: 12),
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   label.toUpperCase(),
// //                   style: TextStyle(
// //                     fontSize: 10,
// //                     color: Colors.grey.shade600,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 2),
// //                 Text(
// //                   value,
// //                   style: const TextStyle(
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.w500,
// //                     color: Colors.black87,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   Widget _buildSectionTitle(String title) {
// //     return Padding(
// //       padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
// //       child: Text(
// //         title,
// //         style: const TextStyle(
// //           fontSize: 18,
// //           fontWeight: FontWeight.bold,
// //           color: Colors.black87,
// //         ),
// //       ),
// //     );
// //   }

// //   // Note: _formatDate moved to global scope (line 33)

// //   Widget _buildMetricCard(
// //     IconData icon,
// //     String label,
// //     String value,
// //     Color color,
// //     Color bgColor,
// //   ) {
// //     return Card(
// //       color: bgColor,
// //       elevation: 0,
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //       child: Padding(
// //         padding: const EdgeInsets.all(12.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             Icon(icon, size: 24, color: color),
// //             const SizedBox(height: 5),
// //             Text(
// //               value,
// //               style: TextStyle(
// //                 fontSize: 16,
// //                 fontWeight: FontWeight.w900,
// //                 color: color,
// //               ),
// //             ),
// //             const SizedBox(height: 2),
// //             Text(
// //               label,
// //               style: TextStyle(
// //                 fontSize: 11,
// //                 color: color,
// //                 fontWeight: FontWeight.w600,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // NEW WIDGET: Application Form Modal
// //   Future<void> _showApplicationForm(Job job) async {
// //     String fullName = '';
// //     String phoneNumber = '';
// //     File? resumeFile;
// //     String fileName = 'No file selected';
// //     bool isSubmitting = false; // Local state for the button/form

// //     // NOTE: This uses a State that rebuilds the content, so we use a StatefulBuilder
// //     // to manage the file picker state locally inside the dialog.
// //     await showDialog(
// //       context: context,
// //       builder: (context) {
// //         return StatefulBuilder(
// //           builder: (context, setStateSB) {
// //             return AlertDialog(
// //               title: Text('Apply for ${job.title}'),
// //               contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
// //               content: SingleChildScrollView(
// //                 child: ListBody(
// //                   children: <Widget>[
// //                     Text(
// //                       'Enter your details and upload your resume for this role at ${job.company}.',
// //                       style: TextStyle(
// //                         fontSize: 15,
// //                         color: Colors.grey.shade600,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 20),

// //                     // Full Name Field
// //                     TextFormField(
// //                       decoration: const InputDecoration(
// //                         labelText: 'Full Name',
// //                         border: OutlineInputBorder(),
// //                         prefixIcon: Icon(Icons.person),
// //                       ),
// //                       enabled: !isSubmitting,
// //                       onChanged: (value) => fullName = value,
// //                     ),
// //                     const SizedBox(height: 15),

// //                     // Phone Number Field
// //                     TextFormField(
// //                       decoration: const InputDecoration(
// //                         labelText: 'Phone Number',
// //                         border: OutlineInputBorder(),
// //                         prefixIcon: Icon(Icons.phone),
// //                       ),
// //                       keyboardType: TextInputType.phone,
// //                       enabled: !isSubmitting,
// //                       onChanged: (value) => phoneNumber = value,
// //                     ),
// //                     const SizedBox(height: 20),

// //                     // Resume Upload Button
// //                     ElevatedButton.icon(
// //                       onPressed:
// //                           isSubmitting
// //                               ? null
// //                               : () async {
// //                                 final result = await FilePicker.platform
// //                                     .pickFiles(
// //                                       type: FileType.custom,
// //                                       allowedExtensions: ['pdf', 'doc', 'docx'],
// //                                     );

// //                                 if (result != null &&
// //                                     result.files.single.path != null) {
// //                                   setStateSB(() {
// //                                     resumeFile = File(
// //                                       result.files.single.path!,
// //                                     );
// //                                     fileName = result.files.single.name;
// //                                   });
// //                                 }
// //                               },
// //                       icon: const Icon(Icons.upload_file),
// //                       label: const Text('Upload Resume (PDF, DOCX)'),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.indigo,
// //                         foregroundColor: Colors.white,
// //                         padding: const EdgeInsets.symmetric(vertical: 15),
// //                       ),
// //                     ),
// //                     const SizedBox(height: 10),
// //                     Text(
// //                       'Selected: $fileName',
// //                       style: TextStyle(
// //                         fontSize: 12,
// //                         color: Colors.grey.shade700,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //               actions: [
// //                 TextButton(
// //                   onPressed:
// //                       isSubmitting ? null : () => Navigator.of(context).pop(),
// //                   child: const Text('Cancel'),
// //                 ),
// //                 ElevatedButton(
// //                   onPressed:
// //                       isSubmitting
// //                           ? null
// //                           : () async {
// //                             // Changed to async
// //                             if (fullName.isEmpty ||
// //                                 phoneNumber.isEmpty ||
// //                                 resumeFile == null) {
// //                               ScaffoldMessenger.of(context).showSnackBar(
// //                                 const SnackBar(
// //                                   content: Text(
// //                                     'Please fill in all fields and upload your resume.',
// //                                   ),
// //                                 ),
// //                               );
// //                               return;
// //                             }

// //                             setStateSB(() {
// //                               isSubmitting = true;
// //                             });

// //                             // Perform application logic and dismiss dialog afterwards
// //                             await _performApplication(
// //                               job,
// //                               fullName,
// //                               phoneNumber,
// //                               resumeFile!,
// //                             ); // Used await

// //                             // Dismiss the dialog ONLY after application is performed
// //                             Navigator.of(context).pop();
// //                           },
// //                   child:
// //                       isSubmitting
// //                           ? const SizedBox(
// //                             height: 20,
// //                             width: 20,
// //                             child: CircularProgressIndicator(
// //                               strokeWidth: 2,
// //                               color: Colors.white,
// //                             ),
// //                           )
// //                           : const Text('Submit Application'),
// //                   style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.green,
// //                   ),
// //                 ),
// //               ],
// //             );
// //           },
// //         );
// //       },
// //     );
// //   }

// //   // NEW: Navigation to Job Details Page
// //   void _navigateToJobDetails(Job job) {
// //     // --- Detail Card Theming Logic ---
// //     final statusColorMap = {
// //       'active': Colors.green.shade700,
// //       'closed': Colors.red.shade700,
// //       'filled': Colors.grey.shade700,
// //     };
// //     final statusBgColorMap = {
// //       'active': Colors.green.shade50,
// //       'closed': Colors.red.shade50,
// //       'filled': Colors.grey.shade50,
// //     };
// //     final statusIconMap = {
// //       'active': Icons.work,
// //       'closed': Icons.block,
// //       'filled': Icons.check_circle,
// //     };

// //     final statusKey = job.jobStatus.toLowerCase();
// //     final primaryColor = statusColorMap[statusKey] ?? Colors.indigo.shade700;
// //     final backgroundColor =
// //         statusBgColorMap[statusKey] ?? Colors.indigo.shade50;
// //     final statusIcon = statusIconMap[statusKey] ?? Icons.info;

// //     showDialog(
// //       context: context,
// //       builder:
// //           (context) => Dialog(
// //             insetPadding: const EdgeInsets.symmetric(
// //               horizontal: 16,
// //               vertical: 40,
// //             ),
// //             shape: RoundedRectangleBorder(
// //               borderRadius: BorderRadius.circular(25),
// //             ),
// //             child: Container(
// //               height: MediaQuery.of(context).size.height * 0.85,
// //               decoration: BoxDecoration(
// //                 borderRadius: BorderRadius.circular(25),
// //                 color: Colors.white,
// //               ),
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   // ----------------------------------------------------
// //                   // 1. HEADER
// //                   // ----------------------------------------------------
// //                   Container(
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
// //                     decoration: BoxDecoration(
// //                       color: primaryColor,
// //                       borderRadius: const BorderRadius.only(
// //                         topLeft: Radius.circular(25),
// //                         topRight: Radius.circular(25),
// //                       ),
// //                     ),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           job.title,
// //                           style: const TextStyle(
// //                             fontSize: 22,
// //                             fontWeight: FontWeight.w800,
// //                             color: Colors.white,
// //                           ),
// //                         ),
// //                         const SizedBox(height: 4),
// //                         Text(
// //                           job.company,
// //                           style: TextStyle(
// //                             fontSize: 16,
// //                             color: Colors.white.withOpacity(0.8),
// //                           ),
// //                         ),
// //                         const SizedBox(height: 10),
// //                         Container(
// //                           padding: const EdgeInsets.symmetric(
// //                             horizontal: 10,
// //                             vertical: 4,
// //                           ),
// //                           decoration: BoxDecoration(
// //                             color: backgroundColor,
// //                             borderRadius: BorderRadius.circular(5),
// //                           ),
// //                           child: Row(
// //                             mainAxisSize: MainAxisSize.min,
// //                             children: [
// //                               Icon(statusIcon, size: 16, color: primaryColor),
// //                               const SizedBox(width: 5),
// //                               Text(
// //                                 job.jobStatus.toUpperCase(),
// //                                 style: TextStyle(
// //                                   fontSize: 12,
// //                                   fontWeight: FontWeight.bold,
// //                                   color: primaryColor,
// //                                 ),
// //                               ),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   // ----------------------------------------------------
// //                   // 2. KEY METRICS (Colorful Cards - Equal Size)
// //                   // ----------------------------------------------------
// //                   Padding(
// //                     padding: const EdgeInsets.all(16.0),
// //                     child: Row(
// //                       children: [
// //                         Expanded(
// //                           child: _buildMetricCard(
// //                             Icons.location_on,
// //                             'Location',
// //                             job.location,
// //                             Colors.orange.shade700,
// //                             Colors.orange.shade50,
// //                           ),
// //                         ),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: _buildMetricCard(
// //                             Icons.calendar_month,
// //                             'Experience',
// //                             job.experienceLevel,
// //                             Colors.purple.shade700,
// //                             Colors.purple.shade50,
// //                           ),
// //                         ),
// //                         const SizedBox(width: 10),
// //                         Expanded(
// //                           child: _buildMetricCard(
// //                             Icons.paid,
// //                             'Salary',
// //                             job.salaryRange,
// //                             Colors.green.shade700,
// //                             Colors.green.shade50,
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   ),

// //                   // ----------------------------------------------------
// //                   // 3. SCROLLABLE OVERVIEW
// //                   // ----------------------------------------------------
// //                   Expanded(
// //                     child: SingleChildScrollView(
// //                       padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
// //                       child: ListBody(
// //                         children: <Widget>[
// //                           // General Info
// //                           _buildSectionTitle('Job Overview'),
// //                           _buildDetailRow(
// //                             'Description',
// //                             job.description,
// //                             Icons.article_outlined,
// //                           ),

// //                           const Divider(),

// //                           // Student Requirements (New Section)
// //                           _buildSectionTitle('Student Requirements'),
// //                           _buildDetailRow(
// //                             'College/University',
// //                             job.requiredCollege,
// //                             Icons.school,
// //                           ),
// //                           _buildDetailRow(
// //                             'Min CGPA',
// //                             job.requiredCgpa.toString(),
// //                             Icons.star,
// //                           ),
// //                           _buildDetailRow(
// //                             'Branch',
// //                             job.branch,
// //                             Icons.business_sharp,
// //                           ),
// //                           _buildDetailRow(
// //                             'Required Year',
// //                             job.requiredYear,
// //                             Icons.calendar_today,
// //                           ),

// //                           const Divider(),

// //                           // Logistics
// //                           _buildSectionTitle('Job Logistics'),
// //                           _buildDetailRow(
// //                             'Job Type',
// //                             job.jobType.toUpperCase(),
// //                             Icons.work,
// //                           ),
// //                           _buildDetailRow(
// //                             'Work Type',
// //                             job.workType.toUpperCase(),
// //                             Icons.laptop_mac,
// //                           ),
// //                           _buildDetailRow(
// //                             'Duration (Days)',
// //                             job.durationDays.toString(),
// //                             Icons.timelapse,
// //                           ),
// //                           _buildDetailRow(
// //                             'Posted Date',
// //                             _formatDate(job.postedDate),
// //                             Icons.date_range,
// //                           ),
// //                           _buildDetailRow(
// //                             'Total Applicants',
// //                             job.applicantsCount.toString(),
// //                             Icons.people,
// //                           ),

// //                           const Divider(),

// //                           // Skills/Categories (Data fetched and displayed)
// //                           _buildSectionTitle('Required Skills'),
// //                           Wrap(
// //                             spacing: 8,
// //                             runSpacing: 8,
// //                             children:
// //                                 job.requiredSkills
// //                                     .map(
// //                                       (c) => Chip(
// //                                         label: Text(
// //                                           c,
// //                                           style: const TextStyle(
// //                                             fontSize: 12,
// //                                             fontWeight: FontWeight.w500,
// //                                           ),
// //                                         ),
// //                                         backgroundColor: Colors.blue.shade100,
// //                                       ),
// //                                     )
// //                                     .toList(),
// //                           ),

// //                           const SizedBox(height: 30),
// //                         ],
// //                       ),
// //                     ),
// //                   ),

// //                   // ----------------------------------------------------
// //                   // 4. FOOTER Action Button
// //                   // ----------------------------------------------------
// //                   Padding(
// //                     padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
// //                     child: ElevatedButton(
// //                       onPressed: () => Navigator.of(context).pop(),
// //                       style: ElevatedButton.styleFrom(
// //                         backgroundColor: Colors.blueGrey.shade800,
// //                         foregroundColor: Colors.white,
// //                         minimumSize: const Size(double.infinity, 50),
// //                         shape: RoundedRectangleBorder(
// //                           borderRadius: BorderRadius.circular(10),
// //                         ),
// //                         elevation: 3,
// //                       ),
// //                       child: const Text(
// //                         'Close Details',
// //                         style: TextStyle(
// //                           fontSize: 16,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ),
// //     );
// //   }

// //   // Job-specific enrollment handler (Apply)
// //   void _handleApply(Job job) {
// //     if (job.jobStatus.toLowerCase() != 'active') {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'This job is currently ${job.jobStatus.toLowerCase()}.',
// //           ),
// //         ),
// //       );
// //       return;
// //     }

// //     if (job.isApplied) {
// //       _navigateToJobDetails(job);
// //       return;
// //     }

// //     // Call the application form instead of the simple confirmation dialog
// //     _showApplicationForm(job);
// //   }

// //   // NOTE: Return type changed to Future<void> to explicitly satisfy Dart's type checking when using await.
// //   Future<void> _performApplication(
// //     Job job,
// //     String fullName,
// //     String phoneNumber,
// //     File resumeFile,
// //   ) async {
// //     const String studentId = "current_student_uid_12345";

// //     // Show loading indicator
// //     ScaffoldMessenger.of(context).showSnackBar(
// //       SnackBar(
// //         content: Row(
// //           children: [
// //             const CircularProgressIndicator(color: Colors.white),
// //             const SizedBox(width: 15),
// //             Text('Submitting application for ${job.title}...'),
// //           ],
// //         ),
// //         duration: const Duration(
// //           seconds: 10,
// //         ), // Keep visible during mock upload
// //         backgroundColor: Colors.blueGrey,
// //       ),
// //     );

// //     try {
// //       // --- MOCK FIREBASE STORAGE UPLOAD ---
// //       // In a real application, you would use the 'firebase_storage' package to upload the resumeFile
// //       // and get a resumeUrl. Here we mock a successful upload.
// //       await Future.delayed(const Duration(seconds: 2)); // Simulate upload time
// //       final String mockResumeUrl =
// //           "gs://educourse-becce.appspot.com/resumes/12345/${job.id}.pdf"; // Changed const to final
// //       // ------------------------------------

// //       // 1. Write application record to Firestore
// //       await _firestore.collection('job_applications').add({
// //         'jobId': job.id,

// //         // 'companyId': company.id,
// //         'studentId': studentId,
// //         'studentName': fullName,
// //         'studentPhone': phoneNumber,
// //         'resumeUrl': mockResumeUrl, // Store the uploaded file URL
// //         'appliedAt': Timestamp.now(),
// //         'status': 'submitted',
// //       });

// //       // MOCK: Add to local set to trigger 'Applied' view
// //       _mockAppliedJobs.add(job.id);

// //       developer.log(
// //         'Application complete for ${job.title}',
// //         name: 'Application',
// //       );

// //       ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'Successfully applied for ${job.title}! Check the "Applied" tab.',
// //           ),
// //           backgroundColor: Colors.green.shade700,
// //         ),
// //       );
// //     } on FirebaseException catch (e) {
// //       developer.log(
// //         'Application failed: ${e.code}',
// //         name: 'Application Error',
// //         error: e,
// //       );
// //       ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text('Application failed: ${e.message}'),
// //           backgroundColor: Colors.red.shade700,
// //         ),
// //       );
// //     } catch (e) {
// //       developer.log(
// //         'File/Unknown error: $e',
// //         name: 'Application Error',
// //         error: e,
// //       );
// //       ScaffoldMessenger.of(context).hideCurrentSnackBar();
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         const SnackBar(
// //           content: Text('Application failed due to an unknown error.'),
// //           backgroundColor: Colors.red,
// //         ),
// //       );
// //     }

// //     // Refresh the list to update both tabs immediately
// //     setState(() {
// //       _forceServerFetch = true;
// //       _futureBuilderKey = UniqueKey();
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final source = _forceServerFetch ? Source.server : Source.serverAndCache;

// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       appBar: AppBar(
// //         actions: [
// //           IconButton(
// //             icon: const Icon(Icons.refresh),
// //             onPressed: () {
// //               setState(() {
// //                 _forceServerFetch = true;
// //                 _futureBuilderKey = UniqueKey();
// //               });
// //             },
// //             tooltip: 'Force Refresh (Bypass Cache)',
// //           ),
// //         ],
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back),
// //           onPressed: () => Navigator.of(context).pop(),
// //         ),
// //         title: const Text(
// //           'Job Board',
// //           style: TextStyle(fontWeight: FontWeight.bold),
// //         ), // Updated title
// //         // backgroundColor: Colors.white,
// //         backgroundColor: Color(0xFF163968),
// //         foregroundColor: Colors.white,
// //         elevation: 1,
// //         bottom: TabBar(
// //           controller: _tabController,
// //           isScrollable: false,
// //           // labelColor: Colors.indigo.shade700,
// //           labelColor: Colors.white,
// //           unselectedLabelColor: Colors.grey.shade600,
// //           // indicatorColor: Colors.indigo.shade700,
// //           indicatorColor: Colors.white,
// //           tabs: _tabs.map((name) => Tab(text: name)).toList(),
// //         ),
// //       ),
// //       body: Column(
// //         children: [
// //           // Search Bar
// //           Padding(
// //             padding: const EdgeInsets.all(16.0),
// //             child: TextField(
// //               controller: _searchController,
// //               decoration: InputDecoration(
// //                 hintText:
// //                     'Search title, company, or location...', // Updated hint
// //                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(12),
// //                   borderSide: BorderSide.none,
// //                 ),
// //                 filled: true,
// //                 fillColor: Colors.grey.shade100,
// //                 contentPadding: const EdgeInsets.symmetric(
// //                   vertical: 10,
// //                   horizontal: 16,
// //                 ),
// //               ),
// //               onChanged: (value) {
// //                 setState(() {});
// //               },
// //             ),
// //           ),

// //           // Filter Chips
// //           SingleChildScrollView(
// //             scrollDirection: Axis.horizontal,
// //             padding: const EdgeInsets.symmetric(horizontal: 16.0),
// //             child: Row(
// //               children:
// //                   _chips
// //                       .map(
// //                         (chip) => Padding(
// //                           padding: const EdgeInsets.only(right: 8.0),
// //                           child: ChoiceChip(
// //                             label: Text(chip),
// //                             selected: _currentChipFilter == chip,
// //                             onSelected: (selected) {
// //                               if (selected) _handleChipFilter(chip);
// //                             },
// //                             selectedColor: Colors.indigo.shade50,
// //                             backgroundColor: Colors.grey.shade100,
// //                             side: BorderSide(
// //                               color:
// //                                   _currentChipFilter == chip
// //                                       ? Colors.indigo.shade300
// //                                       : Colors.grey.shade300,
// //                             ),
// //                             labelStyle: TextStyle(
// //                               color:
// //                                   _currentChipFilter == chip
// //                                       ? Colors.indigo.shade800
// //                                       : Colors.black87,
// //                               fontWeight: FontWeight.w500,
// //                             ),
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(8),
// //                             ),
// //                           ),
// //                         ),
// //                       )
// //                       .toList(),
// //             ),
// //           ),

// //           const SizedBox(height: 16),

// //           // Job List View
// //           Expanded(
// //             child: FutureBuilder<List<Job>>(
// //               // Updated FutureBuilder type
// //               key: _futureBuilderKey,
// //               future: fetchJobs(
// //                 _currentFilter,
// //                 source: source,
// //               ), // Updated fetch function
// //               builder: (context, snapshot) {
// //                 if (snapshot.connectionState == ConnectionState.waiting) {
// //                   return const Center(child: CircularProgressIndicator());
// //                 }

// //                 if (snapshot.hasData) {
// //                   WidgetsBinding.instance.addPostFrameCallback((_) {
// //                     if (_forceServerFetch) {
// //                       setState(() {
// //                         _forceServerFetch = false;
// //                       });
// //                     }
// //                   });
// //                 }

// //                 if (snapshot.hasError) {
// //                   String errorMsg = 'Error loading jobs: ${snapshot.error}';
// //                   if (snapshot.error.toString().contains('index')) {
// //                     errorMsg =
// //                         'Error loading jobs: The query requires a composite index. Check your console logs.';
// //                   }

// //                   return Center(
// //                     child: Padding(
// //                       padding: const EdgeInsets.all(24.0),
// //                       child: Column(
// //                         mainAxisAlignment: MainAxisAlignment.center,
// //                         children: [
// //                           const Icon(
// //                             Icons.wifi_off,
// //                             size: 64,
// //                             color: Colors.orange,
// //                           ),
// //                           const SizedBox(height: 16),
// //                           Text(
// //                             errorMsg,
// //                             textAlign: TextAlign.center,
// //                             style: TextStyle(
// //                               color: Colors.red.shade700,
// //                               fontWeight: FontWeight.w600,
// //                             ),
// //                           ),
// //                           const SizedBox(height: 16),
// //                           ElevatedButton(
// //                             onPressed:
// //                                 () => setState(() {
// //                                   _forceServerFetch = true;
// //                                   _futureBuilderKey = UniqueKey();
// //                                 }),
// //                             child: const Text('Retry'),
// //                           ),
// //                         ],
// //                       ),
// //                     ),
// //                   );
// //                 }
// //                 final List<Job> allJobs = snapshot.data ?? [];

// //                 if (_listAnimationController == null) {
// //                   _listAnimationController = AnimationController(
// //                     duration: const Duration(milliseconds: 500),
// //                     vsync: this,
// //                   );
// //                   _listAnimationController?.forward();
// //                 }

// //                 // Apply in-memory filtering (Search & Chip filters)
// //                 final filteredList =
// //                     allJobs.where((job) {
// //                       final query = _searchController.text.toLowerCase();
// //                       final matchesSearch =
// //                           job.title.toLowerCase().contains(query) ||
// //                           job.company.toLowerCase().contains(query) ||
// //                           job.location.toLowerCase().contains(query);

// //                       final matchesChip =
// //                           _currentChipFilter == 'All' ||
// //                           job.jobType.toLowerCase() ==
// //                               _currentChipFilter.toLowerCase() ||
// //                           job.experienceLevel.toLowerCase() ==
// //                               _currentChipFilter.toLowerCase() ||
// //                           job.location.toLowerCase().contains(
// //                             _currentChipFilter.toLowerCase(),
// //                           );

// //                       return matchesSearch && matchesChip;
// //                     }).toList();

// //                 if (filteredList.isEmpty) {
// //                   return Center(
// //                     child: Text(
// //                       'No ${(_currentFilter == 'Applied' ? 'applied' : '')} jobs found that match your filters.',
// //                     ),
// //                   );
// //                 }

// //                 return ListView.builder(
// //                   padding: const EdgeInsets.symmetric(
// //                     horizontal: 16.0,
// //                     vertical: 8.0,
// //                   ),
// //                   itemCount: filteredList.length,
// //                   itemBuilder: (context, index) {
// //                     final animation = _listAnimationController;

// //                     if (animation == null) {
// //                       return JobCard(
// //                         job: filteredList[index], // Updated widget
// //                         onApply: _handleApply,
// //                         onViewDetails: _navigateToJobDetails,
// //                       );
// //                     }

// //                     return FadeTransition(
// //                       opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
// //                         CurvedAnimation(
// //                           parent: animation,
// //                           curve: Interval(
// //                             index * 0.1,
// //                             1.0,
// //                             curve: Curves.easeOut,
// //                           ),
// //                         ),
// //                       ),
// //                       child: JobCard(
// //                         // Updated widget
// //                         job: filteredList[index],
// //                         onApply: _handleApply,
// //                         onViewDetails: _navigateToJobDetails,
// //                       ),
// //                     );
// //                   },
// //                 );
// //               },
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   @override
// //   void dispose() {
// //     _tabController.removeListener(_handleTabSelection);
// //     _tabController.dispose();
// //     _searchController.dispose();
// //     _listAnimationController?.dispose();
// //     super.dispose();
// //   }
// // }

// // // =========================================================================
// // // 5. JOB CARD WIDGET
// // // =========================================================================

// // class JobCard extends StatelessWidget {
// //   final Job job;
// //   final Function(Job) onApply;
// //   final Function(Job) onViewDetails;

// //   const JobCard({
// //     super.key,
// //     required this.job,
// //     required this.onApply,
// //     required this.onViewDetails,
// //   });

// //   @override
// //   Widget build(BuildContext context) {
// //     final postedDateString = _formatDate(job.postedDate);

// //     final isOpen = job.jobStatus.toLowerCase() == 'active';

// //     Widget primaryButton;
// //     if (job.isApplied) {
// //       primaryButton = _buildApplicationButton(
// //         text: 'Applied',
// //         icon: Icons.check,
// //         bgColor: Colors.green.shade50,
// //         fgColor: Colors.green.shade700,
// //         borderColor: Colors.green.shade300,
// //         onPressed: () => onApply(job),
// //       );
// //     } else if (isOpen) {
// //       primaryButton = _buildApplicationButton(
// //         text: 'Apply Now',
// //         icon: Icons.send,
// //         bgColor: Colors.indigo.shade600,
// //         fgColor: Colors.white,
// //         borderColor: Colors.transparent,
// //         onPressed: () => onApply(job),
// //         isPrimary: true,
// //       );
// //     } else {
// //       primaryButton = _buildTag(
// //         job.jobStatus.toUpperCase(),
// //         Colors.red.shade100,
// //         Colors.red.shade800,
// //       );
// //     }

// //     return Card(
// //       margin: const EdgeInsets.only(bottom: 16.0),
// //       color: Colors.white,
// //       elevation: 5,
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
// //       child: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // 1. Top Section: Icon, Title, Company Name
// //             Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 // Job Icon
// //                 Container(
// //                   padding: const EdgeInsets.all(8),
// //                   decoration: BoxDecoration(
// //                     color: Colors.teal.shade100,
// //                     borderRadius: BorderRadius.circular(8),
// //                   ),
// //                   child: Icon(
// //                     Icons.work,
// //                     size: 30,
// //                     color: Colors.teal.shade600,
// //                   ),
// //                 ),
// //                 const SizedBox(width: 12),
// //                 // Title & Company
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         job.title,
// //                         style: const TextStyle(
// //                           fontSize: 18,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                         maxLines: 1,
// //                         overflow: TextOverflow.ellipsis,
// //                       ),
// //                       Text(
// //                         job.company,
// //                         style: TextStyle(
// //                           fontSize: 13,
// //                           color: Colors.grey.shade600,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             const Divider(height: 24),

// //             // 2. Middle Section: Salary, Status, and Core Details
// //             Row(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 // Left side: Salary
// //                 Row(
// //                   crossAxisAlignment: CrossAxisAlignment.center,
// //                   children: [
// //                     const Icon(
// //                       Icons.attach_money,
// //                       size: 16,
// //                       color: Colors.green,
// //                     ),
// //                     const SizedBox(width: 4),
// //                     Text(
// //                       job.salaryRange,
// //                       style: TextStyle(
// //                         fontSize: 16,
// //                         fontWeight: FontWeight.bold,
// //                         color: Colors.green.shade700,
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //                 // Right side: Active Status Tag
// //                 _buildTag(
// //                   job.jobStatus.toUpperCase(),
// //                   Colors.green.shade100,
// //                   Colors.red.shade700,
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 12),

// //             // 3. Info Row 1: Location & Date
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 // Location
// //                 _buildInfoPill(
// //                   job.location,
// //                   Icons.location_on,
// //                   Colors.grey.shade600,
// //                 ),
// //                 // Posted Date
// //                 _buildInfoPill(
// //                   'Posted: $postedDateString',
// //                   Icons.calendar_today,
// //                   Colors.grey.shade600,
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 8),

// //             // 4. Info Row 2: Job Type & Experience Level
// //             Wrap(
// //               spacing: 8,
// //               runSpacing: 8,
// //               children: [
// //                 _buildTag(
// //                   job.jobType,
// //                   Colors.blue.shade100,
// //                   Colors.blue.shade800,
// //                 ),
// //                 _buildTag(
// //                   job.experienceLevel,
// //                   Colors.purple.shade100,
// //                   Colors.purple.shade800,
// //                 ),
// //               ],
// //             ),

// //             const SizedBox(height: 20),

// //             // 5. BOTTOM ACTION BAR: Apply Button + View Details Icon
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 // *Updated: This is the large Apply Button*
// //                 Expanded(
// //                   child: SizedBox(
// //                     height: 48,
// //                     // Directly use the primaryButton (Apply Now/Applied)
// //                     child:
// //                         primaryButton is ElevatedButton
// //                             ? primaryButton
// //                             : _buildApplicationButton(
// //                               // Fallback if status is Closed/Filled
// //                               text: job.isApplied ? 'Applied' : 'Details',
// //                               icon:
// //                                   job.isApplied
// //                                       ? Icons.check
// //                                       : Icons.info_outline,
// //                               bgColor:
// //                                   job.isApplied
// //                                       ? Colors.green.shade600
// //                                       : Colors.indigo.shade600,
// //                               fgColor: Colors.white,
// //                               borderColor: Colors.transparent,
// //                               onPressed:
// //                                   () =>
// //                                       job.isApplied
// //                                           ? onApply(job)
// //                                           : onViewDetails(
// //                                             job,
// //                                           ), // Apply on Applied status means view application
// //                               isPrimary: true,
// //                             ),
// //                   ),
// //                 ),
// //                 const SizedBox(width: 10),
// //                 // *Updated: This is the small View Details Icon Button*
// //                 SizedBox(
// //                   height: 48,
// //                   width: 48,
// //                   child: OutlinedButton(
// //                     onPressed:
// //                         () => onViewDetails(job), // Calls the details screen
// //                     style: OutlinedButton.styleFrom(
// //                       padding: EdgeInsets.zero,
// //                       side: BorderSide(color: Colors.grey.shade300),
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(8),
// //                       ),
// //                       foregroundColor: Colors.indigo.shade700,
// //                     ),
// //                     child: const Icon(Icons.visibility),
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   // --- LOCAL HELPERS FOR JOB CARD ---

// //   Widget _buildInfoPill(String text, IconData icon, Color color) {
// //     return Row(
// //       mainAxisSize: MainAxisSize.min,
// //       children: [
// //         Icon(icon, size: 14, color: color),
// //         const SizedBox(width: 4),
// //         Text(text, style: TextStyle(fontSize: 13, color: color)),
// //       ],
// //     );
// //   }

// //   // Helper function for the status tags
// //   Widget _buildTag(
// //     String text,
// //     Color bgColor,
// //     Color textColor, {
// //     bool isOutline = false,
// //   }) {
// //     return Container(
// //       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //       decoration: BoxDecoration(
// //         color: bgColor,
// //         borderRadius: BorderRadius.circular(8),
// //         border: isOutline ? Border.all(color: textColor, width: 1) : null,
// //       ),
// //       child: Text(
// //         text.toUpperCase(),
// //         style: TextStyle(
// //           fontSize: 10,
// //           fontWeight: FontWeight.w700,
// //           color: textColor,
// //         ),
// //       ),
// //     );
// //   }

// //   // Helper function for the Apply Button
// //   Widget _buildApplicationButton({
// //     required String text,
// //     required IconData icon,
// //     required Color bgColor,
// //     required Color fgColor,
// //     required Color borderColor,
// //     required VoidCallback onPressed,
// //     bool isPrimary = false,
// //   }) {
// //     return ElevatedButton.icon(
// //       onPressed: onPressed,
// //       icon: Icon(icon, size: 16),
// //       label: Text(
// //         text,
// //         style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
// //       ),
// //       style: ElevatedButton.styleFrom(
// //         backgroundColor: bgColor,
// //         foregroundColor: fgColor,
// //         elevation: isPrimary ? 5 : 0,
// //         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
// //         shape: RoundedRectangleBorder(
// //           borderRadius: BorderRadius.circular(8),
// //           side: BorderSide(color: borderColor, width: 1),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // ignore_for_file: sort_child_properties_last

// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'dart:developer' as developer;
// import 'package:flutter/foundation.dart';
// import 'dart:io';
// // NOTE: You must add file_picker: ^latest_version to your pubspec.yaml
// import 'package:file_picker/file_picker.dart';

// // =========================================================================
// // GLOBAL HELPER FUNCTIONS (Safe parsing methods and formatting)
// // =========================================================================

// DateTime parseDate(dynamic data) {
//   if (data is Timestamp) return data.toDate();
//   if (data is String) return DateTime.tryParse(data) ?? DateTime(1970);
//   return DateTime(1970);
// }

// String? _safeStringCast(dynamic data, {String? defaultValue}) {
//   if (data == null) return defaultValue;
//   if (data is List && data.isNotEmpty) {
//     // If it's a list, join the elements into a single string for display
//     return data.map((e) => e.toString()).join(', ');
//   }
//   // Safely cast any other type to string
//   return data.toString();
// }

// List<String> parseStringList(dynamic data) {
//   if (data == null) return [];
//   if (data is List) {
//     // Safely cast all list elements to String
//     return data.map((e) => e.toString()).toList();
//   }
//   // If it's a single item (String or dynamic), treat it as a list with one item
//   return [data.toString()];
// }

// String _formatDate(DateTime date) {
//   return '${date.day}/${date.month}/${date.year}';
// }

// // Global variable to simulate applied status for the 'Applied' tab logic
// final Set<String> _mockAppliedJobs = {};

// // =========================================================================
// // 2. DATA MODELS (Job Model)
// // =========================================================================

// class Job {
//   final String id;
//   final String title;
//   final String company;
//   final String companyId;
//   final String description;
//   final String location;
//   final String
//   jobType; // Full-time, Internship, Part-time (Mapped from workType)
//   final String experienceLevel; // Entry, Mid, Senior
//   final String salaryRange; // Formatted salary text (from min/max)
//   final List<String> requiredSkills; // Mapped from 'skills'
//   final DateTime postedDate;
//   final bool isFeatured;
//   final bool isApplied; // Student-specific status
//   final String jobStatus; // Open, Closed, Filled (Mapped from 'status')

//   // Fields based on final provided structure:
//   final int applicantsCount; // Mapped from 'applicants'
//   final String branch;
//   final double requiredCgpa;
//   final String requiredCollege; // Mapped from 'college'
//   final int durationDays; // From 'duration'
//   final String workType; // From 'workType'
//   final String requiredYear; // From 'year'

//   Job({
//     required this.id,
//     required this.title,
//     required this.company,
//     required this.companyId,
//     required this.description,
//     required this.location,
//     required this.jobType,
//     required this.experienceLevel,
//     required this.salaryRange,
//     required this.requiredSkills,
//     required this.postedDate,
//     this.isFeatured = false,
//     required this.isApplied,
//     required this.jobStatus,
//     // New fields
//     this.applicantsCount = 0,
//     required this.branch,
//     required this.requiredCgpa,
//     required this.requiredCollege,
//     required this.durationDays,
//     required this.workType,
//     required this.requiredYear,
//   });

//   // Factory to map Firestore DocumentSnapshot data from 'jobs' collection
//   factory Job.fromFirestore(DocumentSnapshot doc) {
//     final json = doc.data() as Map<String, dynamic>;

//     // Safety mapping for common fields
//     String parseSalaryRange(Map<String, dynamic> data) {
//       // NOTE: Using provided string fields 'minSalary' and 'maxSalary'
//       final min =
//           (data['minSalary'] as String?)?.isNotEmpty == true
//               ? double.tryParse(data['minSalary'] as String)
//               : null;
//       final max =
//           (data['maxSalary'] as String?)?.isNotEmpty == true
//               ? double.tryParse(data['maxSalary'] as String)
//               : null;

//       if (min != null && max != null) {
//         return '\$${min.toInt()} - \$${max.toInt()}';
//       } else if (min != null) {
//         return 'From \$${min.toInt()}';
//       }
//       return 'Salary Disclosed';
//     }

//     const bool isCurrentlyApplied = false; // Must be dynamically checked

//     return Job(
//       id: doc.id,
//       title: _safeStringCast(json['title'], defaultValue: 'Untitled Job')!,
//       company:
//           _safeStringCast(
//             json['company'] ?? 'Confidential',
//             defaultValue: 'Confidential',
//           )!,
//       companyId: _safeStringCast(json['companyId'], defaultValue: 'N/A')!,
//       description:
//           _safeStringCast(
//             json['description'],
//             defaultValue: 'No description provided.',
//           )!,
//       location:
//           _safeStringCast(
//             json['location'] ?? 'Remote',
//             defaultValue: 'Remote',
//           )!, // Location fallback
//       jobType:
//           _safeStringCast(
//             json['workType'],
//             defaultValue: 'Full-time',
//           )!, // Mapped workType to jobType
//       experienceLevel:
//           _safeStringCast(json['experienceLevel'], defaultValue: 'Entry')!,
//       salaryRange: parseSalaryRange(json),
//       requiredSkills: parseStringList(
//         json['skills'] ?? json['requiredSkills'],
//       ), // Check 'skills' first
//       postedDate: parseDate(json['postedDate']),
//       isFeatured:
//           json['isFeatured'] as bool? ??
//           false, // Assuming 'isFeatured' might still be used.
//       isApplied: isCurrentlyApplied,
//       jobStatus: _safeStringCast(json['status'], defaultValue: 'active')!,

//       // New fields mapped directly from provided list:
//       applicantsCount: json['applicants'] as int? ?? 0,
//       branch: _safeStringCast(json['branch'], defaultValue: 'General')!,
//       requiredCgpa: (json['cgpa'] as num?)?.toDouble() ?? 0.0,
//       // The Company screen saves these as simple strings, so we retrieve them as simple strings
//       requiredCollege: _safeStringCast(json['college'], defaultValue: 'N/A')!,
//       durationDays:
//           (json['duration'] as num?)?.toInt() ??
//           0, // Ensure duration is integer
//       workType: _safeStringCast(json['workType'], defaultValue: 'Hybrid')!,
//       requiredYear: _safeStringCast(json['year'], defaultValue: 'N/A')!,
//     );
//   }
// }

// // =========================================================================
// // 3. FIREBASE SERVICE IMPLEMENTATION (Live data fetch)
// // =========================================================================

// final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// // Fetches data directly from Firebase 'jobs' collection
// Future<List<Job>> fetchJobs(
//   String status, {
//   Source source = Source.serverAndCache,
// }) async {
//   try {
//     if (Firebase.apps.isEmpty) {
//       throw Exception('Firebase not initialized—restart app.');
//     }

//     // TARGET THE 'jobs' COLLECTION
//     Query query = _firestore.collection('jobs');

//     // Sort by postedDate to ensure fresh jobs appear first
//     query = query.orderBy('postedDate', descending: true);

//     query = query.limit(100);

//     final snapshot = await query.get(GetOptions(source: source));

//     developer.log(
//       'Fetched ${snapshot.docs.length} jobs from Firestore (Source: $source)',
//       name: 'Firestore',
//     );

//     final List<Job> allJobs =
//         snapshot.docs.map((doc) => Job.fromFirestore(doc)).toList();

//     // === Client-Side Filtering for 'Applied' Tab ===
//     final List<Job> processedList =
//         allJobs.map((j) {
//           final isApplied = _mockAppliedJobs.contains(j.id);
//           return Job(
//             id: j.id,
//             title: j.title,
//             company: j.company,
//             companyId: j.companyId,
//             description: j.description,
//             location: j.location,
//             jobType: j.jobType,
//             experienceLevel: j.experienceLevel,
//             salaryRange: j.salaryRange,
//             requiredSkills: j.requiredSkills,
//             postedDate: j.postedDate,
//             isFeatured: j.isFeatured,
//             jobStatus: j.jobStatus,
//             isApplied: isApplied,
//             applicantsCount: j.applicantsCount,
//             branch: j.branch,
//             requiredCgpa: j.requiredCgpa,
//             requiredCollege: j.requiredCollege,
//             durationDays: j.durationDays,
//             workType: j.workType,
//             requiredYear: j.requiredYear,
//           );
//         }).toList();

//     if (status == 'Applied') {
//       return processedList.where((j) => j.isApplied).toList();
//     }

//     return processedList; // 'All Jobs' returns all.
//   } on FirebaseException catch (e) {
//     developer.log(
//       'Firebase-specific error: ${e.code} - ${e.message}',
//       name: 'Firestore',
//       error: e,
//     );
//     rethrow;
//   } catch (e, stackTrace) {
//     developer.log(
//       'General Firestore error: ${e.runtimeType} - $e',
//       name: 'Firestore',
//       stackTrace: stackTrace,
//       error: e,
//     );
//     rethrow;
//   }
// }

// // =========================================================================
// // 4. STUDENT JOB LIST SCREEN (Main Widget)
// // =========================================================================

// class StudentJobListScreen extends StatefulWidget {
//   const StudentJobListScreen({super.key});

//   @override
//   State<StudentJobListScreen> createState() => _StudentJobListScreenState();
// }

// class _StudentJobListScreenState extends State<StudentJobListScreen>
//     with TickerProviderStateMixin {
//   final List<String> _tabs = ['All Jobs', 'Applied']; // Updated tabs
//   final List<String> _chips = [
//     'All',
//     'Full-time',
//     'Internship',
//     'Remote',
//     'Entry',
//     'Senior',
//   ]; // Job specific chips

//   late TabController _tabController;
//   AnimationController? _listAnimationController;

//   final TextEditingController _searchController = TextEditingController();
//   String _currentFilter = 'All Jobs'; // Updated default filter
//   String _currentChipFilter = 'All';
//   Key _futureBuilderKey = UniqueKey();

//   bool _forceServerFetch = true;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: _tabs.length, vsync: this);
//     _tabController.addListener(_handleTabSelection);
//   }

//   void _handleTabSelection() {
//     if (!_tabController.indexIsChanging) {
//       setState(() {
//         _currentFilter = _tabs[_tabController.index];
//         _futureBuilderKey = UniqueKey();
//         _forceServerFetch = false;
//       });
//       _listAnimationController?.reset();
//       _listAnimationController?.forward();
//     }
//   }

//   void _handleChipFilter(String chip) {
//     setState(() {
//       _currentChipFilter = chip;
//     });
//   }

//   // --- Helper Widgets and Functions (Defined within State to access state variables) ---

//   Widget _buildDetailRow(
//     String label,
//     String value,
//     IconData icon, {
//     Color? color,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 20, color: color ?? Colors.indigo.shade700),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: Colors.grey.shade600,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//       ),
//     );
//   }

//   // Note: _formatDate moved to global scope (line 33)

//   Widget _buildMetricCard(
//     IconData icon,
//     String label,
//     String value,
//     Color color,
//     Color bgColor,
//   ) {
//     return Card(
//       color: bgColor,
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(icon, size: 24, color: color),
//             const SizedBox(height: 5),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w900,
//                 color: color,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 11,
//                 color: color,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // NEW WIDGET: Application Form Modal
//   Future<void> _showApplicationForm(Job job) async {
//     String fullName = '';
//     String phoneNumber = '';
//     File? resumeFile;
//     String fileName = 'No file selected';
//     bool isSubmitting = false; // Local state for the button/form

//     // NOTE: This uses a State that rebuilds the content, so we use a StatefulBuilder
//     // to manage the file picker state locally inside the dialog.
//     await showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setStateSB) {
//             return AlertDialog(
//               title: Text('Apply for ${job.title}'),
//               contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//               content: SingleChildScrollView(
//                 child: ListBody(
//                   children: <Widget>[
//                     Text(
//                       'Enter your details and upload your resume for this role at ${job.company}.',
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // Full Name Field
//                     TextFormField(
//                       decoration: const InputDecoration(
//                         labelText: 'Full Name',
//                         border: OutlineInputBorder(),
//                         prefixIcon: Icon(Icons.person),
//                       ),
//                       enabled: !isSubmitting,
//                       onChanged: (value) => fullName = value,
//                     ),
//                     const SizedBox(height: 15),

//                     // Phone Number Field
//                     TextFormField(
//                       decoration: const InputDecoration(
//                         labelText: 'Phone Number',
//                         border: OutlineInputBorder(),
//                         prefixIcon: Icon(Icons.phone),
//                       ),
//                       keyboardType: TextInputType.phone,
//                       enabled: !isSubmitting,
//                       onChanged: (value) => phoneNumber = value,
//                     ),
//                     const SizedBox(height: 20),

//                     // Resume Upload Button
//                     ElevatedButton.icon(
//                       onPressed:
//                           isSubmitting
//                               ? null
//                               : () async {
//                                 final result = await FilePicker.platform
//                                     .pickFiles(
//                                       type: FileType.custom,
//                                       allowedExtensions: ['pdf', 'doc', 'docx'],
//                                     );

//                                 if (result != null &&
//                                     result.files.single.path != null) {
//                                   setStateSB(() {
//                                     resumeFile = File(
//                                       result.files.single.path!,
//                                     );
//                                     fileName = result.files.single.name;
//                                   });
//                                 }
//                               },
//                       icon: const Icon(Icons.upload_file),
//                       label: const Text('Upload Resume (PDF, DOCX)'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.indigo,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 15),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       'Selected: $fileName',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey.shade700,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed:
//                       isSubmitting ? null : () => Navigator.of(context).pop(),
//                   child: const Text('Cancel'),
//                 ),
//                 ElevatedButton(
//                   onPressed:
//                       isSubmitting
//                           ? null
//                           : () async {
//                             // Changed to async
//                             if (fullName.isEmpty ||
//                                 phoneNumber.isEmpty ||
//                                 resumeFile == null) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text(
//                                     'Please fill in all fields and upload your resume.',
//                                   ),
//                                 ),
//                               );
//                               return;
//                             }

//                             setStateSB(() {
//                               isSubmitting = true;
//                             });

//                             // Perform application logic and dismiss dialog afterwards
//                             await _performApplication(
//                               job,
//                               fullName,
//                               phoneNumber,
//                               resumeFile!,
//                             ); // Used await

//                             // Dismiss the dialog ONLY after application is performed
//                             Navigator.of(context).pop();
//                           },
//                   child:
//                       isSubmitting
//                           ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                           : const Text('Submit Application'),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                   ),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   // NEW: Navigation to Job Details Page
//   void _navigateToJobDetails(Job job) {
//     // --- Detail Card Theming Logic ---
//     final statusColorMap = {
//       'active': Colors.green.shade700,
//       'closed': Colors.red.shade700,
//       'filled': Colors.grey.shade700,
//     };
//     final statusBgColorMap = {
//       'active': Colors.green.shade50,
//       'closed': Colors.red.shade50,
//       'filled': Colors.grey.shade50,
//     };
//     final statusIconMap = {
//       'active': Icons.work,
//       'closed': Icons.block,
//       'filled': Icons.check_circle,
//     };

//     final statusKey = job.jobStatus.toLowerCase();
//     final primaryColor = statusColorMap[statusKey] ?? Colors.indigo.shade700;
//     final backgroundColor =
//         statusBgColorMap[statusKey] ?? Colors.indigo.shade50;
//     final statusIcon = statusIconMap[statusKey] ?? Icons.info;

//     showDialog(
//       context: context,
//       builder:
//           (context) => Dialog(
//             insetPadding: const EdgeInsets.symmetric(
//               horizontal: 16,
//               vertical: 40,
//             ),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(25),
//             ),
//             child: Container(
//               height: MediaQuery.of(context).size.height * 0.85,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(25),
//                 color: Colors.white,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ----------------------------------------------------
//                   // 1. HEADER
//                   // ----------------------------------------------------
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
//                     decoration: BoxDecoration(
//                       color: primaryColor,
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(25),
//                         topRight: Radius.circular(25),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           job.title,
//                           style: const TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.w800,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           job.company,
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.white.withOpacity(0.8),
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 10,
//                             vertical: 4,
//                           ),
//                           decoration: BoxDecoration(
//                             color: backgroundColor,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(statusIcon, size: 16, color: primaryColor),
//                               const SizedBox(width: 5),
//                               Text(
//                                 job.jobStatus.toUpperCase(),
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                   color: primaryColor,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 2. KEY METRICS (Colorful Cards - Equal Size)
//                   // ----------------------------------------------------
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.location_on,
//                             'Location',
//                             job.location,
//                             Colors.orange.shade700,
//                             Colors.orange.shade50,
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.calendar_month,
//                             'Experience',
//                             job.experienceLevel,
//                             Colors.purple.shade700,
//                             Colors.purple.shade50,
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.paid,
//                             'Salary',
//                             job.salaryRange,
//                             Colors.green.shade700,
//                             Colors.green.shade50,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 3. SCROLLABLE OVERVIEW
//                   // ----------------------------------------------------
//                   Expanded(
//                     child: SingleChildScrollView(
//                       padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
//                       child: ListBody(
//                         children: <Widget>[
//                           // General Info
//                           _buildSectionTitle('Job Overview'),
//                           _buildDetailRow(
//                             'Description',
//                             job.description,
//                             Icons.article_outlined,
//                           ),

//                           const Divider(),

//                           // Student Requirements (New Section)
//                           _buildSectionTitle('Student Requirements'),
//                           _buildDetailRow(
//                             'College/University',
//                             job.requiredCollege,
//                             Icons.school,
//                           ),
//                           _buildDetailRow(
//                             'Min CGPA',
//                             job.requiredCgpa.toString(),
//                             Icons.star,
//                           ),
//                           _buildDetailRow(
//                             'Branch',
//                             job.branch,
//                             Icons.business_sharp,
//                           ),
//                           _buildDetailRow(
//                             'Required Year',
//                             job.requiredYear,
//                             Icons.calendar_today,
//                           ),

//                           const Divider(),

//                           // Logistics
//                           _buildSectionTitle('Job Logistics'),
//                           _buildDetailRow(
//                             'Job Type',
//                             job.jobType.toUpperCase(),
//                             Icons.work,
//                           ),
//                           _buildDetailRow(
//                             'Work Type',
//                             job.workType.toUpperCase(),
//                             Icons.laptop_mac,
//                           ),
//                           _buildDetailRow(
//                             'Duration (Days)',
//                             job.durationDays.toString(),
//                             Icons.timelapse,
//                           ),
//                           _buildDetailRow(
//                             'Posted Date',
//                             _formatDate(job.postedDate),
//                             Icons.date_range,
//                           ),
//                           _buildDetailRow(
//                             'Total Applicants',
//                             job.applicantsCount.toString(),
//                             Icons.people,
//                           ),

//                           const Divider(),

//                           // Skills/Categories (Data fetched and displayed)
//                           _buildSectionTitle('Required Skills'),
//                           Wrap(
//                             spacing: 8,
//                             runSpacing: 8,
//                             children:
//                                 job.requiredSkills
//                                     .map(
//                                       (c) => Chip(
//                                         label: Text(
//                                           c,
//                                           style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                         backgroundColor: Colors.blue.shade100,
//                                       ),
//                                     )
//                                     .toList(),
//                           ),

//                           const SizedBox(height: 30),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 4. FOOTER Action Button
//                   // ----------------------------------------------------
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
//                     child: ElevatedButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueGrey.shade800,
//                         foregroundColor: Colors.white,
//                         minimumSize: const Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         elevation: 3,
//                       ),
//                       child: const Text(
//                         'Close Details',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//     );
//   }

//   // Job-specific enrollment handler (Apply)
//   void _handleApply(Job job) {
//     if (job.jobStatus.toLowerCase() != 'active') {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'This job is currently ${job.jobStatus.toLowerCase()}.',
//           ),
//         ),
//       );
//       return;
//     }

//     if (job.isApplied) {
//       _navigateToJobDetails(job);
//       return;
//     }

//     // Call the application form instead of the simple confirmation dialog
//     _showApplicationForm(job);
//   }

//   // NOTE: Return type changed to Future<void> to explicitly satisfy Dart's type checking when using await.
//   Future<void> _performApplication(
//     Job job,
//     String fullName,
//     String phoneNumber,
//     File resumeFile,
//   ) async {
//     const String studentId = "current_student_uid_12345";

//     // Show loading indicator
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             const CircularProgressIndicator(color: Colors.white),
//             const SizedBox(width: 15),
//             Text('Submitting application for ${job.title}...'),
//           ],
//         ),
//         duration: const Duration(
//           seconds: 10,
//         ), // Keep visible during mock upload
//         backgroundColor: Colors.blueGrey,
//       ),
//     );

//     try {
//       // --- MOCK FIREBASE STORAGE UPLOAD ---
//       // In a real application, you would use the 'firebase_storage' package to upload the resumeFile
//       // and get a resumeUrl. Here we mock a successful upload.
//       await Future.delayed(const Duration(seconds: 2)); // Simulate upload time
//       final String mockResumeUrl =
//           "gs://educourse-becce.appspot.com/resumes/12345/${job.id}.pdf"; // Changed const to final
//       // ------------------------------------

//       // 1. Write application record to Firestore
//       await _firestore.collection('job_applications').add({
//         'jobId': job.id,

//         // 'companyId': company.id,
//         'studentId': studentId,
//         'studentName': fullName,
//         'studentPhone': phoneNumber,
//         'resumeUrl': mockResumeUrl, // Store the uploaded file URL
//         'appliedAt': Timestamp.now(),
//         'status': 'submitted',
//       });

//       // MOCK: Add to local set to trigger 'Applied' view
//       _mockAppliedJobs.add(job.id);

//       developer.log(
//         'Application complete for ${job.title}',
//         name: 'Application',
//       );

//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Successfully applied for ${job.title}! Check the "Applied" tab.',
//           ),
//           backgroundColor: Colors.green.shade700,
//         ),
//       );
//     } on FirebaseException catch (e) {
//       developer.log(
//         'Application failed: ${e.code}',
//         name: 'Application Error',
//         error: e,
//       );
//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Application failed: ${e.message}'),
//           backgroundColor: Colors.red.shade700,
//         ),
//       );
//     } catch (e) {
//       developer.log(
//         'File/Unknown error: $e',
//         name: 'Application Error',
//         error: e,
//       );
//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Application failed due to an unknown error.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }

//     // Refresh the list to update both tabs immediately
//     setState(() {
//       _forceServerFetch = true;
//       _futureBuilderKey = UniqueKey();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final source = _forceServerFetch ? Source.server : Source.serverAndCache;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         actions: [
//           // ❌ Removed redundant IconButton (Pull-to-Refresh added instead)
//           // IconButton(
//           //   icon: const Icon(Icons.refresh),
//           //   onPressed: () { ... },
//           //   tooltip: 'Force Refresh (Bypass Cache)',
//           // ),
//         ],
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.of(context).pop(),
//         ),
//         title: const Text(
//           'Job Board',
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ), // Updated title
//         // backgroundColor: Colors.white,
//         backgroundColor: const Color(0xFF163968),
//         foregroundColor: Colors.white,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: false,
//           // labelColor: Colors.indigo.shade700,
//           labelColor: Colors.white,
//           unselectedLabelColor: Colors.grey.shade600,
//           // indicatorColor: Colors.indigo.shade700,
//           indicatorColor: Colors.white,
//           tabs: _tabs.map((name) => Tab(text: name)).toList(),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 hintText:
//                     'Search title, company, or location...', // Updated hint
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey.shade100,
//                 contentPadding: const EdgeInsets.symmetric(
//                   vertical: 10,
//                   horizontal: 16,
//                 ),
//               ),
//               onChanged: (value) {
//                 setState(() {});
//               },
//             ),
//           ),

//           // Filter Chips
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               children:
//                   _chips
//                       .map(
//                         (chip) => Padding(
//                           padding: const EdgeInsets.only(right: 8.0),
//                           child: ChoiceChip(
//                             label: Text(chip),
//                             selected: _currentChipFilter == chip,
//                             onSelected: (selected) {
//                               if (selected) _handleChipFilter(chip);
//                             },
//                             selectedColor: Colors.indigo.shade50,
//                             backgroundColor: Colors.grey.shade100,
//                             side: BorderSide(
//                               color:
//                                   _currentChipFilter == chip
//                                       ? Colors.indigo.shade300
//                                       : Colors.grey.shade300,
//                             ),
//                             labelStyle: TextStyle(
//                               color:
//                                   _currentChipFilter == chip
//                                       ? Colors.indigo.shade800
//                                       : Colors.black87,
//                               fontWeight: FontWeight.w500,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             ),
//           ),

//           const SizedBox(height: 16),

//           // Job List View
//           Expanded(
//             // ✅ CORRECTION 1: RefreshIndicator added for Pull-to-Refresh
//             child: RefreshIndicator(
//               color: Colors.indigo.shade700,
//               onRefresh: () async {
//                 setState(() {
//                   _forceServerFetch = true;
//                   _futureBuilderKey = UniqueKey();
//                 });
//                 // Add a small delay for a better user experience
//                 await Future.delayed(const Duration(milliseconds: 500));
//               },
//               child: FutureBuilder<List<Job>>(
//                 // Updated FutureBuilder type
//                 key: _futureBuilderKey,
//                 future: fetchJobs(
//                   _currentFilter,
//                   source: source,
//                 ), // Updated fetch function
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }

//                   if (snapshot.hasData) {
//                     WidgetsBinding.instance.addPostFrameCallback((_) {
//                       if (_forceServerFetch) {
//                         setState(() {
//                           _forceServerFetch = false;
//                         });
//                       }
//                     });
//                   }

//                   if (snapshot.hasError) {
//                     String errorMsg = 'Error loading jobs: ${snapshot.error}';
//                     if (snapshot.error.toString().contains('index')) {
//                       errorMsg =
//                           'Error loading jobs: The query requires a composite index. Check your console logs.';
//                     }

//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(
//                               Icons.wifi_off,
//                               size: 64,
//                               color: Colors.orange,
//                             ),
//                             const SizedBox(height: 16),
//                             Text(
//                               errorMsg,
//                               textAlign: TextAlign.center,
//                               style: TextStyle(
//                                 color: Colors.red.shade700,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             const SizedBox(height: 16),
//                             ElevatedButton(
//                               onPressed:
//                                   () => setState(() {
//                                     _forceServerFetch = true;
//                                     _futureBuilderKey = UniqueKey();
//                                   }),
//                               child: const Text('Retry'),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//                   final List<Job> allJobs = snapshot.data ?? [];

//                   if (_listAnimationController == null) {
//                     _listAnimationController = AnimationController(
//                       duration: const Duration(milliseconds: 500),
//                       vsync: this,
//                     );
//                     _listAnimationController?.forward();
//                   }

//                   // Apply in-memory filtering (Search & Chip filters)
//                   final filteredList =
//                       allJobs.where((job) {
//                         final query = _searchController.text.toLowerCase();
//                         final matchesSearch =
//                             job.title.toLowerCase().contains(query) ||
//                             job.company.toLowerCase().contains(query) ||
//                             job.location.toLowerCase().contains(query);

//                         final matchesChip =
//                             _currentChipFilter == 'All' ||
//                             job.jobType.toLowerCase() ==
//                                 _currentChipFilter.toLowerCase() ||
//                             job.experienceLevel.toLowerCase() ==
//                                 _currentChipFilter.toLowerCase() ||
//                             job.location.toLowerCase().contains(
//                               _currentChipFilter.toLowerCase(),
//                             );

//                         return matchesSearch && matchesChip;
//                       }).toList();

//                   if (filteredList.isEmpty) {
//                     return Center(
//                       child: Text(
//                         'No ${(_currentFilter == 'Applied' ? 'applied' : '')} jobs found that match your filters.',
//                       ),
//                     );
//                   }

//                   return ListView.builder(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16.0,
//                       vertical: 8.0,
//                     ),
//                     itemCount: filteredList.length,
//                     itemBuilder: (context, index) {
//                       final animation = _listAnimationController;

//                       if (animation == null) {
//                         return JobCard(
//                           job: filteredList[index], // Updated widget
//                           onApply: _handleApply,
//                           onViewDetails: _navigateToJobDetails,
//                         );
//                       }

//                       return FadeTransition(
//                         opacity: Tween<double>(begin: 0.0, end: 1.0).animate(
//                           CurvedAnimation(
//                             parent: animation,
//                             curve: Interval(
//                               index * 0.1,
//                               1.0,
//                               curve: Curves.easeOut,
//                             ),
//                           ),
//                         ),
//                         child: JobCard(
//                           // Updated widget
//                           job: filteredList[index],
//                           onApply: _handleApply,
//                           onViewDetails: _navigateToJobDetails,
//                         ),
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   void dispose() {
//     _tabController.removeListener(_handleTabSelection);
//     _tabController.dispose();
//     _searchController.dispose();
//     _listAnimationController?.dispose();
//     super.dispose();
//   }
// }

// // =========================================================================
// // 5. JOB CARD WIDGET
// // =========================================================================

// class JobCard extends StatelessWidget {
//   final Job job;
//   final Function(Job) onApply;
//   final Function(Job) onViewDetails;

//   const JobCard({
//     super.key,
//     required this.job,
//     required this.onApply,
//     required this.onViewDetails,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final postedDateString = _formatDate(job.postedDate);

//     final isOpen = job.jobStatus.toLowerCase() == 'active';

//     Widget primaryButton;
//     if (job.isApplied) {
//       primaryButton = _buildApplicationButton(
//         text: 'Applied',
//         icon: Icons.check,
//         bgColor: Colors.green.shade50,
//         fgColor: Colors.green.shade700,
//         borderColor: Colors.green.shade300,
//         onPressed: () => onApply(job),
//       );
//     } else if (isOpen) {
//       primaryButton = _buildApplicationButton(
//         text: 'Apply Now',
//         icon: Icons.send,
//         bgColor: Colors.indigo.shade600,
//         fgColor: Colors.white,
//         borderColor: Colors.transparent,
//         onPressed: () => onApply(job),
//         isPrimary: true,
//       );
//     } else {
//       primaryButton = _buildTag(
//         job.jobStatus.toUpperCase(),
//         Colors.red.shade100,
//         Colors.red.shade800,
//       );
//     }

//     return Card(
//       margin: const EdgeInsets.only(bottom: 16.0),
//       color: Colors.white,
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 1. Top Section: Icon, Title, Company Name
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Job Icon
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.teal.shade100,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.work,
//                     size: 30,
//                     color: Colors.teal.shade600,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 // Title & Company
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         job.title,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       Text(
//                         job.company,
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             const Divider(height: 24),

//             // 2. Middle Section: Salary, Status, and Core Details
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Left side: Salary
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.attach_money,
//                       size: 16,
//                       color: Colors.green,
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       job.salaryRange,
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.green.shade700,
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Right side: Active Status Tag
//                 _buildTag(
//                   job.jobStatus.toUpperCase(),
//                   Colors.green.shade100,
//                   Colors.red.shade700,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 12),

//             // 3. Info Row 1: Location & Date
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Location
//                 _buildInfoPill(
//                   job.location,
//                   Icons.location_on,
//                   Colors.grey.shade600,
//                 ),
//                 // Posted Date
//                 _buildInfoPill(
//                   'Posted: $postedDateString',
//                   Icons.calendar_today,
//                   Colors.grey.shade600,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // 4. Info Row 2: Job Type & Experience Level
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: [
//                 _buildTag(
//                   job.jobType,
//                   Colors.blue.shade100,
//                   Colors.blue.shade800,
//                 ),
//                 _buildTag(
//                   job.experienceLevel,
//                   Colors.purple.shade100,
//                   Colors.purple.shade800,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             // 5. BOTTOM ACTION BAR: Apply Button + View Details Icon
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // *Updated: This is the large Apply Button*
//                 Expanded(
//                   child: SizedBox(
//                     height: 48,
//                     // Directly use the primaryButton (Apply Now/Applied)
//                     child:
//                         primaryButton is ElevatedButton
//                             ? primaryButton
//                             : _buildApplicationButton(
//                               // Fallback if status is Closed/Filled
//                               text: job.isApplied ? 'Applied' : 'Details',
//                               icon:
//                                   job.isApplied
//                                       ? Icons.check
//                                       : Icons.info_outline,
//                               bgColor:
//                                   job.isApplied
//                                       ? Colors.green.shade600
//                                       : Colors.indigo.shade600,
//                               fgColor: Colors.white,
//                               borderColor: Colors.transparent,
//                               onPressed:
//                                   () =>
//                                       job.isApplied
//                                           ? onApply(job)
//                                           : onViewDetails(
//                                             job,
//                                           ), // Apply on Applied status means view application
//                               isPrimary: true,
//                             ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 // *Updated: This is the small View Details Icon Button*
//                 SizedBox(
//                   height: 48,
//                   width: 48,
//                   child: OutlinedButton(
//                     onPressed:
//                         () => onViewDetails(job), // Calls the details screen
//                     style: OutlinedButton.styleFrom(
//                       padding: EdgeInsets.zero,
//                       side: BorderSide(color: Colors.grey.shade300),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       foregroundColor: Colors.indigo.shade700,
//                     ),
//                     child: const Icon(Icons.visibility),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- LOCAL HELPERS FOR JOB CARD ---

//   Widget _buildInfoPill(String text, IconData icon, Color color) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, size: 14, color: color),
//         const SizedBox(width: 4),
//         Text(text, style: TextStyle(fontSize: 13, color: color)),
//       ],
//     );
//   }

//   // Helper function for the status tags
//   Widget _buildTag(
//     String text,
//     Color bgColor,
//     Color textColor, {
//     bool isOutline = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(8),
//         border: isOutline ? Border.all(color: textColor, width: 1) : null,
//       ),
//       child: Text(
//         text.toUpperCase(),
//         style: TextStyle(
//           fontSize: 10,
//           fontWeight: FontWeight.w700,
//           color: textColor,
//         ),
//       ),
//     );
//   }

//   // Helper function for the Apply Button
//   Widget _buildApplicationButton({
//     required String text,
//     required IconData icon,
//     required Color bgColor,
//     required Color fgColor,
//     required Color borderColor,
//     required VoidCallback onPressed,
//     bool isPrimary = false,
//   }) {
//     return ElevatedButton.icon(
//       onPressed: onPressed,
//       icon: Icon(icon, size: 16),
//       label: Text(
//         text,
//         style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
//       ),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: bgColor,
//         foregroundColor: fgColor,
//         elevation: isPrimary ? 5 : 0,
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(8),
//           side: BorderSide(color: borderColor, width: 1),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: sort_child_properties_last

// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'dart:developer' as developer;
// import 'package:flutter/foundation.dart';
// import 'dart:io';
// import 'package:file_picker/file_picker.dart';
// import 'package:url_launcher/url_launcher.dart'; // REQUIRED for launching meeting link
// import 'package:intl/intl.dart';

// // NOTE: Assuming this file contains the AptitudeTestScreen definition
// // We will mock the AptitudeTestScreen for this single file solution.

// // --- MOCK AptitudeTestScreen (Placeholder for completeness) ---
// class AptitudeTestScreen extends StatelessWidget {
//   final String applicantName;
//   final String docId;
//   const AptitudeTestScreen({
//     super.key,
//     required this.applicantName,
//     required this.docId,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Aptitude Test for $applicantName')),
//       body: const Center(child: Text('Placeholder for Aptitude Test UI')),
//     );
//   }
// }
// // -------------------------------------------------------------------------

// // =========================================================================
// // GLOBAL HELPER FUNCTIONS (Outside of any class)
// // =========================================================================

// DateTime parseDate(dynamic data) {
//   if (data is Timestamp) return data.toDate();
//   if (data is String) return DateTime.tryParse(data) ?? DateTime(1970);
//   return DateTime(1970);
// }

// String? _safeStringCast(dynamic data, {String? defaultValue}) {
//   if (data == null) return defaultValue;
//   if (data is List && data.isNotEmpty) {
//     return data.map((e) => e.toString()).join(', ');
//   }
//   return data.toString();
// }

// List<String> parseStringList(dynamic data) {
//   if (data == null) return [];
//   if (data is List) {
//     return data.map((e) => e.toString()).toList();
//   }
//   return [data.toString()];
// }

// String _formatDate(DateTime date) {
//   return DateFormat('MMM dd, yyyy').format(date);
// }

// String _formatDateTime(DateTime date) {
//   return DateFormat('MMM dd, h:mm a').format(date);
// }

// String toTitleCase(String text) {
//   if (text.isEmpty) return text;
//   return text
//       .split('_')
//       .map(
//         (word) =>
//             word.isEmpty
//                 ? ''
//                 : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
//       )
//       .join(' ');
// }

// // Global variable to hold the current student's UID (Mocked for now)
// const String _currentStudentId = "current_student_uid_12345";

// // =========================================================================
// // 2. DATA MODELS (Job Model)
// // =========================================================================

// class Job {
//   final String id;
//   final String title;
//   final String company;
//   final String companyId;
//   final String description;
//   final String location;
//   final String jobType;
//   final String experienceLevel;
//   final String salaryRange;
//   final List<String> requiredSkills;
//   final DateTime postedDate;

//   final bool isFeatured;

//   final String
//   applicationStatus; // submitted, shortlisted, rejected, test_assigned, interview, none
//   final String jobStatus;

//   final int applicantsCount;
//   final String branch;
//   final double requiredCgpa;
//   final String requiredCollege;
//   final int durationDays;
//   final String workType;
//   final String requiredYear;

//   Job({
//     required this.id,
//     required this.title,
//     required this.company,
//     required this.companyId,
//     required this.description,
//     required this.location,
//     required this.jobType,
//     required this.experienceLevel,
//     required this.salaryRange,
//     required this.requiredSkills,
//     required this.postedDate,
//     this.isFeatured = false,
//     required this.applicationStatus,
//     required this.jobStatus,
//     this.applicantsCount = 0,
//     required this.branch,
//     required this.requiredCgpa,
//     required this.requiredCollege,
//     required this.durationDays,
//     required this.workType,
//     required this.requiredYear,
//   });

//   // Helper getter to determine if the student has applied (status is anything but 'none')
//   bool get isApplied => applicationStatus != 'none';

//   // Factory to map Firestore DocumentSnapshot data from 'jobs' collection
//   factory Job.fromFirestore(
//     DocumentSnapshot doc, {
//     Map<String, String>? appliedJobStatuses,
//   }) {
//     final json = doc.data() as Map<String, dynamic>;

//     String parseSalaryRange(Map<String, dynamic> data) {
//       final min =
//           (data['minSalary'] as String?)?.isNotEmpty == true
//               ? double.tryParse(data['minSalary'] as String)
//               : null;
//       final max =
//           (data['maxSalary'] as String?)?.isNotEmpty == true
//               ? double.tryParse(data['maxSalary'] as String)
//               : null;

//       if (min != null && max != null) {
//         return '${min.toInt()} - ${max.toInt()}';
//       } else if (min != null) {
//         return 'From ${min.toInt()}';
//       }
//       return 'Salary Disclosed';
//     }

//     // CRITICAL FIX: Get the application status from the map, defaulting to 'none' if not applied
//     final String currentStatus = appliedJobStatuses?[doc.id] ?? 'none';

//     return Job(
//       id: doc.id,
//       title: _safeStringCast(json['title'], defaultValue: 'Untitled Job')!,
//       company:
//           _safeStringCast(
//             json['company'] ?? 'Confidential',
//             defaultValue: 'Confidential',
//           )!,
//       companyId: _safeStringCast(json['companyId'], defaultValue: 'N/A')!,
//       description:
//           _safeStringCast(
//             json['description'],
//             defaultValue: 'No description provided.',
//           )!,
//       location:
//           _safeStringCast(
//             json['location'] ?? 'Remote',
//             defaultValue: 'Remote',
//           )!,
//       jobType: _safeStringCast(json['workType'], defaultValue: 'Full-time')!,
//       experienceLevel:
//           _safeStringCast(json['experienceLevel'], defaultValue: 'Entry')!,
//       salaryRange: parseSalaryRange(json),
//       requiredSkills: parseStringList(json['skills'] ?? json['requiredSkills']),
//       postedDate: parseDate(json['postedDate']),
//       isFeatured: json['isFeatured'] as bool? ?? false,
//       applicationStatus: currentStatus, // Use actual status
//       jobStatus: _safeStringCast(json['status'], defaultValue: 'active')!,
//       applicantsCount: json['applicants'] as int? ?? 0,
//       branch: _safeStringCast(json['branch'], defaultValue: 'General')!,
//       requiredCgpa: (json['cgpa'] as num?)?.toDouble() ?? 0.0,
//       requiredCollege: _safeStringCast(json['college'], defaultValue: 'N/A')!,
//       durationDays: (json['duration'] as num?)?.toInt() ?? 0,
//       workType: _safeStringCast(json['workType'], defaultValue: 'Hybrid')!,
//       requiredYear: _safeStringCast(json['year'], defaultValue: 'N/A')!,
//     );
//   }
// }

// // =========================================================================
// // 3. FIREBASE SERVICE IMPLEMENTATION (Live data fetch)
// // =========================================================================

// final FirebaseFirestore _firestore = FirebaseFirestore.instance;

// // Fetch Map of Job ID -> Status (e.g., {'job1': 'shortlisted'})
// Future<Map<String, String>> _fetchAppliedJobs(String studentId) async {
//   try {
//     final snapshot = await _firestore
//         .collection('job_applications')
//         .where('studentId', isEqualTo: studentId)
//         .get(
//           const GetOptions(source: Source.serverAndCache),
//         ); // Uses cache for persistence

//     developer.log(
//       'Fetched ${snapshot.docs.length} applied job records for Student ID: $studentId',
//       name: 'Firestore/Applied',
//     );

//     return Map.fromEntries(
//       snapshot.docs
//           .where(
//             (doc) =>
//                 doc.data()['jobId'] is String && doc.data()['status'] is String,
//           )
//           .map(
//             (doc) => MapEntry(
//               doc.data()['jobId'] as String,
//               doc.data()['status'] as String,
//             ),
//           ),
//     );
//   } catch (e, stackTrace) {
//     developer.log(
//       'Error fetching applied jobs: $e',
//       name: 'Firestore/Applied Error',
//       stackTrace: stackTrace,
//     );
//     return {};
//   }
// }

// // NEW: Fetch details of a specific application
// // This is needed to get data like interviewLink and interviewDateTime
// Future<Map<String, dynamic>> _fetchApplicationDetails(
//   String jobId,
//   String studentId,
// ) async {
//   try {
//     final snapshot = await _firestore
//         .collection('job_applications')
//         .where('jobId', isEqualTo: jobId)
//         .where('studentId', isEqualTo: studentId)
//         .limit(1)
//         .get(const GetOptions(source: Source.serverAndCache));

//     if (snapshot.docs.isNotEmpty) {
//       return snapshot.docs.first.data() as Map<String, dynamic>;
//     }
//     return {};
//   } catch (e, stackTrace) {
//     developer.log(
//       'Error fetching application details for Job $jobId: $e',
//       name: 'Firestore/AppDetails Error',
//       stackTrace: stackTrace,
//     );
//     return {};
//   }
// }

// // Logic to fetch all jobs and filter based on the selected status tab
// Future<List<Job>> fetchJobs(
//   String statusFilter,
//   Map<String, String> appliedJobStatuses, {
//   Source source = Source.serverAndCache,
// }) async {
//   try {
//     if (Firebase.apps.isEmpty) {
//       throw Exception('Firebase not initialized—restart app.');
//     }

//     Query query = _firestore.collection('jobs');
//     query = query.orderBy('postedDate', descending: true);
//     // FIX: REMOVED query.limit(100) to fetch all available jobs
//     // query = query.limit(100);

//     final snapshot = await query.get(GetOptions(source: source));

//     developer.log(
//       'Fetched ${snapshot.docs.length} jobs from Firestore (Source: $source)',
//       name: 'Firestore',
//     );

//     // 1. Map all jobs using the application statuses
//     final List<Job> allJobs =
//         snapshot.docs
//             .map(
//               (doc) => Job.fromFirestore(
//                 doc,
//                 appliedJobStatuses: appliedJobStatuses,
//               ),
//             )
//             .toList();

//     // 2. Client-Side Filtering based on Tab (statusFilter)
//     final filterKey = statusFilter.toLowerCase().replaceAll(' ', '_');

//     if (filterKey == 'all_jobs') {
//       return allJobs;
//     }

//     if (filterKey == 'applied') {
//       return allJobs
//           .where((j) => j.isApplied)
//           .toList(); // All jobs with status != 'none'
//     }

//     // Filter by specific status (e.g., 'shortlisted', 'rejected', 'test_assigned', 'interview')
//     return allJobs.where((j) => j.applicationStatus == filterKey).toList();
//   } on FirebaseException catch (e, stackTrace) {
//     developer.log(
//       'Firebase-specific error: ${e.code} - ${e.message}',
//       name: 'Firestore/Jobs Error',
//       error: e,
//       stackTrace: stackTrace,
//     );
//     rethrow;
//   } catch (e, stackTrace) {
//     developer.log(
//       'General Firestore error: ${e.runtimeType} - $e',
//       name: 'Firestore/Jobs Error',
//       stackTrace: stackTrace,
//       error: e,
//     );
//     rethrow;
//   }
// }

// // =========================================================================
// // 4. STUDENT JOB LIST SCREEN (Main Widget)
// // =========================================================================

// class StudentJobListScreen extends StatefulWidget {
//   const StudentJobListScreen({super.key});

//   @override
//   State<StudentJobListScreen> createState() => _StudentJobListScreenState();
// }

// class _StudentJobListScreenState extends State<StudentJobListScreen>
//     with TickerProviderStateMixin {
//   String searchQuery = '';
//   String selectedTab = 'All Jobs';

//   final List<String> _tabs = [
//     'All Jobs',
//     'Applied',
//     'Shortlisted',
//     'Rejected',
//     'Test Assigned',
//     'Interview',
//   ];
//   final List<String> _chips = [
//     'All',
//     'Full-time',
//     'Internship',
//     'Remote',
//     'Entry',
//     'Senior',
//   ];

//   late TabController _tabController;
//   AnimationController? _listAnimationController;

//   final TextEditingController _searchController = TextEditingController();
//   String _currentFilter = 'All Jobs';
//   String _currentChipFilter = 'All';
//   Key _futureBuilderKey = UniqueKey();

//   late Future<Map<String, String>> _appliedJobsFuture;
//   bool _forceServerFetch = true;

//   final String _studentId = _currentStudentId;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: _tabs.length, vsync: this);
//     _tabController.addListener(_handleTabSelection);

//     _appliedJobsFuture = _fetchAppliedJobs(_studentId);
//   }

//   @override
//   void dispose() {
//     _tabController.removeListener(_handleTabSelection);
//     _tabController.dispose();
//     _searchController.dispose();
//     _listAnimationController?.dispose();
//     super.dispose();
//   }

//   void _refreshAppliedJobs() {
//     setState(() {
//       _appliedJobsFuture = _fetchAppliedJobs(_studentId);
//       _forceServerFetch = true;
//       _futureBuilderKey = UniqueKey();
//     });
//   }

//   void _handleTabSelection() {
//     if (!_tabController.indexIsChanging) {
//       setState(() {
//         _currentFilter = _tabs[_tabController.index];
//         selectedTab = _tabs[_tabController.index];
//         _futureBuilderKey = UniqueKey();
//         _forceServerFetch = false;
//       });
//       _listAnimationController?.reset();
//       _listAnimationController?.forward();
//     }
//   }

//   void _handleChipFilter(String chip) {
//     setState(() {
//       _currentChipFilter = chip;
//     });
//   }

//   void _showSnack(String msg, {Color? color, int duration = 3}) {
//     ScaffoldMessenger.of(context)
//       ..hideCurrentSnackBar()
//       ..showSnackBar(
//         SnackBar(
//           content: Text(msg),
//           backgroundColor: color ?? Colors.green,
//           duration: Duration(seconds: duration),
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//   }

//   Widget _buildDetailRow(
//     String label,
//     String value,
//     IconData icon, {
//     Color? color,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 20, color: color ?? Colors.indigo.shade700),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   label.toUpperCase(),
//                   style: TextStyle(
//                     fontSize: 10,
//                     color: Colors.grey.shade600,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 2),
//                 Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 15,
//                     fontWeight: FontWeight.w500,
//                     color: Colors.black87,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
//       child: Text(
//         title,
//         style: const TextStyle(
//           fontSize: 18,
//           fontWeight: FontWeight.bold,
//           color: Colors.black87,
//         ),
//       ),
//     );
//   }

//   Widget _buildMetricCard(
//     IconData icon,
//     String label,
//     String value,
//     Color color,
//     Color bgColor,
//   ) {
//     return Card(
//       color: bgColor,
//       elevation: 0,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Icon(icon, size: 24, color: color),
//             const SizedBox(height: 5),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w900,
//                 color: color,
//               ),
//             ),
//             const SizedBox(height: 2),
//             Text(
//               label,
//               style: TextStyle(
//                 fontSize: 11,
//                 color: color,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _navigateToJobDetails(Job job) {
//     // --- Detail Card Theming Logic ---
//     final statusColorMap = {
//       'active': Colors.green.shade700,
//       'closed': Colors.red.shade700,
//       'filled': Colors.grey.shade700,
//     };
//     final statusBgColorMap = {
//       'active': Colors.green.shade50,
//       'closed': Colors.red.shade50,
//       'filled': Colors.grey.shade50,
//     };
//     final statusIconMap = {
//       'active': Icons.work,
//       'closed': Icons.block,
//       'filled': Icons.check_circle,
//     };

//     final statusKey = job.jobStatus.toLowerCase();
//     final primaryColor = statusColorMap[statusKey] ?? Colors.indigo.shade700;
//     final backgroundColor =
//         statusBgColorMap[statusKey] ?? Colors.indigo.shade50;
//     final statusIcon = statusIconMap[statusKey] ?? Icons.info;

//     showDialog(
//       context: context,
//       builder:
//           (context) => Dialog(
//             insetPadding: const EdgeInsets.symmetric(
//               horizontal: 16,
//               vertical: 40,
//             ),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(25),
//             ),
//             child: Container(
//               height: MediaQuery.of(context).size.height * 0.85,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(25),
//                 color: Colors.white,
//               ),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   // ----------------------------------------------------
//                   // 1. HEADER
//                   // ----------------------------------------------------
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
//                     decoration: BoxDecoration(
//                       color: primaryColor,
//                       borderRadius: const BorderRadius.only(
//                         topLeft: Radius.circular(25),
//                         topRight: Radius.circular(25),
//                       ),
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           job.title,
//                           style: const TextStyle(
//                             fontSize: 22,
//                             fontWeight: FontWeight.w800,
//                             color: Colors.white,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           job.company,
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.white.withOpacity(0.8),
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 10,
//                             vertical: 4,
//                           ),
//                           decoration: BoxDecoration(
//                             color: backgroundColor,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               Icon(statusIcon, size: 16, color: primaryColor),
//                               const SizedBox(width: 5),
//                               Text(
//                                 job.jobStatus.toUpperCase(),
//                                 style: TextStyle(
//                                   fontSize: 12,
//                                   fontWeight: FontWeight.bold,
//                                   color: primaryColor,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 2. KEY METRICS (Colorful Cards - Equal Size)
//                   // ----------------------------------------------------
//                   Padding(
//                     padding: const EdgeInsets.all(16.0),
//                     child: Row(
//                       children: [
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.location_on,
//                             'Location',
//                             job.location,
//                             Colors.orange.shade700,
//                             Colors.orange.shade50,
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.calendar_month,
//                             'Experience',
//                             job.experienceLevel,
//                             Colors.purple.shade700,
//                             Colors.purple.shade50,
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: _buildMetricCard(
//                             Icons.currency_rupee_rounded,
//                             'Salary',
//                             job.salaryRange,
//                             Colors.green.shade700,
//                             Colors.green.shade50,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 3. SCROLLABLE OVERVIEW
//                   // ----------------------------------------------------
//                   Expanded(
//                     child: SingleChildScrollView(
//                       padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
//                       child: ListBody(
//                         children: <Widget>[
//                           // General Info
//                           _buildSectionTitle('Job Overview'),
//                           _buildDetailRow(
//                             'Description',
//                             job.description,
//                             Icons.article_outlined,
//                           ),

//                           const Divider(),

//                           // Student Requirements (New Section)
//                           _buildSectionTitle('Student Requirements'),
//                           _buildDetailRow(
//                             'College/University',
//                             job.requiredCollege,
//                             Icons.school,
//                           ),
//                           _buildDetailRow(
//                             'Min CGPA',
//                             job.requiredCgpa.toString(),
//                             Icons.star,
//                           ),
//                           _buildDetailRow(
//                             'Branch',
//                             job.branch,
//                             Icons.business_sharp,
//                           ),
//                           _buildDetailRow(
//                             'Required Year',
//                             job.requiredYear,
//                             Icons.calendar_today,
//                           ),

//                           const Divider(),

//                           // Logistics
//                           _buildSectionTitle('Job Logistics'),
//                           _buildDetailRow(
//                             'Job Type',
//                             job.jobType.toUpperCase(),
//                             Icons.work,
//                           ),
//                           _buildDetailRow(
//                             'Work Type',
//                             job.workType.toUpperCase(),
//                             Icons.laptop_mac,
//                           ),
//                           _buildDetailRow(
//                             'Duration (Days)',
//                             job.durationDays.toString(),
//                             Icons.timelapse,
//                           ),
//                           _buildDetailRow(
//                             'Posted Date',
//                             _formatDate(job.postedDate),
//                             Icons.date_range,
//                           ),
//                           _buildDetailRow(
//                             'Total Applicants',
//                             job.applicantsCount.toString(),
//                             Icons.people,
//                           ),

//                           const Divider(),

//                           // Skills/Categories (Data fetched and displayed)
//                           _buildSectionTitle('Required Skills'),
//                           Wrap(
//                             spacing: 8,
//                             runSpacing: 8,
//                             children:
//                                 job.requiredSkills
//                                     .map(
//                                       (c) => Chip(
//                                         label: Text(
//                                           c,
//                                           style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.w500,
//                                           ),
//                                         ),
//                                         backgroundColor: Colors.blue.shade100,
//                                       ),
//                                     )
//                                     .toList(),
//                           ),

//                           const SizedBox(height: 30),
//                         ],
//                       ),
//                     ),
//                   ),

//                   // ----------------------------------------------------
//                   // 4. FOOTER Action Button
//                   // ----------------------------------------------------
//                   Padding(
//                     padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
//                     child: ElevatedButton(
//                       onPressed: () => Navigator.of(context).pop(),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.blueGrey.shade800,
//                         foregroundColor: Colors.white,
//                         minimumSize: const Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         elevation: 3,
//                       ),
//                       child: const Text(
//                         'Close Details',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//     );
//   }

//   Future<void> _showApplicationForm(Job job) async {
//     String fullName = '';
//     String phoneNumber = '';
//     File? resumeFile;
//     String fileName = 'No file selected';
//     bool isSubmitting = false;

//     await showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(
//           builder: (context, setStateSB) {
//             return AlertDialog(
//               title: Text('Apply for ${job.title}'),
//               contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
//               content: SingleChildScrollView(
//                 child: ListBody(
//                   children: <Widget>[
//                     Text(
//                       'Enter your details and upload your resume for this role at ${job.company}.',
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Colors.grey.shade600,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // Full Name Field
//                     TextFormField(
//                       decoration: const InputDecoration(
//                         labelText: 'Full Name',
//                         border: OutlineInputBorder(),
//                         prefixIcon: Icon(Icons.person),
//                       ),
//                       enabled: !isSubmitting,
//                       onChanged: (value) => fullName = value,
//                     ),
//                     const SizedBox(height: 15),

//                     // Phone Number Field
//                     TextFormField(
//                       decoration: const InputDecoration(
//                         labelText: 'Phone Number',
//                         border: OutlineInputBorder(),
//                         prefixIcon: Icon(Icons.phone),
//                       ),
//                       keyboardType: TextInputType.phone,
//                       enabled: !isSubmitting,
//                       onChanged: (value) => phoneNumber = value,
//                     ),
//                     const SizedBox(height: 20),

//                     // Resume Upload Button
//                     ElevatedButton.icon(
//                       onPressed:
//                           isSubmitting
//                               ? null
//                               : () async {
//                                 try {
//                                   final result = await FilePicker.platform
//                                       .pickFiles(
//                                         type: FileType.custom,
//                                         allowedExtensions: [
//                                           'pdf',
//                                           'docx',
//                                           'doc',
//                                         ],
//                                       );

//                                   if (result != null &&
//                                       result.files.single.path != null) {
//                                     setStateSB(() {
//                                       resumeFile = File(
//                                         result.files.single.path!,
//                                       );
//                                       fileName = result.files.single.name;
//                                     });
//                                   }
//                                 } catch (e) {
//                                   developer.log('File picker error: $e');
//                                   if (!mounted) return;
//                                   _showSnack(
//                                     'File selection failed: $e',
//                                     color: Colors.red,
//                                   );

//                                   // Fallback mock for resumeFile and fileName if FilePicker fails in web/test environment
//                                   if (kIsWeb ||
//                                       Platform.isWindows ||
//                                       Platform.isLinux) {
//                                     // Use mock file for web/desktop fallback. This is non-ideal but allows submission flow testing.
//                                     setStateSB(() {
//                                       resumeFile = File('mock_resume.pdf');
//                                       fileName = 'mock_resume.pdf (Simulated)';
//                                     });
//                                   }
//                                 }
//                               },
//                       icon: const Icon(Icons.upload_file),
//                       label: const Text('Upload Resume (PDF, DOCX)'),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.indigo,
//                         foregroundColor: Colors.white,
//                         padding: const EdgeInsets.symmetric(vertical: 15),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       'Selected: $fileName',
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors.grey.shade700,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               actions: [
//                 TextButton(
//                   onPressed:
//                       isSubmitting ? null : () => Navigator.of(context).pop(),
//                   child: const Text('Cancel'),
//                 ),
//                 ElevatedButton(
//                   onPressed:
//                       isSubmitting
//                           ? null
//                           : () async {
//                             if (fullName.isEmpty ||
//                                 phoneNumber.isEmpty ||
//                                 resumeFile == null) {
//                               ScaffoldMessenger.of(context).showSnackBar(
//                                 const SnackBar(
//                                   content: Text(
//                                     'Please fill in all fields and upload your resume.',
//                                   ),
//                                 ),
//                               );
//                               return;
//                             }

//                             setStateSB(() {
//                               isSubmitting = true;
//                             });

//                             await _performApplication(
//                               job,
//                               fullName,
//                               phoneNumber,
//                               resumeFile!,
//                             );

//                             // Check mounted state before dismissing dialog
//                             if (!mounted) return;
//                             Navigator.of(context).pop();
//                           },
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.green,
//                   ),
//                   child:
//                       isSubmitting
//                           ? const SizedBox(
//                             height: 20,
//                             width: 20,
//                             child: CircularProgressIndicator(
//                               strokeWidth: 2,
//                               color: Colors.white,
//                             ),
//                           )
//                           : const Text('Submit Application'),
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   Future<void> _performApplication(
//     Job job,
//     String fullName,
//     String phoneNumber,
//     File resumeFile,
//   ) async {
//     const String studentId = _currentStudentId;

//     // Show loading indicator
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             const CircularProgressIndicator(color: Colors.white),
//             const SizedBox(width: 15),
//             Text('Submitting application for ${job.title}...'),
//           ],
//         ),
//         duration: const Duration(seconds: 10),
//         backgroundColor: Colors.blueGrey,
//       ),
//     );

//     try {
//       // --- MOCK FIREBASE STORAGE UPLOAD ---
//       await Future.delayed(const Duration(seconds: 2));
//       final String mockResumeUrl =
//           "gs://educourse-becce.appspot.com/resumes/${studentId}/${job.id}.pdf";
//       // ------------------------------------

//       // 1. Write application record to Firestore
//       await _firestore.collection('job_applications').add({
//         'jobId': job.id,
//         'companyId': job.companyId,
//         'studentId': studentId,
//         'studentName': fullName,
//         'studentPhone': phoneNumber,
//         'resumeUrl': mockResumeUrl,
//         'appliedAt': Timestamp.now(),
//         'status': 'submitted', // Initial status
//       });

//       developer.log(
//         'Application complete for ${job.title}',
//         name: 'Application',
//       );

//       if (!mounted) return;

//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Successfully applied for ${job.title}! Check the "Applied" tab.',
//           ),
//           backgroundColor: Colors.green.shade700,
//         ),
//       );
//     } on FirebaseException catch (e) {
//       developer.log(
//         'Application failed: ${e.code}',
//         name: 'Application Error',
//         error: e,
//       );

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Application failed: ${e.message}'),
//           backgroundColor: Colors.red.shade700,
//         ),
//       );
//     } catch (e) {
//       developer.log(
//         'File/Unknown error: $e',
//         name: 'Application Error',
//         error: e,
//       );

//       if (!mounted) return;
//       ScaffoldMessenger.of(context).hideCurrentSnackBar();
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Application failed due to an unknown error.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//     _refreshAppliedJobs(); // Refresh the list after a successful (or failed) operation
//   }

//   // Job-specific enrollment handler (Apply/View App Details - HR view)
//   void _handleApply(Job job) {
//     // This is the core method called by the Apply button in JobCard (if job.isApplied is false)
//     if (job.jobStatus.toLowerCase() != 'active') {
//       _showSnack(
//         'Job status is ${job.jobStatus.toLowerCase()}',
//         color: Colors.orange,
//       );
//       return;
//     }

//     _showApplicationForm(job);
//   }

//   // Method to navigate to details (used by JobCard's onViewDetails)

//   @override
//   Widget build(BuildContext context) {
//     final source = _forceServerFetch ? Source.server : Source.serverAndCache;

//     // FIX: Define local references to methods for the ListView.builder to capture
//     final _handleApplyCallback = _handleApply;
//     final _navigateToJobDetailsCallback = _navigateToJobDetails;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         actions: [
//           IconButton(
//             onPressed: _refreshAppliedJobs,
//             icon: const Icon(Icons.refresh),
//             tooltip: 'Force Refresh (Bypass Cache)',
//           ),
//         ],
//         leading: IconButton(
//           onPressed: () => Navigator.of(context).pop(),
//           icon: const Icon(Icons.arrow_back),
//         ),
//         title: const Text('Job', style: TextStyle(fontWeight: FontWeight.bold)),
//         backgroundColor: Color(0xFF163968),
//         foregroundColor: const Color.fromARGB(255, 246, 245, 245),
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           isScrollable: true, // Set to true to handle longer tab names
//           labelColor: const Color.fromARGB(255, 250, 250, 251),
//           unselectedLabelColor: const Color.fromARGB(255, 152, 151, 151),
//           indicatorColor: const Color.fromARGB(255, 248, 248, 250),
//           tabs: _tabs.map((name) => Tab(text: name)).toList(),
//         ),
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: TextField(
//               controller: _searchController,
//               onChanged: (value) {
//                 setState(() => searchQuery = value);
//               },
//               decoration: InputDecoration(
//                 hintText: 'Search title, company, or location...',
//                 prefixIcon: const Icon(Icons.search, color: Colors.grey),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.grey.shade100,
//                 contentPadding: const EdgeInsets.symmetric(
//                   vertical: 10,
//                   horizontal: 16,
//                 ),
//               ),
//             ),
//           ),

//           // Filter Chips
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             child: Row(
//               children:
//                   _chips
//                       .map(
//                         (chip) => Padding(
//                           padding: const EdgeInsets.only(right: 8.0),
//                           child: ChoiceChip(
//                             label: Text(chip),
//                             selected: _currentChipFilter == chip,
//                             onSelected: (selected) {
//                               if (selected) _handleChipFilter(chip);
//                             },
//                             selectedColor: Colors.indigo.shade50,
//                             backgroundColor: Colors.grey.shade100,
//                             side: BorderSide(
//                               color:
//                                   _currentChipFilter == chip
//                                       ? Colors.indigo.shade300
//                                       : Colors.grey.shade300,
//                             ),
//                             labelStyle: TextStyle(
//                               color:
//                                   _currentChipFilter == chip
//                                       ? Colors.indigo.shade800
//                                       : Colors.black87,
//                               fontWeight: FontWeight.w500,
//                             ),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                         ),
//                       )
//                       .toList(),
//             ),
//           ),

//           const SizedBox(height: 16),

//           // Job List View
//           Expanded(
//             child: FutureBuilder<Map<String, String>>(
//               future: _appliedJobsFuture,
//               builder: (context, appliedSnapshot) {
//                 if (appliedSnapshot.connectionState ==
//                     ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 final Map<String, String> appliedJobStatuses =
//                     appliedSnapshot.data ?? {};

//                 return FutureBuilder<List<Job>>(
//                   key: _futureBuilderKey,
//                   future: fetchJobs(
//                     _currentFilter,
//                     appliedJobStatuses,
//                     source: source,
//                   ),
//                   builder: (context, jobSnapshot) {
//                     if (jobSnapshot.connectionState ==
//                         ConnectionState.waiting) {
//                       return const Center(child: CircularProgressIndicator());
//                     }

//                     if (jobSnapshot.hasError) {
//                       String errorMsg =
//                           'Error loading jobs: ${jobSnapshot.error}';
//                       // Check for index error specifically
//                       if (errorMsg.contains('failed-precondition') ||
//                           errorMsg.contains('The query requires an index')) {
//                         return const Center(
//                           child: Text(
//                             'Firebase Index Error. Check console to create index.',
//                             style: TextStyle(color: Colors.red),
//                           ),
//                         );
//                       }
//                       return Center(
//                         child: Text(
//                           'Error: ${jobSnapshot.error}',
//                           style: const TextStyle(color: Colors.red),
//                         ),
//                       );
//                     }

//                     final List<Job> allJobs = jobSnapshot.data ?? [];

//                     // In-memory search filtering
//                     final filteredList =
//                         allJobs.where((job) {
//                           final query = _searchController.text.toLowerCase();
//                           final matchesSearch =
//                               job.title.toLowerCase().contains(query) ||
//                               job.company.toLowerCase().contains(query) ||
//                               job.location.toLowerCase().contains(query);
//                           return matchesSearch;
//                         }).toList();

//                     if (filteredList.isEmpty) {
//                       return Center(
//                         child: Text(
//                           'No jobs found matching filters in "${_currentFilter}".',
//                         ),
//                       );
//                     }

//                     return ListView.builder(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16.0,
//                         vertical: 8.0,
//                       ),
//                       itemCount: filteredList.length,
//                       itemBuilder: (context, index) {
//                         return JobCard(
//                           job: filteredList[index],
//                           onApply: _handleApplyCallback,
//                           onViewDetails: _navigateToJobDetailsCallback,
//                           // PASS THE STUDENT ID
//                           studentId: _studentId,
//                           // PASS THE REFRESH CALLBACK
//                           onRefresh: _refreshAppliedJobs,
//                         );
//                       },
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // =========================================================================
// // 5. JOB CARD WIDGET
// // =========================================================================

// class JobCard extends StatelessWidget {
//   final Job job;
//   final Function(Job) onApply;
//   final Function(Job) onViewDetails;
//   final String studentId; // NEW
//   final VoidCallback onRefresh; // NEW

//   const JobCard({
//     super.key,
//     required this.job,
//     required this.onApply,
//     required this.onViewDetails,
//     required this.studentId, // NEW
//     required this.onRefresh, // NEW
//   });

//   Widget _buildInfoPill(String text, IconData icon, Color color) {
//     return Row(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Icon(icon, size: 14, color: color),
//         const SizedBox(width: 4),
//         Text(text, style: TextStyle(fontSize: 13, color: color)),
//       ],
//     );
//   }

//   Widget _buildTag(
//     String text,
//     Color bgColor,
//     Color textColor, {
//     bool isOutline = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(8),
//         border: isOutline ? Border.all(color: textColor, width: 1) : null,
//       ),
//       child: Text(
//         text.toUpperCase(),
//         style: TextStyle(
//           fontSize: 10,
//           fontWeight: FontWeight.w700,
//           color: textColor,
//         ),
//       ),
//     );
//   }

//   Map<String, dynamic> _getStatusVisuals(String status) {
//     switch (status) {
//       case 'shortlisted':
//         return {
//           'text': 'SHORTLISTED',
//           'bgColor': Colors.teal.shade50,
//           'fgColor': Colors.teal.shade700,
//           'borderColor': Colors.teal.shade300,
//           'icon': Icons.star,
//         };
//       case 'rejected':
//         return {
//           'text': 'REJECTED',
//           'bgColor': Colors.red.shade50,
//           'fgColor': Colors.red.shade700,
//           'borderColor': Colors.red.shade300,
//           'icon': Icons.close,
//         };
//       case 'submitted':
//         return {
//           'text': 'APPLIED',
//           'bgColor': Colors.blue.shade50,
//           'fgColor': Colors.blue.shade700,
//           'borderColor': Colors.blue.shade300,
//           'icon': Icons.check,
//         };
//       case 'test_assigned':
//         return {
//           'text': 'TAKE TEST',
//           'bgColor': Colors.purple.shade600,
//           'fgColor': Colors.white,
//           'borderColor': Colors.purple.shade800,
//           'icon': Icons.play_arrow,
//         };
//       case 'interview':
//         return {
//           'text': 'INTERVIEW SCHEDULED',
//           'bgColor': Colors.orange.shade600,
//           'fgColor': Colors.white,
//           'borderColor': Colors.orange.shade800,
//           'icon': Icons.calendar_month,
//         };
//       default: // Not applied or status unknown
//         return {
//           'text': 'APPLY NOW',
//           'bgColor': Colors.indigo.shade600,
//           'fgColor': Colors.white,
//           'borderColor': Colors.transparent,
//           'icon': Icons.send,
//         };
//     }
//   }

//   Widget _buildApplicationButton({
//     required String text,
//     required IconData icon,
//     required Color bgColor,
//     required Color fgColor,
//     required Color borderColor,
//     required VoidCallback onPressed,
//     bool isPrimary = false,
//   }) {
//     // If the job is applied for (status != 'none'), the button shows the status and handles the click action
//     if (job.isApplied) {
//       final visuals = _getStatusVisuals(job.applicationStatus);

//       return ElevatedButton.icon(
//         onPressed: onPressed,
//         label: Text(
//           visuals['text'] as String,
//           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
//         ),
//         icon: Icon(visuals['icon'] as IconData, size: 16),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: visuals['bgColor'] as Color,
//           foregroundColor: visuals['fgColor'] as Color,
//           elevation: 0,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//             side: BorderSide(color: visuals['borderColor'] as Color, width: 1),
//           ),
//         ),
//       );
//     }

//     // If job is open and not applied for, show 'Apply Now'
//     if (job.jobStatus.toLowerCase() == 'active') {
//       return ElevatedButton.icon(
//         onPressed: onPressed,
//         label: Text(
//           text,
//           style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
//         ),
//         icon: Icon(icon, size: 16),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: bgColor,
//           foregroundColor: fgColor,
//           elevation: isPrimary ? 5 : 0,
//           padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//             side: BorderSide(color: borderColor, width: 1),
//           ),
//         ),
//       );
//     }

//     // Default fallback (Closed/Filled Job that was never applied to)
//     return _buildTag(
//       job.jobStatus.toUpperCase(),
//       Colors.red.shade100,
//       Colors.red.shade800,
//     );
//   }

//   // NEW: Widget to display interview details (uses FutureBuilder)
//   Widget _buildInterviewDetails(BuildContext context) {
//     return FutureBuilder<Map<String, dynamic>>(
//       future: _fetchApplicationDetails(job.id, studentId),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return const Padding(
//             padding: EdgeInsets.only(top: 8.0),
//             child: LinearProgressIndicator(),
//           );
//         }

//         final data = snapshot.data;
//         final interviewLink = data?['interviewLink'] as String?;
//         final interviewTimestamp = data?['interviewDateTime'] as Timestamp?;

//         if (interviewLink == null || interviewTimestamp == null) {
//           return Padding(
//             padding: const EdgeInsets.only(top: 10.0),
//             child: Text(
//               'Interview scheduled, details pending. Check back soon.',
//               style: TextStyle(
//                 fontSize: 13,
//                 color: Colors.orange.shade700,
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//           );
//         }

//         final interviewDateTime = interviewTimestamp.toDate();

//         // --- LAUNCH URL FUNCTIONALITY ---
//         void launchMeetingLink() async {
//           final uri = Uri.tryParse(interviewLink);
//           if (uri == null) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               const SnackBar(
//                 content: Text('Invalid meeting link provided.'),
//                 backgroundColor: Colors.red,
//               ),
//             );
//             return;
//           }
//           if (await canLaunchUrl(uri)) {
//             // Open link in external application (browser/Zoom app)
//             await launchUrl(uri, mode: LaunchMode.externalApplication);
//           } else {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text('your meeting link is: $interviewLink'),
//                 backgroundColor: const Color.fromARGB(255, 9, 172, 4),
//               ),
//             );
//           }
//         }
//         // --- END LAUNCH URL FUNCTIONALITY ---

//         return Container(
//           margin: const EdgeInsets.only(top: 16),
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: Colors.orange.shade50,
//             borderRadius: BorderRadius.circular(10),
//             border: Border.all(color: Colors.orange.shade200),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'INTERVIEW SCHEDULE:',
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.orange.shade800,
//                 ),
//               ),
//               const SizedBox(height: 6),
//               Row(
//                 children: [
//                   Icon(
//                     Icons.calendar_today,
//                     size: 16,
//                     color: Colors.orange.shade700,
//                   ),
//                   const SizedBox(width: 8),
//                   Text(
//                     _formatDateTime(interviewDateTime),
//                     style: TextStyle(
//                       fontSize: 14,
//                       fontWeight: FontWeight.w600,
//                       color: Colors.orange.shade800,
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 8),
//               // --- CLICKABLE LINK IMPLEMENTATION ---
//               InkWell(
//                 onTap: launchMeetingLink,
//                 child: Row(
//                   children: [
//                     Icon(Icons.link, size: 16, color: Colors.blue.shade700),
//                     const SizedBox(width: 8),
//                     Expanded(
//                       child: Text(
//                         'Join Meeting Link', // Clear clickable text
//                         style: TextStyle(
//                           fontSize: 14,
//                           color: Colors.blue.shade700,
//                           decoration: TextDecoration.underline,
//                           fontWeight: FontWeight.w600, // Emphasize the action
//                         ),
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ),
//                     Icon(
//                       Icons.open_in_new,
//                       color: Colors.blue.shade700,
//                       size: 14,
//                     ),
//                   ],
//                 ),
//               ),
//               // --- END CLICKABLE LINK IMPLEMENTATION ---
//             ],
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final postedDateString = _formatDate(job.postedDate);

//     // CRITICAL LOGIC: Controls the one-time test behavior.
//     VoidCallback onButtonPress;

//     if (job.applicationStatus == 'test_assigned') {
//       onButtonPress = () {
//         // Launch the AptitudeTestScreen
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (ctx) => AptitudeTestScreen(
//                   applicantName: job.title,
//                   docId:
//                       job.id, // Using Job ID as a proxy for the application doc ID
//                 ),
//           ),
//           // Refresh the list when the test screen is popped (after submission/cancellation)
//         ).then((_) => onRefresh());
//       };
//     } else if (job.isApplied) {
//       // For all other applied statuses ('submitted', 'shortlisted', 'rejected', 'interview')
//       onButtonPress = () => onViewDetails(job);
//     } else {
//       // Logic for applying for the job (status == 'none')
//       onButtonPress = () => onApply(job);
//     }

//     // Determine the primary button using the established logic
//     final Widget primaryButton = _buildApplicationButton(
//       text: 'Apply Now',
//       icon: Icons.send,
//       bgColor: Colors.indigo.shade600,
//       fgColor: Colors.white,
//       borderColor: Colors.transparent,
//       onPressed: onButtonPress, // Pass the context-safe action
//       isPrimary: true,
//     );

//     return Card(
//       margin: const EdgeInsets.only(bottom: 16.0),
//       color: Colors.white,
//       elevation: 5,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
//       child: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // 1. Top Section: Icon, Title, Company Name
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Job Icon
//                 Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                     color: Colors.teal.shade100,
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Icon(
//                     Icons.work,
//                     size: 30,
//                     color: Colors.teal.shade600,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 // Title & Company
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         job.title,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                       Text(
//                         job.company,
//                         style: TextStyle(
//                           fontSize: 13,
//                           color: Colors.grey.shade600,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             const Divider(height: 24),

//             // 2. Middle Section: Salary, Status, and Core Details
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Left side: Salary
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.currency_rupee_outlined,
//                       size: 20,
//                       color: Color.fromARGB(255, 53, 133, 55),
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       job.salaryRange,
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.green.shade700,
//                       ),
//                     ),
//                   ],
//                 ),
//                 // Right side: Active Status Tag
//                 _buildTag(
//                   job.jobStatus.toUpperCase(),
//                   Colors.green.shade100,
//                   Colors.red.shade700,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 12),

//             // 3. Info Row 1: Location & Date
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // Location
//                 _buildInfoPill(
//                   job.location,
//                   Icons.location_on,
//                   Colors.grey.shade600,
//                 ),
//                 // Posted Date
//                 _buildInfoPill(
//                   'Posted: $postedDateString',
//                   Icons.calendar_today,
//                   Colors.grey.shade600,
//                 ),
//               ],
//             ),

//             const SizedBox(height: 8),

//             // 4. Info Row 2: Job Type & Experience Level
//             Wrap(
//               spacing: 8,
//               runSpacing: 8,
//               children: [
//                 _buildTag(
//                   job.jobType,
//                   Colors.blue.shade100,
//                   Colors.blue.shade800,
//                 ),
//                 _buildTag(
//                   job.experienceLevel,
//                   Colors.purple.shade100,
//                   Colors.purple.shade800,
//                 ),
//               ],
//             ),

//             // NEW: Conditional Interview Details Card
//             if (job.applicationStatus == 'interview')
//               _buildInterviewDetails(context),

//             const SizedBox(height: 20),

//             // 5. BOTTOM ACTION BAR: Apply Button + View Details Icon
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 // *This is the large Apply/Status Button*
//                 Expanded(child: SizedBox(height: 48, child: primaryButton)),
//                 const SizedBox(width: 10),
//                 // *This is the small View Details Icon Button*
//                 SizedBox(
//                   height: 48,
//                   width: 48,
//                   child: OutlinedButton(
//                     onPressed:
//                         () => onViewDetails(job), // Calls the details screen
//                     style: OutlinedButton.styleFrom(
//                       padding: EdgeInsets.zero,
//                       side: BorderSide(color: Colors.grey.shade300),
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       foregroundColor: Colors.indigo.shade700,
//                     ),
//                     child: const Icon(Icons.visibility),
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

// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import 'dart:async'; // Required for Timer

// ====================================================================
// GLOBAL HELPER FUNCTIONS
// ====================================================================

DateTime parseDate(dynamic data) {
  if (data is Timestamp) return data.toDate();
  if (data is String) return DateTime.tryParse(data) ?? DateTime(1970);
  return DateTime(1970);
}

String? _safeStringCast(dynamic data, {String? defaultValue}) {
  if (data == null) return defaultValue;
  if (data is List && data.isNotEmpty) {
    return data.map((e) => e.toString()).join(', ');
  }
  return data.toString();
}

List<String> parseStringList(dynamic data) {
  if (data == null) return [];
  if (data is List) {
    return data.map((e) => e.toString()).toList();
  }
  return [data.toString()];
}

String _formatDate(DateTime date) {
  return DateFormat('MMM dd, yyyy').format(date);
}

String _formatDateTime(DateTime date) {
  return DateFormat('MMM dd, h:mm a').format(date);
}

String toTitleCase(String text) {
  if (text.isEmpty) return text;
  return text
      .split('_')
      .map(
        (word) =>
            word.isEmpty
                ? ''
                : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
      )
      .join(' ');
}

// Global variable to hold the current student's UID (Mocked for now)
const String _currentStudentId = "current_student_uid_12345";

// ====================================================================
// APTITUDE TEST DATA (15 Questions)
// ====================================================================
const List<Map<String, dynamic>> aptitudeTestQuestions = [
  // --- Quantitative Aptitude (5 Questions) ---
  {
    'question':
        'If 6 men can complete a work in 10 days, how many days will 15 men take to complete the same work?',
    'options': ['4 days', '5 days', '3 days', '6 days'],
    'correct_index': 0,
  },
  {
    'question': 'What is the sum of the first 20 odd natural numbers?',
    'options': ['400', '210', '420', '390'],
    'correct_index': 0,
  },
  {
    'question':
        'A train 150m long is running at a speed of 60 km/hr. How long does it take to pass a pole?',
    'options': ['8 seconds', '9 seconds', '10 seconds', '12 seconds'],
    'correct_index': 1,
  },
  {
    'question': 'Find the odd one out: 3, 5, 7, 9, 11, 13.',
    'options': ['5', '7', '9', '13'],
    'correct_index': 2,
  },
  {
    'question':
        'A product is sold for ₹1200 at a profit of 20%. What was the cost price?',
    'options': ['₹1000', '₹960', '₹1100', '₹1080'],
    'correct_index': 0,
  },

  // --- Logical Reasoning (5 Questions) ---
  {
    'question':
        'Which word does NOT belong with the others: Index, Glossary, Chapter, Book',
    'options': ['Index', 'Glossary', 'Chapter', 'Book'],
    'correct_index': 3,
  },
  {
    'question':
        'Look at this series: 2, 6, 18, 54, ... What number should come next?',
    'options': ['108', '162', '175', '216'],
    'correct_index': 1,
  },
  {
    'question':
        'If "APPLE" is coded as 255125 (A=1, B=2...), what is the code for "GRAPE"?',
    'options': ['718165', '718165', '7181165', '718165'],
    'correct_index': 0,
  },
  {
    'question': 'SCD, TEF, UGH, ___, WKL. What comes next?',
    'options': ['CMN', 'VIJ', 'IJT', 'XYZ'],
    'correct_index': 1,
  },
  {
    'question':
        'Pointing to a woman, a man said, "She is the only daughter of the mother of my mother." Who is the woman to the man?',
    'options': ['Sister', 'Mother', 'Aunt', 'Cousin'],
    'correct_index': 2,
  },

  // --- Verbal Ability (5 Questions) ---
  {
    'question':
        'Choose the word most nearly **opposite** in meaning to **PERILOUS**.',
    'options': ['Hazardous', 'Safe', 'Risky', 'Difficult'],
    'correct_index': 1,
  },
  {
    'question':
        'Select the pair that expresses a similar relationship: **PETAL : FLOWER**',
    'options': [
      'Salt : Pepper',
      'Engine : Car',
      'Tire : Bicycle',
      'Base : Ball',
    ],
    'correct_index': 1,
  },
  {
    'question':
        'Fill in the blank: The committee’s decision was _______ by the board.',
    'options': ['ratified', 'denied', 'delayed', 'intervened'],
    'correct_index': 0,
  },
  {
    'question': 'Identify the correctly spelled word.',
    'options': ['Maintanence', 'Maintinance', 'Maintenance', 'Maintenence'],
    'correct_index': 2,
  },
  {
    'question':
        'Choose the part of the sentence that has an error: Despite of (A) / working hard (B) / he failed (C) / in the exam (D).',
    'options': ['(A)', '(B)', '(C)', '(D)'],
    'correct_index': 0,
  },
];

// ====================================================================
// APTITUDE TEST SCREEN (Fully functional quiz implementation)
// ====================================================================

class AptitudeTestScreen extends StatefulWidget {
  final String applicantName;
  final String docId;

  const AptitudeTestScreen({
    super.key,
    required this.applicantName,
    required this.docId,
  });

  @override
  State<AptitudeTestScreen> createState() => _AptitudeTestScreenState();
}

class _AptitudeTestScreenState extends State<AptitudeTestScreen> {
  // Map to store user responses: {questionIndex: selectedOptionIndex}
  final Map<int, int> _userResponses = {};
  int _currentQuestionIndex = 0;
  bool _testCompleted = false;
  bool _isSubmitting = false;

  // --- TIMER LOGIC VARIABLES ---
  final int _testDurationMinutes = 10; // 10 minutes for the test
  late Timer _timer;
  late int _secondsRemaining;

  @override
  void initState() {
    super.initState();
    // Initialize responses map
    for (int i = 0; i < aptitudeTestQuestions.length; i++) {
      _userResponses[i] = -1; // -1 means un-answered
    }

    _secondsRemaining = _testDurationMinutes * 60;
    _startTimer(); // Start the timer when the screen loads
  }

  @override
  void dispose() {
    _timer.cancel(); // CRITICAL: Stop the timer when the widget is removed
    super.dispose();
  }

  // Helper to format remaining time
  String _formatDuration(int totalSeconds) {
    final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _testCompleted || _isSubmitting) {
        timer.cancel();
        return;
      }
      setState(() {
        if (_secondsRemaining > 0) {
          _secondsRemaining--;
        } else {
          timer.cancel();
          // Auto-submit test when time is up
          _submitTest(isTimeUp: true);
        }
      });
    });
  }

  void _selectAnswer(int optionIndex) {
    if (_isSubmitting) return;
    setState(() {
      _userResponses[_currentQuestionIndex] = optionIndex;
    });
  }

  // Next Button Logic
  void _nextQuestion() {
    if (_currentQuestionIndex < aptitudeTestQuestions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
      });
    }
  }

  // Previous Button Logic
  void _previousQuestion() {
    if (_currentQuestionIndex > 0) {
      setState(() {
        _currentQuestionIndex--;
      });
    }
  }

  int _calculateScore() {
    int score = 0;
    for (int i = 0; i < aptitudeTestQuestions.length; i++) {
      if (_userResponses[i] == aptitudeTestQuestions[i]['correct_index']) {
        score++;
      }
    }
    return score;
  }

  // Submit Button/Timer Expiration Logic
  void _submitTest({bool isTimeUp = false}) async {
    // If submission is already running or complete, exit
    if (_testCompleted || _isSubmitting) return;

    // Set state to submitting and cancel timer
    _timer.cancel();
    setState(() {
      _isSubmitting = true;
    });

    // Show loading feedback
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isTimeUp ? "Time expired. Submitting test..." : "Submitting test...",
        ),
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.blueGrey,
        behavior: SnackBarBehavior.floating,
      ),
    );

    final score = _calculateScore();
    final totalQuestions = aptitudeTestQuestions.length;
    final passThreshold = totalQuestions * 0.7; // Example: 70% required
    final passed = score >= passThreshold;

    // Determine the next status based on results
    final newStatus = passed ? 'interview' : 'rejected';

    try {
      // Update the application document using the provided docId
      await FirebaseFirestore.instance
          .collection('job_applications')
          .doc(widget.docId)
          .update({
            'status': newStatus,
            'aptitudeTestScore': score,
            'aptitudeTestTotal': totalQuestions,
            'aptitudeTestPassed': passed,
            'testSubmittedAt': FieldValue.serverTimestamp(),
            'submissionType': isTimeUp ? 'time_up' : 'manual',
          });

      if (!mounted) return;

      setState(() {
        _testCompleted = true;
      });
      // Show success message that persists slightly longer
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Test submitted. Score: $score/$totalQuestions. Status updated to ${toTitleCase(newStatus)}.",
          ),
          duration: const Duration(seconds: 5),
          backgroundColor: passed ? Colors.green : Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      developer.log(
        'Error submitting test results: $e',
        name: 'Test Submission Error',
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Failed to record test results. Check Firestore access.',
          ),
          backgroundColor: Colors.red,
        ),
      );
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isLastMinute = _secondsRemaining <= 60;
    // Timer display color scheme
    final Color timerBgColor =
        isLastMinute ? Colors.red.shade900 : Theme.of(context).primaryColor;
    final Color timerFgColor = isLastMinute ? Colors.white : Colors.white;

    if (_testCompleted) {
      final score = _calculateScore();
      final total = aptitudeTestQuestions.length;
      final passed = score >= (total * 0.7);

      return Scaffold(
        appBar: AppBar(
          title: const Text('Test Results'),
          backgroundColor: passed ? Colors.green : Colors.red,
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  passed ? Icons.check_circle_outline : Icons.cancel_outlined,
                  size: 100,
                  color: passed ? Colors.green : Colors.red,
                ),
                const SizedBox(height: 20),
                Text(
                  passed
                      ? 'Test Passed Successfully!'
                      : 'Test Failed - Below Threshold',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: passed ? Colors.green.shade800 : Colors.red.shade800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Your Score: $score / $total',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 5),
                Text(
                  'Next Status: ${toTitleCase(passed ? 'interview' : 'rejected')}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.list),
                  label: const Text('Return to Job List'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final currentQuestion = aptitudeTestQuestions[_currentQuestionIndex];
    final selectedOption = _userResponses[_currentQuestionIndex];

    return WillPopScope(
      onWillPop:
          () async => false, // Prevent physical back button use during test
      child: Scaffold(
        appBar: AppBar(
          title: Text('${widget.applicantName} Aptitude Test'),
          automaticallyImplyLeading: false, // Prevent navigation away
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: timerBgColor,
                    border: Border.all(color: Colors.white),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.timer, color: timerFgColor),
                      const SizedBox(width: 4),
                      Text(
                        _formatDuration(_secondsRemaining),
                        style: TextStyle(
                          color: timerFgColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress Indicator (Question Number Display)
              LinearProgressIndicator(
                value:
                    (_currentQuestionIndex + 1) / aptitudeTestQuestions.length,
                backgroundColor: Colors.grey[300],
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${aptitudeTestQuestions.length}',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const Divider(height: 20),

              // Question Text
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    currentQuestion['question'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Options List
              Expanded(
                child: ListView.builder(
                  itemCount: currentQuestion['options'].length,
                  itemBuilder: (context, optionIndex) {
                    final optionText = currentQuestion['options'][optionIndex];
                    final isSelected =
                        _userResponses[_currentQuestionIndex] == optionIndex;

                    return Card(
                      elevation: isSelected ? 4 : 1,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        tileColor:
                            isSelected
                                ? Theme.of(
                                  context,
                                ).primaryColor.withOpacity(0.1)
                                : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color:
                                isSelected
                                    ? Theme.of(context).primaryColor
                                    : Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),
                        title: Text(optionText),
                        leading: Radio<int>(
                          value: optionIndex,
                          groupValue: _userResponses[_currentQuestionIndex],
                          onChanged: (int? value) {
                            if (value != null) {
                              _selectAnswer(value);
                            }
                          },
                        ),
                        onTap: () => _selectAnswer(optionIndex),
                      ),
                    );
                  },
                ),
              ),

              // Navigation Buttons (Previous, Next, Submit)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      // Previous button logic
                      onPressed:
                          _currentQuestionIndex > 0 && !_isSubmitting
                              ? _previousQuestion
                              : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    ),

                    if (_currentQuestionIndex <
                        aptitudeTestQuestions.length - 1)
                      // Next button logic
                      ElevatedButton.icon(
                        onPressed:
                            selectedOption != -1 && !_isSubmitting
                                ? _nextQuestion
                                : null,
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Next'),
                      )
                    else
                      // Submit button logic (Visible only on the last question)
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                        ),
                        // Submit logic runs only if an option is selected and not already submitting
                        onPressed:
                            selectedOption != -1 && !_isSubmitting
                                ? _submitTest
                                : null,
                        icon:
                            _isSubmitting
                                ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Icon(Icons.done_all),
                        label: Text(
                          _isSubmitting ? 'Submitting...' : 'Submit Test',
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =========================================================================
// 2. DATA MODELS (Job Model)
// =========================================================================

class Job {
  final String id;
  final String title;
  final String company;
  final String companyId;
  final String description;
  final String location;
  final String jobType;
  final String experienceLevel;
  final String salaryRange;
  final List<String> requiredSkills;
  final DateTime postedDate;

  final bool isFeatured;

  final String
  applicationStatus; // submitted, shortlisted, rejected, test_assigned, interview, none
  final String jobStatus;

  final int applicantsCount;
  final String branch;
  final double requiredCgpa;
  final String requiredCollege;
  final int durationDays;
  final String workType;
  final String requiredYear;

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.companyId,
    required this.description,
    required this.location,
    required this.jobType,
    required this.experienceLevel,
    required this.salaryRange,
    required this.requiredSkills,
    required this.postedDate,
    this.isFeatured = false,
    required this.applicationStatus,
    required this.jobStatus,
    this.applicantsCount = 0,
    required this.branch,
    required this.requiredCgpa,
    required this.requiredCollege,
    required this.durationDays,
    required this.workType,
    required this.requiredYear,
  });

  bool get isApplied => applicationStatus != 'none';

  factory Job.fromFirestore(
    DocumentSnapshot doc, {
    Map<String, String>? appliedJobStatuses,
  }) {
    final json = doc.data() as Map<String, dynamic>;

    String parseSalaryRange(Map<String, dynamic> data) {
      final min =
          (data['minSalary'] as String?)?.isNotEmpty == true
              ? double.tryParse(data['minSalary'] as String)
              : null;
      final max =
          (data['maxSalary'] as String?)?.isNotEmpty == true
              ? double.tryParse(data['maxSalary'] as String)
              : null;

      if (min != null && max != null) {
        return '${min.toInt()} - ${max.toInt()}';
      } else if (min != null) {
        return 'From ${min.toInt()}';
      }
      return 'Salary Disclosed';
    }

    final String currentStatus = appliedJobStatuses?[doc.id] ?? 'none';

    return Job(
      id: doc.id,
      title: _safeStringCast(json['title'], defaultValue: 'Untitled Job')!,
      company:
          _safeStringCast(
            json['company'] ?? 'Confidential',
            defaultValue: 'Confidential',
          )!,
      companyId: _safeStringCast(json['companyId'], defaultValue: 'N/A')!,
      description:
          _safeStringCast(
            json['description'],
            defaultValue: 'No description provided.',
          )!,
      location:
          _safeStringCast(
            json['location'] ?? 'Remote',
            defaultValue: 'Remote',
          )!,
      jobType: _safeStringCast(json['workType'], defaultValue: 'Full-time')!,
      experienceLevel:
          _safeStringCast(json['experienceLevel'], defaultValue: 'Entry')!,
      salaryRange: parseSalaryRange(json),
      requiredSkills: parseStringList(json['skills'] ?? json['requiredSkills']),
      postedDate: parseDate(json['postedDate']),
      isFeatured: json['isFeatured'] as bool? ?? false,
      applicationStatus: currentStatus,
      jobStatus: _safeStringCast(json['status'], defaultValue: 'active')!,
      applicantsCount: json['applicants'] as int? ?? 0,
      branch: _safeStringCast(json['branch'], defaultValue: 'General')!,
      requiredCgpa: (json['cgpa'] as num?)?.toDouble() ?? 0.0,
      requiredCollege: _safeStringCast(json['college'], defaultValue: 'N/A')!,
      durationDays: (json['duration'] as num?)?.toInt() ?? 0,
      workType: _safeStringCast(json['workType'], defaultValue: 'Hybrid')!,
      requiredYear: _safeStringCast(json['year'], defaultValue: 'N/A')!,
    );
  }
}

// =========================================================================
// 3. FIREBASE SERVICE IMPLEMENTATION (Live data fetch)
// =========================================================================

final FirebaseFirestore _firestore = FirebaseFirestore.instance;

Future<Map<String, String>> _fetchAppliedJobs(String studentId) async {
  try {
    final snapshot = await _firestore
        .collection('job_applications')
        .where('studentId', isEqualTo: studentId)
        .get(const GetOptions(source: Source.serverAndCache));

    developer.log(
      'Fetched ${snapshot.docs.length} applied job records for Student ID: $studentId',
      name: 'Firestore/Applied',
    );

    return Map.fromEntries(
      snapshot.docs
          .where(
            (doc) =>
                doc.data()['jobId'] is String && doc.data()['status'] is String,
          )
          .map(
            (doc) => MapEntry(
              doc.data()['jobId'] as String,
              doc.data()['status'] as String,
            ),
          ),
    );
  } catch (e, stackTrace) {
    developer.log(
      'Error fetching applied jobs: $e',
      name: 'Firestore/Applied Error',
      stackTrace: stackTrace,
    );
    return {};
  }
}

// Fetch details of a specific application based on Job ID and Student ID
Future<Map<String, dynamic>> _fetchApplicationDetails(
  String jobId,
  String studentId,
) async {
  try {
    final snapshot = await _firestore
        .collection('job_applications')
        .where('jobId', isEqualTo: jobId)
        .where('studentId', isEqualTo: studentId)
        .limit(1)
        .get(const GetOptions(source: Source.serverAndCache));

    if (snapshot.docs.isNotEmpty) {
      final data = snapshot.docs.first.data() as Map<String, dynamic>;
      data['applicationDocId'] = snapshot.docs.first.id;
      return data;
    }
    return {};
  } catch (e, stackTrace) {
    developer.log(
      'Error fetching application details for Job $jobId: $e',
      name: 'Firestore/AppDetails Error',
      stackTrace: stackTrace,
    );
    return {};
  }
}

Future<List<Job>> fetchJobs(
  String statusFilter,
  Map<String, String> appliedJobStatuses, {
  Source source = Source.serverAndCache,
}) async {
  try {
    if (Firebase.apps.isEmpty) {
      throw Exception('Firebase not initialized—restart app.');
    }

    Query query = _firestore.collection('jobs');
    query = query.orderBy('postedDate', descending: true);

    final snapshot = await query.get(GetOptions(source: source));

    developer.log(
      'Fetched ${snapshot.docs.length} jobs from Firestore (Source: $source)',
      name: 'Firestore',
    );

    // 1. Map all jobs using the application statuses
    final List<Job> allJobs =
        snapshot.docs
            .map(
              (doc) => Job.fromFirestore(
                doc,
                appliedJobStatuses: appliedJobStatuses,
              ),
            )
            .toList();

    // 2. Client-Side Filtering based on Tab (statusFilter)
    final filterKey = statusFilter.toLowerCase().replaceAll(' ', '_');

    if (filterKey == 'all_jobs') {
      return allJobs;
    }

    if (filterKey == 'applied') {
      return allJobs.where((j) => j.isApplied).toList();
    }

    // Filter by specific status (e.g., 'shortlisted', 'rejected', 'test_assigned', 'interview')
    return allJobs.where((j) => j.applicationStatus == filterKey).toList();
  } on FirebaseException catch (e, stackTrace) {
    developer.log(
      'Firebase-specific error: ${e.code} - ${e.message}',
      name: 'Firestore/Jobs Error',
      error: e,
      stackTrace: stackTrace,
    );
    rethrow;
  } catch (e, stackTrace) {
    developer.log(
      'General Firestore error: ${e.runtimeType} - $e',
      name: 'Firestore/Jobs Error',
      stackTrace: stackTrace,
      error: e,
    );
    rethrow;
  }
}

// =========================================================================
// 4. STUDENT JOB LIST SCREEN (Main Widget)
// =========================================================================

class StudentJobListScreen extends StatefulWidget {
  const StudentJobListScreen({super.key});

  @override
  State<StudentJobListScreen> createState() => _StudentJobListScreenState();
}

class _StudentJobListScreenState extends State<StudentJobListScreen>
    with TickerProviderStateMixin {
  String searchQuery = '';
  String selectedTab = 'All Jobs';

  final List<String> _tabs = [
    'All Jobs',
    'Applied',
    'Shortlisted',
    'Rejected',
    'Test Assigned',
    'Interview',
  ];
  final List<String> _chips = [
    'All',
    'Full-time',
    'Internship',
    'Remote',
    'Entry',
    'Senior',
  ];

  late TabController _tabController;
  AnimationController? _listAnimationController;

  final TextEditingController _searchController = TextEditingController();
  String _currentFilter = 'All Jobs';
  String _currentChipFilter = 'All';
  Key _futureBuilderKey = UniqueKey();

  late Future<Map<String, String>> _appliedJobsFuture;
  bool _forceServerFetch = true;

  final String _studentId = _currentStudentId;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(_handleTabSelection);

    _appliedJobsFuture = _fetchAppliedJobs(_studentId);
  }

  @override
  void dispose() {
    _tabController.removeListener(_handleTabSelection);
    _tabController.dispose();
    _searchController.dispose();
    _listAnimationController?.dispose();
    super.dispose();
  }

  void _refreshAppliedJobs() {
    setState(() {
      _appliedJobsFuture = _fetchAppliedJobs(_studentId);
      _forceServerFetch = true;
      _futureBuilderKey = UniqueKey();
    });
  }

  void _handleTabSelection() {
    if (!_tabController.indexIsChanging) {
      setState(() {
        _currentFilter = _tabs[_tabController.index];
        selectedTab = _tabs[_tabController.index];
        _futureBuilderKey = UniqueKey();
        _forceServerFetch = false;
      });
      _listAnimationController?.reset();
      _listAnimationController?.forward();
    }
  }

  void _handleChipFilter(String chip) {
    setState(() {
      _currentChipFilter = chip;
    });
  }

  void _showSnack(String msg, {Color? color, int duration = 3}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          backgroundColor: color ?? Colors.green,
          duration: Duration(seconds: duration),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  Widget _buildDetailRow(
    String label,
    String value,
    IconData icon, {
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: color ?? Colors.indigo.shade700),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade600,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildMetricCard(
    IconData icon,
    String label,
    String value,
    Color color,
    Color bgColor,
  ) {
    return Card(
      color: bgColor,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 24, color: color),
            const SizedBox(height: 5),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToJobDetails(Job job) {
    // --- Detail Card Theming Logic ---
    final statusColorMap = {
      'active': Colors.green.shade700,
      'closed': Colors.red.shade700,
      'filled': Colors.grey.shade700,
    };
    final statusBgColorMap = {
      'active': Colors.green.shade50,
      'closed': Colors.red.shade50,
      'filled': Colors.grey.shade50,
    };
    final statusIconMap = {
      'active': Icons.work,
      'closed': Icons.block,
      'filled': Icons.check_circle,
    };

    final statusKey = job.jobStatus.toLowerCase();
    final primaryColor = statusColorMap[statusKey] ?? Colors.indigo.shade700;
    final backgroundColor =
        statusBgColorMap[statusKey] ?? Colors.indigo.shade50;
    final statusIcon = statusIconMap[statusKey] ?? Icons.info;

    showDialog(
      context: context,
      builder:
          (context) => Dialog(
            insetPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 40,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),
            child: Container(
              height: MediaQuery.of(context).size.height * 0.85,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.white,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // ----------------------------------------------------
                  // 1. HEADER
                  // ----------------------------------------------------
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 25, 20, 25),
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(25),
                        topRight: Radius.circular(25),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          job.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          job.company,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(statusIcon, size: 16, color: primaryColor),
                              const SizedBox(width: 5),
                              Text(
                                job.jobStatus.toUpperCase(),
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ----------------------------------------------------
                  // 2. KEY METRICS (Colorful Cards - Equal Size)
                  // ----------------------------------------------------
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildMetricCard(
                            Icons.location_on,
                            'Location',
                            job.location,
                            Colors.orange.shade700,
                            Colors.orange.shade50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildMetricCard(
                            Icons.calendar_month,
                            'Experience',
                            job.experienceLevel,
                            Colors.purple.shade700,
                            Colors.purple.shade50,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _buildMetricCard(
                            Icons.currency_rupee_rounded,
                            'Salary',
                            job.salaryRange,
                            Colors.green.shade700,
                            Colors.green.shade50,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // ----------------------------------------------------
                  // 3. SCROLLABLE OVERVIEW
                  // ----------------------------------------------------
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                      child: ListBody(
                        children: <Widget>[
                          // General Info
                          _buildSectionTitle('Job Overview'),
                          _buildDetailRow(
                            'Description',
                            job.description,
                            Icons.article_outlined,
                          ),

                          const Divider(),

                          // Student Requirements (New Section)
                          _buildSectionTitle('Student Requirements'),
                          _buildDetailRow(
                            'College/University',
                            job.requiredCollege,
                            Icons.school,
                          ),
                          _buildDetailRow(
                            'Min CGPA',
                            job.requiredCgpa.toString(),
                            Icons.star,
                          ),
                          _buildDetailRow(
                            'Branch',
                            job.branch,
                            Icons.business_sharp,
                          ),
                          _buildDetailRow(
                            'Required Year',
                            job.requiredYear,
                            Icons.calendar_today,
                          ),

                          const Divider(),

                          // Logistics
                          _buildSectionTitle('Job Logistics'),
                          _buildDetailRow(
                            'Job Type',
                            job.jobType.toUpperCase(),
                            Icons.work,
                          ),
                          _buildDetailRow(
                            'Work Type',
                            job.workType.toUpperCase(),
                            Icons.laptop_mac,
                          ),
                          _buildDetailRow(
                            'Duration (Days)',
                            job.durationDays.toString(),
                            Icons.timelapse,
                          ),
                          _buildDetailRow(
                            'Posted Date',
                            _formatDate(job.postedDate),
                            Icons.date_range,
                          ),
                          _buildDetailRow(
                            'Total Applicants',
                            job.applicantsCount.toString(),
                            Icons.people,
                          ),

                          const Divider(),

                          // Skills/Categories (Data fetched and displayed)
                          _buildSectionTitle('Required Skills'),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children:
                                job.requiredSkills
                                    .map(
                                      (c) => Chip(
                                        label: Text(
                                          c,
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        backgroundColor: Colors.blue.shade100,
                                      ),
                                    )
                                    .toList(),
                          ),

                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                  ),

                  // ----------------------------------------------------
                  // 4. FOOTER Action Button
                  // ----------------------------------------------------
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                    child: ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey.shade800,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        'Close Details',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  Future<void> _showApplicationForm(Job job) async {
    String fullName = '';
    String phoneNumber = '';
    File? resumeFile;
    String fileName = 'No file selected';
    bool isSubmitting = false;

    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateSB) {
            return AlertDialog(
              title: Text('Apply for ${job.title}'),
              contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              content: SingleChildScrollView(
                child: ListBody(
                  children: <Widget>[
                    Text(
                      'Enter your details and upload your resume for this role at ${job.company}.',
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Full Name Field
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Full Name',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      enabled: !isSubmitting,
                      onChanged: (value) => fullName = value,
                    ),
                    const SizedBox(height: 15),

                    // Phone Number Field
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: 'Phone Number',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.phone),
                      ),
                      keyboardType: TextInputType.phone,
                      enabled: !isSubmitting,
                      onChanged: (value) => phoneNumber = value,
                    ),
                    const SizedBox(height: 20),

                    // Resume Upload Button
                    ElevatedButton.icon(
                      onPressed:
                          isSubmitting
                              ? null
                              : () async {
                                try {
                                  final result = await FilePicker.platform
                                      .pickFiles(
                                        type: FileType.custom,
                                        allowedExtensions: [
                                          'pdf',
                                          'docx',
                                          'doc',
                                        ],
                                      );

                                  if (result != null &&
                                      result.files.single.path != null) {
                                    setStateSB(() {
                                      resumeFile = File(
                                        result.files.single.path!,
                                      );
                                      fileName = result.files.single.name;
                                    });
                                  }
                                } catch (e) {
                                  developer.log('File picker error: $e');
                                  if (!mounted) return;
                                  _showSnack(
                                    'File selection failed: $e',
                                    color: Colors.red,
                                  );

                                  // Fallback mock for resumeFile and fileName if FilePicker fails in web/test environment
                                  if (kIsWeb ||
                                      Platform.isWindows ||
                                      Platform.isLinux) {
                                    // Use mock file for web/desktop fallback. This is non-ideal but allows submission flow testing.
                                    setStateSB(() {
                                      resumeFile = File('mock_resume.pdf');
                                      fileName = 'mock_resume.pdf (Simulated)';
                                    });
                                  }
                                }
                              },
                      icon: const Icon(Icons.upload_file),
                      label: const Text('Upload Resume (PDF, DOCX)'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Selected: $fileName',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed:
                      isSubmitting ? null : () => Navigator.of(context).pop(),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed:
                      isSubmitting
                          ? null
                          : () async {
                            if (fullName.isEmpty ||
                                phoneNumber.isEmpty ||
                                resumeFile == null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Please fill in all fields and upload your resume.',
                                  ),
                                ),
                              );
                              return;
                            }

                            setStateSB(() {
                              isSubmitting = true;
                            });

                            await _performApplication(
                              job,
                              fullName,
                              phoneNumber,
                              resumeFile!,
                            );

                            // Check mounted state before dismissing dialog
                            if (!mounted) return;
                            Navigator.of(context).pop();
                          },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                  child:
                      isSubmitting
                          ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : const Text('Submit Application'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _performApplication(
    Job job,
    String fullName,
    String phoneNumber,
    File resumeFile,
  ) async {
    const String studentId = _currentStudentId;

    // Show loading indicator
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const CircularProgressIndicator(color: Colors.white),
            const SizedBox(width: 15),
            Text('Submitting application for ${job.title}...'),
          ],
        ),
        duration: const Duration(seconds: 10),
        backgroundColor: Colors.blueGrey,
      ),
    );

    try {
      // --- MOCK FIREBASE STORAGE UPLOAD ---
      await Future.delayed(const Duration(seconds: 2));
      final String mockResumeUrl =
          "gs://educourse-becce.appspot.com/resumes/${studentId}/${job.id}.pdf";
      // ------------------------------------

      // 1. Write application record to Firestore
      await _firestore.collection('job_applications').add({
        'jobId': job.id,
        'companyId': job.companyId,
        'studentId': studentId,
        'studentName': fullName,
        'studentPhone': phoneNumber,
        'resumeUrl': mockResumeUrl,
        'appliedAt': Timestamp.now(),
        'status': 'submitted', // Initial status
      });

      developer.log(
        'Application complete for ${job.title}',
        name: 'Application',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Successfully applied for ${job.title}! Check the "Applied" tab.',
          ),
          backgroundColor: Colors.green.shade700,
        ),
      );
    } on FirebaseException catch (e) {
      developer.log(
        'Application failed: ${e.code}',
        name: 'Application Error',
        error: e,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Application failed: ${e.message}'),
          backgroundColor: Colors.red.shade700,
        ),
      );
    } catch (e) {
      developer.log(
        'File/Unknown error: $e',
        name: 'Application Error',
        error: e,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Application failed due to an unknown error.'),
          backgroundColor: Colors.red,
        ),
      );
    }
    _refreshAppliedJobs(); // Refresh the list after a successful (or failed) operation
  }

  // Job-specific enrollment handler (Apply/View App Details - HR view)
  void _handleApply(Job job) {
    if (job.jobStatus.toLowerCase() != 'active') {
      _showSnack(
        'Job status is ${job.jobStatus.toLowerCase()}',
        color: Colors.orange,
      );
      return;
    }

    _showApplicationForm(job);
  }

  // Method to navigate to details (used by JobCard's onViewDetails)

  @override
  Widget build(BuildContext context) {
    final source = _forceServerFetch ? Source.server : Source.serverAndCache;

    final _handleApplyCallback = _handleApply;
    final _navigateToJobDetailsCallback = _navigateToJobDetails;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: _refreshAppliedJobs,
            icon: const Icon(Icons.refresh),
            tooltip: 'Force Refresh (Bypass Cache)',
          ),
        ],
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: const Text('Job', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF163968),
        foregroundColor: const Color.fromARGB(255, 246, 245, 245),
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: const Color.fromARGB(255, 250, 250, 251),
          unselectedLabelColor: const Color.fromARGB(255, 152, 151, 151),
          indicatorColor: const Color.fromARGB(255, 248, 248, 250),
          tabs: _tabs.map((name) => Tab(text: name)).toList(),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              onChanged: (value) {
                setState(() => searchQuery = value);
              },
              decoration: InputDecoration(
                hintText: 'Search title, company, or location...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey.shade100,
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 10,
                  horizontal: 16,
                ),
              ),
            ),
          ),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children:
                  _chips
                      .map(
                        (chip) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(chip),
                            selected: _currentChipFilter == chip,
                            onSelected: (selected) {
                              if (selected) _handleChipFilter(chip);
                            },
                            selectedColor: Colors.indigo.shade50,
                            backgroundColor: Colors.grey.shade100,
                            side: BorderSide(
                              color:
                                  _currentChipFilter == chip
                                      ? Colors.indigo.shade300
                                      : Colors.grey.shade300,
                            ),
                            labelStyle: TextStyle(
                              color:
                                  _currentChipFilter == chip
                                      ? Colors.indigo.shade800
                                      : Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      )
                      .toList(),
            ),
          ),

          const SizedBox(height: 16),

          // Job List View
          Expanded(
            child: FutureBuilder<Map<String, String>>(
              future: _appliedJobsFuture,
              builder: (context, appliedSnapshot) {
                if (appliedSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final Map<String, String> appliedJobStatuses =
                    appliedSnapshot.data ?? {};

                return FutureBuilder<List<Job>>(
                  key: _futureBuilderKey,
                  future: fetchJobs(
                    _currentFilter,
                    appliedJobStatuses,
                    source: source,
                  ),
                  builder: (context, jobSnapshot) {
                    if (jobSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (jobSnapshot.hasError) {
                      String errorMsg =
                          'Error loading jobs: ${jobSnapshot.error}';
                      if (errorMsg.contains('failed-precondition') ||
                          errorMsg.contains('The query requires an index')) {
                        return const Center(
                          child: Text(
                            'Firebase Index Error. Check console to create index.',
                            style: TextStyle(color: Colors.red),
                          ),
                        );
                      }
                      return Center(
                        child: Text(
                          'Error: ${jobSnapshot.error}',
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    final List<Job> allJobs = jobSnapshot.data ?? [];

                    // In-memory search filtering
                    final filteredList =
                        allJobs.where((job) {
                          final query = _searchController.text.toLowerCase();
                          final matchesSearch =
                              job.title.toLowerCase().contains(query) ||
                              job.company.toLowerCase().contains(query) ||
                              job.location.toLowerCase().contains(query);
                          return matchesSearch;
                        }).toList();

                    if (filteredList.isEmpty) {
                      return Center(
                        child: Text(
                          'No jobs found matching filters in "${_currentFilter}".',
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16.0,
                        vertical: 8.0,
                      ),
                      itemCount: filteredList.length,
                      itemBuilder: (context, index) {
                        return JobCard(
                          job: filteredList[index],
                          onApply: _handleApplyCallback,
                          onViewDetails: _navigateToJobDetailsCallback,
                          studentId: _studentId,
                          onRefresh: _refreshAppliedJobs,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// 5. JOB CARD WIDGET
// =========================================================================

class JobCard extends StatelessWidget {
  final Job job;
  final Function(Job) onApply;
  final Function(Job) onViewDetails;
  final String studentId;
  final VoidCallback onRefresh;

  const JobCard({
    super.key,
    required this.job,
    required this.onApply,
    required this.onViewDetails,
    required this.studentId,
    required this.onRefresh,
  });

  Widget _buildInfoPill(String text, IconData icon, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(text, style: TextStyle(fontSize: 13, color: color)),
      ],
    );
  }

  Widget _buildTag(
    String text,
    Color bgColor,
    Color textColor, {
    bool isOutline = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
        border: isOutline ? Border.all(color: textColor, width: 1) : null,
      ),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: textColor,
        ),
      ),
    );
  }

  Map<String, dynamic> _getStatusVisuals(String status) {
    switch (status) {
      case 'shortlisted':
        return {
          'text': 'SHORTLISTED',
          'bgColor': Colors.teal.shade50,
          'fgColor': Colors.teal.shade700,
          'borderColor': Colors.teal.shade300,
          'icon': Icons.star,
        };
      case 'rejected':
        return {
          'text': 'REJECTED',
          'bgColor': Colors.red.shade50,
          'fgColor': Colors.red.shade700,
          'borderColor': Colors.red.shade300,
          'icon': Icons.close,
        };
      case 'submitted':
        return {
          'text': 'APPLIED',
          'bgColor': Colors.blue.shade50,
          'fgColor': Colors.blue.shade700,
          'borderColor': Colors.blue.shade300,
          'icon': Icons.check,
        };
      case 'test_assigned':
        return {
          'text': 'TAKE TEST',
          'bgColor': Colors.purple.shade600,
          'fgColor': Colors.white,
          'borderColor': Colors.purple.shade800,
          'icon': Icons.play_arrow,
        };
      case 'interview':
        return {
          'text': 'INTERVIEW SCHEDULED',
          'bgColor': Colors.orange.shade600,
          'fgColor': Colors.white,
          'borderColor': Colors.orange.shade800,
          'icon': Icons.calendar_month,
        };
      default: // Not applied or status unknown
        return {
          'text': 'APPLY NOW',
          'bgColor': Colors.indigo.shade600,
          'fgColor': Colors.white,
          'borderColor': Colors.transparent,
          'icon': Icons.send,
        };
    }
  }

  Widget _buildApplicationButton({
    required String text,
    required IconData icon,
    required Color bgColor,
    required Color fgColor,
    required Color borderColor,
    required VoidCallback onPressed,
    bool isPrimary = false,
  }) {
    if (job.isApplied) {
      final visuals = _getStatusVisuals(job.applicationStatus);

      return ElevatedButton.icon(
        onPressed: onPressed,
        label: Text(
          visuals['text'] as String,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        icon: Icon(visuals['icon'] as IconData, size: 16),
        style: ElevatedButton.styleFrom(
          backgroundColor: visuals['bgColor'] as Color,
          foregroundColor: visuals['fgColor'] as Color,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: visuals['borderColor'] as Color, width: 1),
          ),
        ),
      );
    }

    if (job.jobStatus.toLowerCase() == 'active') {
      return ElevatedButton.icon(
        onPressed: onPressed,
        label: Text(
          text,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        icon: Icon(icon, size: 16),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: fgColor,
          elevation: isPrimary ? 5 : 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: borderColor, width: 1),
          ),
        ),
      );
    }

    return _buildTag(
      job.jobStatus.toUpperCase(),
      Colors.red.shade100,
      Colors.red.shade800,
    );
  }

  Widget _buildApplicationStatusDetails(BuildContext context) {
    if (job.applicationStatus != 'interview' &&
        job.applicationStatus != 'test_assigned') {
      return const SizedBox.shrink();
    }

    return FutureBuilder<Map<String, dynamic>>(
      future: _fetchApplicationDetails(job.id, studentId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: LinearProgressIndicator(),
          );
        }

        final data = snapshot.data ?? {};
        final applicationDocId = data['applicationDocId'] as String?;

        // --- INTERVIEW DETAILS ---
        if (job.applicationStatus == 'interview') {
          final interviewLink = data['interviewLink'] as String?;
          final interviewTimestamp = data['interviewDateTime'] as Timestamp?;

          if (interviewLink == null || interviewTimestamp == null) {
            return Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                'Interview scheduled, details pending. Check back soon.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.orange.shade700,
                  fontStyle: FontStyle.italic,
                ),
              ),
            );
          }

          final interviewDateTime = interviewTimestamp.toDate();

          void launchMeetingLink() async {
            final uri = Uri.tryParse(interviewLink);
            if (uri == null || !await canLaunchUrl(uri)) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Meeting link: $interviewLink'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
              return;
            }
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          }

          return Container(
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.orange.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'INTERVIEW SCHEDULE:',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade800,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.calendar_today,
                      size: 16,
                      color: Colors.orange.shade700,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _formatDateTime(interviewDateTime),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.orange.shade800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                InkWell(
                  onTap: launchMeetingLink,
                  child: Row(
                    children: [
                      Icon(Icons.link, size: 16, color: Colors.blue.shade700),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Join Meeting Link',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.blue.shade700,
                            decoration: TextDecoration.underline,
                            fontWeight: FontWeight.w600,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(
                        Icons.open_in_new,
                        color: Colors.blue.shade700,
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        }

        // --- TEST ASSIGNED DETAILS ---
        if (job.applicationStatus == 'test_assigned') {
          final testId = data['aptitudeTestId'] as String?;
          final testAssignedAt = data['testAssignedAt'] as Timestamp?;
          final aptitudeTestScore = data['aptitudeTestScore'] as int?;

          // If score exists, test is complete, show results summary instead of start button
          if (aptitudeTestScore != null) {
            final passed = data['aptitudeTestPassed'] as bool? ?? false;
            final scoreText =
                '${aptitudeTestScore}/${data['aptitudeTestTotal']}';
            final statusText = passed ? 'Passed' : 'Failed';
            final statusColor =
                passed ? Colors.green.shade700 : Colors.red.shade700;

            return Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: statusColor.withOpacity(0.5)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(Icons.military_tech, size: 20, color: statusColor),
                      const SizedBox(width: 8),
                      Text(
                        'TEST COMPLETE: $statusText',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: statusColor,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Score: $scoreText',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: statusColor,
                    ),
                  ),
                ],
              ),
            );
          }

          if (testId == null || testAssignedAt == null) {
            return Padding(
              padding: const EdgeInsets.only(top: 10.0),
              child: Text(
                'Test assigned, awaiting details from HR.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.purple.shade700,
                  fontStyle: FontStyle.italic,
                ),
              ),
            );
          }

          final assignedDate = _formatDateTime(testAssignedAt.toDate());
          final isExternalLink = testId.startsWith('http');

          void launchTest() async {
            if (isExternalLink) {
              final uri = Uri.tryParse(testId);
              if (uri == null || !await canLaunchUrl(uri)) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('External Test Link: $testId'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
                return;
              }
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            } else if (applicationDocId != null) {
              // Launch the internal test screen using the actual application document ID
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (ctx) => AptitudeTestScreen(
                        applicantName: job.title,
                        docId: applicationDocId,
                      ),
                ),
              );
              onRefresh(); // Refresh the parent list when test screen is popped
            }
          }

          return Container(
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.purple.shade50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.purple.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TEST ASSIGNED:',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade800,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(
                      Icons.assignment,
                      size: 16,
                      color: Colors.purple.shade700,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Assigned on $assignedDate',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Colors.purple.shade800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: launchTest,
                    icon: Icon(
                      isExternalLink ? Icons.open_in_new : Icons.play_arrow,
                      size: 16,
                    ),
                    label: Text(
                      isExternalLink
                          ? 'Open External Test Link'
                          : 'Start Internal Aptitude Test',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purple.shade600,
                      foregroundColor: Colors.white,
                      elevation: 3,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final postedDateString = _formatDate(job.postedDate);

    VoidCallback onButtonPress;

    if (job.applicationStatus == 'test_assigned') {
      // Logic handled in _buildApplicationStatusDetails
      onButtonPress = () => onViewDetails(job);
    } else if (job.isApplied) {
      onButtonPress = () => onViewDetails(job);
    } else {
      onButtonPress = () => onApply(job);
    }

    final Widget primaryButton = _buildApplicationButton(
      text: 'Apply Now',
      icon: Icons.send,
      bgColor: Colors.indigo.shade600,
      fgColor: Colors.white,
      borderColor: Colors.transparent,
      onPressed: onButtonPress,
      isPrimary: true,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      color: Colors.white,
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Top Section: Icon, Title, Company Name
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Job Icon
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.teal.shade100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.work,
                    size: 30,
                    color: Colors.teal.shade600,
                  ),
                ),
                const SizedBox(width: 12),
                // Title & Company
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        job.company,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 24),

            // 2. Middle Section: Salary, Status, and Core Details
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side: Salary
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.currency_rupee_outlined,
                      size: 20,
                      color: Color.fromARGB(255, 53, 133, 55),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      job.salaryRange,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.green.shade700,
                      ),
                    ),
                  ],
                ),
                // Right side: Active Status Tag
                _buildTag(
                  job.jobStatus.toUpperCase(),
                  Colors.green.shade100,
                  Colors.red.shade700,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 3. Info Row 1: Location & Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Location
                _buildInfoPill(
                  job.location,
                  Icons.location_on,
                  Colors.grey.shade600,
                ),
                // Posted Date
                _buildInfoPill(
                  'Posted: $postedDateString',
                  Icons.calendar_today,
                  Colors.grey.shade600,
                ),
              ],
            ),

            const SizedBox(height: 8),

            // 4. Info Row 2: Job Type & Experience Level
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildTag(
                  job.jobType,
                  Colors.blue.shade100,
                  Colors.blue.shade800,
                ),
                _buildTag(
                  job.experienceLevel,
                  Colors.purple.shade100,
                  Colors.purple.shade800,
                ),
              ],
            ),

            // NEW: Conditional Application Details Card (Test/Interview)
            _buildApplicationStatusDetails(context),

            const SizedBox(height: 20),

            // 5. BOTTOM ACTION BAR: Apply Button + View Details Icon
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // *This is the large Apply/Status Button*
                Expanded(child: SizedBox(height: 48, child: primaryButton)),
                const SizedBox(width: 10),
                // *This is the small View Details Icon Button*
                SizedBox(
                  height: 48,
                  width: 48,
                  child: OutlinedButton(
                    onPressed:
                        () => onViewDetails(job), // Calls the details screen
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      side: BorderSide(color: Colors.grey.shade300),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      foregroundColor: Colors.indigo.shade700,
                    ),
                    child: const Icon(Icons.visibility),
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
