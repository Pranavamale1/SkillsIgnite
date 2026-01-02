// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// // Note: SfPdfViewer.network is used in the original code,
// // but the import package is external and cannot be guaranteed to work outside the original project.
// // We will keep the original import structure for consistency.
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:url_launcher/url_launcher.dart';

// // Assuming this class is defined elsewhere in the user's project
// // For this single-file solution, we must comment out the external imports
// // that are not part of the standard Flutter/Firebase packages.
// // import 'package:educourse/company/company_login/views/screens/applicants/aptitude_test.dart';
// class AptitudeTestScreen extends StatelessWidget {
//   final String applicantName;
//   final String docId;
//   const AptitudeTestScreen({super.key, required this.applicantName, required this.docId});
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Aptitude Test for $applicantName')),
//       body: const Center(child: Text('Mock Aptitude Test Screen')),
//     );
//   }
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // Firebase initialization must be done before runApp in the entry point.
//   await Firebase.initializeApp();
//   runApp(const ApplicantsApp());
// }

// // ------------------------------------------------------------------
// // --- START: Interview Simulator Data Models and Screen (from Canvas)
// // ------------------------------------------------------------------

// // Enum to define the different types of questions
// enum QuestionType { mcq, code, text }
// // Enum to define the different steps in the interview flow
// enum InterviewStep { welcome, interview, review, completed }

// class Option {
//   final String label;
//   final String value;
//   Option({required this.label, required this.value});
// }

// class Question {
//   final String id;
//   final QuestionType type;
//   final String text;
//   final List<Option> options;
//   final int? maxlength;
//   final bool required;

//   Question({
//     required this.id,
//     required this.type,
//     required this.text,
//     this.options = const [],
//     this.maxlength,
//     required this.required,
//   });
// }

// // Global State / Questions Data for the Interview
// final List<Question> interviewQuestions = [
//   Question(
//     id: 'q1',
//     type: QuestionType.mcq,
//     text: 'Which of the following is NOT a fundamental principle of object-oriented programming (OOP)?',
//     options: [
//       Option(label: 'A. Encapsulation', value: 'encapsulation'),
//       Option(label: 'B. Inheritance', value: 'inheritance'),
//       Option(label: 'C. Polymorphism', value: 'polymorphism'),
//       Option(label: 'D. Recursion', value: 'recursion'), // Correct for the question
//     ],
//     required: true,
//   ),
//   Question(
//     id: 'q2',
//     type: QuestionType.code,
//     text: 'Write a Dart function called `reverseString` that takes a string as input and returns the string reversed. Write your complete, commented code below.',
//     required: true,
//   ),
//   Question(
//     id: 'q3',
//     type: QuestionType.text,
//     text: 'Describe a complex technical challenge you faced and how you successfully resolved it. (Max 500 characters)',
//     maxlength: 500,
//     required: true,
//   ),
//   Question(
//     id: 'q4',
//     type: QuestionType.mcq,
//     text: 'In web development, what does the acronym "CORS" stand for?',
//     options: [
//       Option(label: 'A. Client-Origin Resource Sharing', value: 'client_origin'),
//       Option(label: 'B. Cross-Origin Request Scripting', value: 'request_scripting'),
//       Option(label: 'C. Cross-Origin Resource Sharing', value: 'resource_sharing'), // Correct
//       Option(label: 'D. Content-Ordering Response System', value: 'content_ordering'),
//     ],
//     required: true,
//   )
// ];

// // --- Interview Screen (Stateful Widget) ---

// class InterviewScreen extends StatefulWidget {
//   final String applicantName; // Added to pass applicant context
//   const InterviewScreen({super.key, required this.applicantName});

//   @override
//   State<InterviewScreen> createState() => _InterviewScreenState();
// }

// class _InterviewScreenState extends State<InterviewScreen> {
//   InterviewStep currentStep = InterviewStep.welcome;
//   int currentQuestionIndex = 0;
//   Map<String, String> answers = {};
//   DateTime? startTime;
//   DateTime? endTime;

//   // Utility to format Duration into HH:MM:SS
//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//     String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//     String twoDigitHours = twoDigits(duration.inHours);
//     return "${twoDigitHours}h ${twoDigitMinutes}m ${twoDigitSeconds}s";
//   }

//   void startInterview() {
//     setState(() {
//       startTime = DateTime.now();
//       currentStep = InterviewStep.interview;
//       currentQuestionIndex = 0;
//     });
//   }

//   void handleAnswerChange(String questionId, String value) {
//     setState(() {
//       answers[questionId] = value;
//     });
//   }

//   void nextQuestion() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     if (currentQ.required && (answers[currentQ.id] ?? '').trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please provide an answer before proceeding.'), backgroundColor: Colors.red),
//       );
//       return;
//     }

//     if (currentQuestionIndex < interviewQuestions.length - 1) {
//       setState(() {
//         currentQuestionIndex++;
//       });
//     } else {
//       setState(() {
//         endTime = DateTime.now();
//         currentStep = InterviewStep.review;
//       });
//     }
//   }

//   void submitInterview() {
//     setState(() {
//       currentStep = InterviewStep.completed;
//     });
//     // Optionally: Automatically navigate back to the applicant list after submission
//     Future.delayed(const Duration(seconds: 3), () {
//       if(mounted) Navigator.pop(context);
//     });
//   }

//   // --- Screen Builders (Truncated for brevity, focusing on interview logic) ---

//   Widget _buildWelcomeScreen() {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               // Display applicant name
//               'Interview Simulation for ${widget.applicantName}',
//               style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.w800,
//                   color: Colors.indigo),
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'This assessment simulates the initial screening interview for the applicant. Start the test when ready.',
//               style: TextStyle(fontSize: 16, color: Colors.black54),
//             ),
//             const SizedBox(height: 32),
//             Center(
//               child: ElevatedButton(
//                 onPressed: startInterview,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.indigo.shade600,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   elevation: 5,
//                 ),
//                 child: const Text('Start Interview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildQuestionInput(Question q) {
//     switch (q.type) {
//       case QuestionType.mcq:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             ...q.options.map((option) {
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 8.0),
//                 child: RadioListTile<String>(
//                   title: Text(option.label, style: const TextStyle(fontSize: 16)),
//                   value: option.value,
//                   groupValue: answers[q.id],
//                   onChanged: (value) => handleAnswerChange(q.id, value!),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//                   tileColor: answers[q.id] == option.value ? Colors.indigo.shade50 : Colors.grey.shade50,
//                   activeColor: Colors.indigo,
//                   contentPadding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
//                 ),
//               );
//             }).toList(),
//           ],
//         );

//       case QuestionType.code:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             Container(
//               decoration: BoxDecoration(
//                 color: const Color(0xFF1E1E1E), // Dark background for code editor (VS Code style)
//                 borderRadius: BorderRadius.circular(8.0),
//                 border: Border.all(color: Colors.grey.shade800),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: TextField(
//                   onChanged: (value) => handleAnswerChange(q.id, value),
//                   maxLines: 10,
//                   minLines: 10,
//                   keyboardType: TextInputType.multiline,
//                   controller: TextEditingController(text: answers[q.id]),
//                   style: const TextStyle(
//                       color: Color(0xFFD4D4D4), // Light text color
//                       fontFamily: 'Consolas', // Monospaced font
//                       fontSize: 14),
//                   decoration: const InputDecoration(
//                     hintText: '// Write your function here...',
//                     hintStyle: TextStyle(color: Colors.grey),
//                     border: InputBorder.none,
//                     isDense: true,
//                     contentPadding: EdgeInsets.zero,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );

//       case QuestionType.text:
//         final currentLength = (answers[q.id] ?? '').length;
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             TextField(
//               onChanged: (value) => handleAnswerChange(q.id, value),
//               maxLength: q.maxlength,
//               maxLines: 5,
//               minLines: 5,
//               controller: TextEditingController(text: answers[q.id]),
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Colors.indigo, width: 2.0),
//                 ),
//                 hintText: 'Type your response here...',
//                 counterText: 'Characters remaining: ${q.maxlength! - currentLength}',
//                 counterStyle: const TextStyle(color: Colors.black54),
//               ),
//             ),
//           ],
//         );
//     }
//   }

//   Widget _buildInterviewScreen() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     final progress = (currentQuestionIndex + 1) / interviewQuestions.length;

//     return Column(
//       children: [
//         LinearProgressIndicator(
//           value: progress,
//           backgroundColor: Colors.indigo.shade100,
//           valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
//           minHeight: 8,
//         ),
//         Expanded(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(32.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Question ${currentQuestionIndex + 1} of ${interviewQuestions.length}',
//                   style: const TextStyle(fontSize: 18, color: Colors.black54),
//                 ),
//                 const SizedBox(height: 16),
//                 _buildQuestionInput(currentQ),
//                 const SizedBox(height: 32),
//               ],
//             ),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
//           child: Align(
//             alignment: Alignment.centerRight,
//             child: ElevatedButton(
//               onPressed: nextQuestion,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.indigo.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//               ),
//               child: Text(
//                 currentQuestionIndex == interviewQuestions.length - 1 ? 'Review & Finish' : 'Next Question',
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildReviewScreen() {
//     final duration = endTime != null && startTime != null
//         ? _formatDuration(endTime!.difference(startTime!))
//         : 'N/A';
//     final answeredCount = answers.values.where((v) => v.trim().isNotEmpty).length;

//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Review Your Submission',
//                 style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.indigo),
//               ),
//               const SizedBox(height: 16),
//               Card(
//                 elevation: 2,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _reviewStat('Answered', '$answeredCount / ${interviewQuestions.length}', answeredCount == interviewQuestions.length ? Colors.green.shade700 : Colors.orange.shade700),
//                       _reviewStat('Time Taken', duration, Colors.black87),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               const Text('Details:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
//             ],
//           ),
//         ),
//         Expanded(
//           child: ListView.builder(
//             itemCount: interviewQuestions.length,
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             itemBuilder: (context, index) {
//               final q = interviewQuestions[index];
//               final answer = answers[q.id] ?? '';

//               return Card(
//                 margin: const EdgeInsets.only(bottom: 16.0),
//                 elevation: 1,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 child: ExpansionTile(
//                   tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//                   title: Text(
//                     'Q${index + 1}: ${q.text.substring(0, q.text.length > 50 ? 50 : q.text.length)}...',
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Your Answer:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
//                           const SizedBox(height: 8),
//                           q.type == QuestionType.code
//                               ? Container(
//                                   width: double.infinity,
//                                   padding: const EdgeInsets.all(10.0),
//                                   decoration: BoxDecoration(
//                                     color: const Color(0xFF1E1E1E),
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                   child: Text(
//                                     answer.isEmpty ? 'No Code Provided' : answer,
//                                     style: const TextStyle(
//                                         color: Color(0xFFD4D4D4), fontFamily: 'Consolas', fontSize: 13),
//                                   ),
//                                 )
//                               : Text(
//                                   answer.isEmpty ? 'No Answer Provided' : answer,
//                                   style: TextStyle(fontStyle: answer.isEmpty ? FontStyle.italic : FontStyle.normal),
//                                 ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
//           child: Center(
//             child: ElevatedButton(
//               onPressed: submitInterview,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                 elevation: 5,
//               ),
//               child: const Text('Confirm and Submit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _reviewStat(String title, String value, Color color) {
//     return Column(
//       children: [
//         Text(title, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
//         const SizedBox(height: 4),
//         Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
//       ],
//     );
//   }

//   Widget _buildCompletedScreen() {
//     final duration = endTime != null && startTime != null
//         ? _formatDuration(endTime!.difference(startTime!))
//         : 'N/A';

//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.check_circle_outline, color: Colors.green.shade600, size: 80),
//             const SizedBox(height: 24),
//             Text(
//               'Interview Submitted Successfully!',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.green.shade700),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               'Interview time recorded: $duration. Returning to Applicant List...',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStepContent() {
//     switch (currentStep) {
//       case InterviewStep.welcome:
//         return _buildWelcomeScreen();
//       case InterviewStep.interview:
//         return _buildInterviewScreen();
//       case InterviewStep.review:
//         return _buildReviewScreen();
//       case InterviewStep.completed:
//         return _buildCompletedScreen();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     String appBarTitle = 'Technical Interview';
//     if (currentStep == InterviewStep.interview) {
//       appBarTitle = 'Question ${currentQuestionIndex + 1}';
//     } else if (currentStep == InterviewStep.review) {
//       appBarTitle = 'Review Submission';
//     } else if (currentStep == InterviewStep.completed) {
//       appBarTitle = 'Submission Complete';
//     }
//     // Append the applicant's name to the app bar title
//     appBarTitle = '$appBarTitle for ${widget.applicantName}';

//     Duration? elapsedTime;
//     if (startTime != null && endTime == null) {
//       elapsedTime = DateTime.now().difference(startTime!);
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(appBarTitle),
//         backgroundColor: Colors.indigo.shade700,
//         foregroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         actions: [
//           if (elapsedTime != null)
//             Padding(
//               padding: const EdgeInsets.only(right: 16.0),
//               child: Center(
//                 child: Text(
//                   'Time: ${_formatDuration(elapsedTime).substring(0, 7)}',
//                   style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500),
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 800, maxHeight: 900),
//           child: Card(
//             elevation: 10,
//             margin: const EdgeInsets.all(20),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             child: _buildStepContent(),
//           ),
//         ),
//       ),
//     );
//   }
// }
// // ----------------------------------------------------------------
// // --- END: Interview Simulator Data Models and Screen
// // ----------------------------------------------------------------

// // --- ApplicantsApp Widget and PDF Viewer (from user's code) ---

// class ApplicantsApp extends StatelessWidget {
//   const ApplicantsApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Applicants',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF163968),
//           primary: const Color(0xFF163968),
//         ),
//         primaryColor: const Color(0xFF163968),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF163968),
//           foregroundColor: Colors.white,
//           elevation: 0,
//         ),
//         useMaterial3: true,
//       ),
//       home: const ApplicantsScreen(),
//     );
//   }
// }

// class PdfViewerScreen extends StatefulWidget {
//   final String pdfUrl;
//   const PdfViewerScreen({super.key, required this.pdfUrl});
//   @override
//   State<PdfViewerScreen> createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfViewerScreen> {
//   bool _isLoading = true;
//   bool _hasError = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted && widget.pdfUrl.isNotEmpty) {
//         setState(() => _isLoading = false);
//       } else if (widget.pdfUrl.isEmpty) {
//         setState(() {
//           _isLoading = false;
//           _hasError = true;
//         });
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicant Resume'),
//         backgroundColor: const Color(0xFF163968),
//       ),
//       body: _hasError
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.error_outline, size: 64, color: Colors.red),
//                   const SizedBox(height: 16),
//                   const Text('Failed to Load PDF', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'The resume file cannot be accessed.\nIt may be moved, deleted, or restricted.',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       setState(() {
//                         _isLoading = true;
//                         _hasError = false;
//                       });
//                     },
//                     icon: const Icon(Icons.refresh),
//                     label: const Text('Try Again'),
//                   ),
//                 ],
//               ),
//             )
//           : Stack(
//               children: [
//                 SfPdfViewer.network(
//                   widget.pdfUrl,
//                   onDocumentLoaded: (_) => setState(() => _isLoading = false),
//                   onDocumentLoadFailed: (details) {
//                     debugPrint('PDF Load Failed: ${details.description}');
//                     setState(() {
//                       _isLoading = false;
//                       _hasError = true;
//                     });
//                   },
//                 ),
//                 if (_isLoading && !_hasError)
//                   const Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CircularProgressIndicator(),
//                         SizedBox(height: 16),
//                         Text('Loading Resume...'),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//     );
//   }
// }

// String toTitleCase(String text) {
//   if (text.isEmpty) return text;
//   return text
//       .split('_')
//       .map((word) => word.isEmpty
//           ? ''
//           : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
//       .join(' ');
// }

// class ApplicantsScreen extends StatefulWidget {
//   const ApplicantsScreen({super.key});
//   @override
//   State<ApplicantsScreen> createState() => _ApplicantsScreenState();
// }

// class _ApplicantsScreenState extends State<ApplicantsScreen> {
//   String searchQuery = '';
//   String selectedTab = 'All';
//   final List<String> tabs = [
//     'All',
//     'submitted',
//     'under_review',
//     'shortlisted',
//     'test_assigned',
//     'interview',
//     'rejected',
//   ];
//   final Map<String, String> _urlCache = {};

//   // FIXED: Split query to avoid index error on filtered tabs
//   Stream<QuerySnapshot> get filteredStream {
//     final collection = FirebaseFirestore.instance.collection('job_applications');

//     if (selectedTab == 'All') {
//       // Only "All" needs orderBy → requires composite index (create once)
//       return collection.orderBy('appliedAt', descending: true).snapshots();
//     } else {
//       // Filtered tabs: only where() → no composite index needed
//       return collection.where('status', isEqualTo: selectedTab).snapshots();
//     }
//   }

//   String? _extractGoogleDriveFileId(String url) {
//     try {
//       final uri = Uri.parse(url);
//       if (uri.pathSegments.length >= 3 && uri.pathSegments[0] == 'file' && uri.pathSegments[1] == 'd') {
//         return uri.pathSegments[2];
//       }
//       if (uri.queryParameters.containsKey('id')) {
//         return uri.queryParameters['id'];
//       }
//       final patterns = [RegExp(r'/d/([a-zA-Z0-9-_]+)'), RegExp(r'id=([a-zA-Z0-9-_]+)')];
//       for (final pattern in patterns) {
//         final match = pattern.firstMatch(url);
//         if (match != null && match.groupCount >= 1) {
//           return match.group(1);
//         }
//       }
//       return null;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<String> _getViewableUrl(String rawUrl) async {
//     final url = rawUrl.trim();
//     if (url.isEmpty) return '';
//     if (_urlCache.containsKey(url)) return _urlCache[url]!;

//     try {
//       String viewableUrl = '';
//       if (url.startsWith('gs://')) {
//         final ref = FirebaseStorage.instance.refFromURL(url);
//         viewableUrl = await ref.getDownloadURL();
//       } else if (url.contains('drive.google.com')) {
//         final fileId = _extractGoogleDriveFileId(url);
//         if (fileId != null) {
//           viewableUrl = 'https://drive.google.com/uc?export=download&id=$fileId';
//         }
//       } else if (url.startsWith('http')) {
//         viewableUrl = url;
//       }
//       _urlCache[url] = viewableUrl;
//       return viewableUrl;
//     } catch (e) {
//       _urlCache[url] = '';
//       return '';
//     }
//   }

//   void _openResume(String rawUrl) async {
//     if (rawUrl.isEmpty) {
//       _showSnack('Resume URL is missing', color: Colors.orange);
//       return;
//     }
//     _showSnack('Loading resume...', color: Colors.blue, duration: 2);
//     try {
//       final viewableUrl = await _getViewableUrl(rawUrl);
//       if (viewableUrl.isEmpty || !viewableUrl.startsWith('http')) {
//         _showSnack('Cannot access resume file. Check permissions.', color: Colors.red);
//         return;
//       }
//       if (!mounted) return;
//       // Using SfPdfViewer.network, which requires the syncfusion_flutter_pdfviewer package
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: viewableUrl)),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to load resume: ${e.toString()}', color: Colors.red);
//     }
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

//   Future<void> _assignAptitudeTest(String docId, String name) async {
//     try {
//       const String internalTestMarker = 'internal_test';
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({
//         'status': 'test_assigned',
//         'aptitudeTestId': internalTestMarker,
//         'testAssignedAt': FieldValue.serverTimestamp(),
//       });
//       if (!mounted) return;
//       _showSnack('Internal Aptitude Test assigned to $name.', color: Colors.green);
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to assign test: $e', color: Colors.red);
//     }
//   }

//   Future<void> _openExternalLink(String url) async {
//     final uri = Uri.tryParse(url);
//     if (uri != null && await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       _showSnack('Could not launch link: $url', color: Colors.red);
//     }
//   }

//   Future<void> _updateStatus(String docId, String newStatus, String name) async {
//     try {
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({'status': newStatus});
//       if (!mounted) return;

//       _showSnack('$name → ${toTitleCase(newStatus)}', color: _statusColor(newStatus));

//       // >>> INTEGRATION: Launch Interview Simulator when status is 'interview' <<<
//       if (newStatus == 'interview') {
//         // Delay slightly to allow the snackbar to show and Firebase update to settle
//         Future.delayed(const Duration(milliseconds: 500), () {
//            if (mounted) {
//               Navigator.push(
//                 context,
//                 // Pass the applicant's name to the InterviewScreen
//                 MaterialPageRoute(builder: (_) => InterviewScreen(applicantName: name)),
//               );
//            }
//         });
//       }
//       // >>> END INTEGRATION <<<

//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Update failed: $e', color: Colors.red);
//     }
//   }

//   void _confirmReject(String docId, String name) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Reject Applicant?'),
//         content: Text('Are you sure you want to reject $name?'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           TextButton(
//             style: TextButton.styleFrom(foregroundColor: Colors.red),
//             onPressed: () {
//               Navigator.pop(ctx);
//               _updateStatus(docId, 'rejected', name);
//             },
//             child: const Text('Reject'),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _statusColor(String status) {
//     switch (status) {
//       case 'submitted': return Colors.blue;
//       case 'under_review': return Colors.orange;
//       case 'shortlisted': return Colors.green;
//       case 'test_assigned': return Colors.purple;
//       case 'interview': return Colors.deepPurple;
//       case 'rejected': return Colors.red;
//       default: return Colors.grey;
//     }
//   }

//   Widget _buildMenu(String docId, String name, String currentStatus) {
//     return PopupMenuButton<String>(
//       icon: const Icon(Icons.more_vert, color: Colors.grey),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       itemBuilder: (_) => [
//         if (currentStatus == 'shortlisted')
//           _menuItem('Assign Test', Icons.assignment, Colors.purple, 'assign_test', currentStatus),
//         if (currentStatus == 'shortlisted') const PopupMenuDivider(),
//         _menuItem('Under Review', Icons.remove_red_eye_outlined, Colors.orange, 'under_review', currentStatus),
//         _menuItem('Shortlist', Icons.check_circle_outline, Colors.green, 'shortlisted', currentStatus),
//         _menuItem('Schedule Interview', Icons.schedule, Colors.deepPurple, 'interview', currentStatus),
//         const PopupMenuDivider(),
//         _menuItem('Reject', Icons.close, Colors.red, 'rejected', currentStatus),
//       ],
//       onSelected: (value) {
//         if (value == 'rejected') {
//           _confirmReject(docId, name);
//         } else if (value == 'assign_test') {
//           _assignAptitudeTest(docId, name);
//         } else {
//           _updateStatus(docId, value, name);
//         }
//       },
//     );
//   }

//   PopupMenuItem<String> _menuItem(String title, IconData icon, Color color, String value, String cur) {
//     final active = cur == value;
//     return PopupMenuItem<String>(
//       value: value,
//       enabled: !active,
//       child: Row(
//         children: [
//           Icon(icon, size: 18, color: active ? Colors.grey : color),
//           const SizedBox(width: 12),
//           Text(title, style: TextStyle(color: active ? Colors.grey : Colors.black87, fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }

//   Widget _buildTestResults(Map<String, dynamic> data) {
//     final score = data['aptitudeTestScore'] as int?;
//     final total = data['aptitudeTestTotal'] as int?;
//     final passed = data['aptitudeTestPassed'] as bool?;
//     final submittedAt = (data['testSubmittedAt'] as Timestamp?)?.toDate();

//     if (score == null || total == null || submittedAt == null) {
//       return const SizedBox.shrink();
//     }
//     final color = passed == true ? Colors.green.shade700 : Colors.red.shade700;
//     final bgColor = passed == true ? Colors.green.shade50 : Colors.red.shade50;
//     final statusText = passed == true ? 'PASSED' : 'FAILED';
//     final formattedDate = DateFormat('MMM dd, h:mm a').format(submittedAt);

//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: color.withOpacity(0.5))),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text('APTITUDE TEST RESULTS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
//                 child: Text(statusText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.military_tech, size: 16, color: color),
//               const SizedBox(width: 8),
//               Text('Score: $score / $total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text('Submitted: $formattedDate', style: TextStyle(fontSize: 11, color: color.withOpacity(0.8))),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicants', style: TextStyle(fontSize: 27)),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.info_outline),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder: (ctx) => AlertDialog(
//                   title: const Text('Firestore Index Requirement'),
//                   content: const Text(
//                     "If the list fails to load when filtering (e.g., on 'Submitted' tab), please copy the error link from the console and paste it into your browser to create the required Firebase composite index. The app is waiting for this external index to be built.",
//                   ),
//                   actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
//                 ),
//               );
//             },
//             tooltip: 'Index Info',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.grey[50],
//             child: TextField(
//               onChanged: (v) => setState(() => searchQuery = v.toLowerCase()),
//               decoration: InputDecoration(
//                 hintText: 'Search by name or phone...',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//                 filled: true,
//                 fillColor: Colors.white,
//               ),
//             ),
//           ),

//           // Tabs
//           Container(
//             height: 56,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: tabs.length,
//               itemBuilder: (ctx, i) {
//                 final tab = tabs[i];
//                 final display = tab == 'All' ? 'All' : toTitleCase(tab);
//                 final selected = selectedTab == tab;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: ChoiceChip(
//                     label: Text(display),
//                     selected: selected,
//                     onSelected: (_) => setState(() => selectedTab = tab),
//                     selectedColor: const Color.fromARGB(255, 21, 57, 103),
//                     labelStyle: TextStyle(color: selected ? Colors.white : Colors.grey[700], fontWeight: FontWeight.w600),
//                     backgroundColor: Colors.grey[200],
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // List
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: filteredStream,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 if (snapshot.hasError) {
//                   final errorMessage = snapshot.error.toString();
//                   if (errorMessage.contains('failed-precondition') || errorMessage.contains('The query requires an index')) {
//                     final indexLinkMatch = RegExp(r'https://console\.firebase\.google\.com/v1/r/project/[^ \]]+').firstMatch(errorMessage)?.group(0);
//                     final linkToOpen = indexLinkMatch ?? "https://console.firebase.google.com/project/educourse-becce/firestore/indexes";

//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.error, size: 40, color: Colors.red),
//                             const SizedBox(height: 10),
//                             Text('FIREBASE INDEX ERROR:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade700)),
//                             const SizedBox(height: 5),
//                             const Text(
//                               'The query filter/sort combination requires a composite index. Please create the index in the Firebase Console and restart the app.',
//                               textAlign: TextAlign.center,
//                               style: TextStyle(fontSize: 14, color: Colors.black87),
//                             ),
//                             const SizedBox(height: 10),
//                             TextButton(
//                               onPressed: () async {
//                                 final uri = Uri.parse(linkToOpen);
//                                 if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//                                   _showSnack("Opening Firebase Index Console...", color: Colors.orange);
//                                 }
//                               },
//                               child: const Text("Open Firebase Index Console", style: TextStyle(color: Colors.blue)),
//                             )
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//                   return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
//                 }

//                 if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                   return Center(child: Text('No applicants in "${toTitleCase(selectedTab)}"'));
//                 }

//                 final docs = snapshot.data!.docs.where((doc) {
//                   final data = doc.data()! as Map<String, dynamic>;
//                   final name = (data['studentName'] ?? '').toString().toLowerCase();
//                   final phone = (data['studentPhone'] ?? '').toString();
//                   return name.contains(searchQuery) || phone.contains(searchQuery);
//                 }).toList();

//                 if (docs.isEmpty && searchQuery.isNotEmpty) {
//                   return const Center(child: Text('No match found'));
//                 }

//                 return ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: docs.length,
//                   itemBuilder: (ctx, idx) {
//                     final doc = docs[idx];
//                     final data = doc.data()! as Map<String, dynamic>;
//                     final name = data['studentName'] ?? 'Unknown';
//                     final phone = data['studentPhone'] ?? 'N/A';
//                     final appliedAt = (data['appliedAt'] as Timestamp?)?.toDate() ?? DateTime.now();
//                     final jobId = data['jobId']?.toString() ?? 'N/A';
//                     final status = data['status'] ?? 'submitted';
//                     final resumeUrl = data['resumeUrl']?.toString().trim() ?? '';
//                     final docId = doc.id;
//                     final testId = data['aptitudeTestId']?.toString().trim() ?? '';
//                     final aptitudeTestScore = data['aptitudeTestScore'] as int?;
//                     final avatar = name.isNotEmpty ? name[0].toUpperCase() : 'A';
//                     final statusColor = _statusColor(status);
//                     final statusText = toTitleCase(status);

//                     return Card(
//                       elevation: 4,
//                       margin: const EdgeInsets.only(bottom: 16),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           gradient: LinearGradient(colors: [Colors.white, statusColor.withOpacity(0.05)], begin: Alignment.topLeft, end: Alignment.bottomRight),
//                         ),
//                         padding: const EdgeInsets.all(18),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CircleAvatar(radius: 28, backgroundColor: statusColor.withOpacity(0.2), child: Text(avatar, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: statusColor))),
//                                 const SizedBox(width: 14),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
//                                       Text('Job ID: ${jobId.length > 8 ? jobId.substring(0, 8) + '...' : jobId}', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
//                                     ],
//                                   ),
//                                 ),
//                                 Padding(padding: const EdgeInsets.only(top: 4), child: _buildMenu(docId, name, status)),
//                                 const SizedBox(width: 8),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                   decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
//                                   child: Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 16),
//                             Row(children: [const Icon(Icons.calendar_today, size: 16, color: Colors.grey), const SizedBox(width: 6), Text('Applied: ${DateFormat('MMM dd, yyyy • h:mm a').format(appliedAt)}', style: const TextStyle(fontSize: 13))]),
//                             const SizedBox(height: 6),
//                             Row(children: [const Icon(Icons.phone, size: 16, color: Colors.grey), const SizedBox(width: 6), Text('Phone: $phone', style: const TextStyle(fontSize: 13))]),
//                             if (aptitudeTestScore != null) _buildTestResults(data),
//                             if (testId.isNotEmpty && aptitudeTestScore == null) ...[
//                               const SizedBox(height: 16),
//                               InkWell(
//                                 onTap: () {
//                                   if (testId.startsWith('http') || testId.contains('.')) {
//                                     _openExternalLink(testId);
//                                   } else {
//                                     Navigator.push(context, MaterialPageRoute(builder: (_) => AptitudeTestScreen(applicantName: name, docId: docId)));
//                                   }
//                                 },
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.purple.shade100)),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.max,
//                                     children: [
//                                       const Icon(Icons.assignment, color: Colors.purple, size: 20),
//                                       const SizedBox(width: 8),
//                                       Expanded(
//                                         child: Text(
//                                           testId == 'internal_test' ? 'Internal Test Assigned (Preview)' : 'External Link: ${testId.length > 30 ? '${testId.substring(0, 27)}...' : testId}',
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(color: Colors.purple[700], fontWeight: FontWeight.w600, fontSize: 13),
//                                         ),
//                                       ),
//                                       const Icon(Icons.open_in_new, color: Colors.purple, size: 16),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ],
//                             if (resumeUrl.isNotEmpty) ...[
//                               const SizedBox(height: 16),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   InkWell(
//                                     onTap: () => _openResume(resumeUrl),
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                       decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade100)),
//                                       child: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           const Icon(Icons.picture_as_pdf, color: Colors.red, size: 20),
//                                           const SizedBox(width: 8),
//                                           Text('Open Resume PDF', style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.w600)),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text('URL: ${resumeUrl.length > 50 ? '${resumeUrl.substring(0, 50)}...' : resumeUrl}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
//                                 ],
//                               ),
//                             ] else ...[
//                               const SizedBox(height: 16),
//                               Text('No resume available', style: TextStyle(fontSize: 12, color: Colors.grey[600], fontStyle: FontStyle.italic)),
//                             ],
//                           ],
//                         ),
//                       ),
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

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// // Note: SfPdfViewer.network is used in the original code,
// // but the import package is external and cannot be guaranteed to work outside the original project.
// // We will keep the original import structure for consistency.
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:url_launcher/url_launcher.dart';

// // --- MODIFIED: AptitudeTestScreen with Submission Logic ---
// class AptitudeTestScreen extends StatelessWidget {
//   final String applicantName;
//   final String docId;
//   // New: Add a callback for submission
//   final Function(String docId, String name, int score, int total, bool passed) onSubmit;

//   const AptitudeTestScreen({
//     super.key,
//     required this.applicantName,
//     required this.docId,
//     required this.onSubmit, // Required callback
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Aptitude Test for $applicantName')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Text('Aptitude Test Simulation', style: TextStyle(fontSize: 24)),
//             const Text('(Mock Submission)', style: TextStyle(fontSize: 16, color: Colors.grey)),
//             const SizedBox(height: 20),
//             // Mock submission button with a simulated PASS result
//             ElevatedButton(
//               onPressed: () {
//                 // Mock Results: 7/10, Pass
//                 const int score = 7;
//                 const int total = 10;
//                 const bool passed = score >= 6; // Pass threshold

//                 // Call the submission callback
//                 onSubmit(docId, applicantName, score, total, passed);

//                 // Navigate back
//                 Navigator.pop(context);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               ),
//               child: const Text('Simulate Submission (Pass: 7/10)'),
//             ),
//             const SizedBox(height: 10),
//             // Mock submission button with a simulated FAIL result
//             ElevatedButton(
//               onPressed: () {
//                 // Mock Results: 3/10, Fail
//                 const int score = 3;
//                 const int total = 10;
//                 const bool passed = score >= 6;

//                 // Call the submission callback
//                 onSubmit(docId, applicantName, score, total, passed);

//                 // Navigate back
//                 Navigator.pop(context);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//               ),
//               child: const Text('Simulate Submission (Fail: 3/10)'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // ------------------------------------------------------------------
// // --- START: Interview Simulator Data Models and Screen (from Canvas)
// // ------------------------------------------------------------------

// enum QuestionType { mcq, code, text }
// enum InterviewStep { welcome, interview, review, completed }

// class Option {
//   final String label;
//   final String value;
//   Option({required this.label, required this.value});
// }

// class Question {
//   final String id;
//   final QuestionType type;
//   final String text;
//   final List<Option> options;
//   final int? maxlength;
//   final bool required;

//   Question({
//     required this.id,
//     required this.type,
//     required this.text,
//     this.options = const [],
//     this.maxlength,
//     required this.required,
//   });
// }

// final List<Question> interviewQuestions = [
//   Question(
//     id: 'q1',
//     type: QuestionType.mcq,
//     text: 'Which of the following is NOT a fundamental principle of object-oriented programming (OOP)?',
//     options: [
//       Option(label: 'A. Encapsulation', value: 'encapsulation'),
//       Option(label: 'B. Inheritance', value: 'inheritance'),
//       Option(label: 'C. Polymorphism', value: 'polymorphism'),
//       Option(label: 'D. Recursion', value: 'recursion'),
//     ],
//     required: true,
//   ),
//   Question(
//     id: 'q2',
//     type: QuestionType.code,
//     text: 'Write a Dart function called `reverseString` that takes a string as input and returns the string reversed. Write your complete, commented code below.',
//     required: true,
//   ),
//   Question(
//     id: 'q3',
//     type: QuestionType.text,
//     text: 'Describe a complex technical challenge you faced and how you successfully resolved it. (Max 500 characters)',
//     maxlength: 500,
//     required: true,
//   ),
//   Question(
//     id: 'q4',
//     type: QuestionType.mcq,
//     text: 'In web development, what does the acronym "CORS" stand for?',
//     options: [
//       Option(label: 'A. Client-Origin Resource Sharing', value: 'client_origin'),
//       Option(label: 'B. Cross-Origin Request Scripting', value: 'request_scripting'),
//       Option(label: 'C. Cross-Origin Resource Sharing', value: 'resource_sharing'),
//       Option(label: 'D. Content-Ordering Response System', value: 'content_ordering'),
//     ],
//     required: true,
//   )
// ];

// class InterviewScreen extends StatefulWidget {
//   final String applicantName;
//   const InterviewScreen({super.key, required this.applicantName});

//   @override
//   State<InterviewScreen> createState() => _InterviewScreenState();
// }

// class _InterviewScreenState extends State<InterviewScreen> {
//   InterviewStep currentStep = InterviewStep.welcome;
//   int currentQuestionIndex = 0;
//   Map<String, String> answers = {};
//   DateTime? startTime;
//   DateTime? endTime;

//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//     String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//     String twoDigitHours = twoDigits(duration.inHours);
//     return "${twoDigitHours}h ${twoDigitMinutes}m ${twoDigitSeconds}s";
//   }

//   void startInterview() {
//     setState(() {
//       startTime = DateTime.now();
//       currentStep = InterviewStep.interview;
//       currentQuestionIndex = 0;
//     });
//   }

//   void handleAnswerChange(String questionId, String value) {
//     setState(() {
//       answers[questionId] = value;
//     });
//   }

//   void nextQuestion() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     if (currentQ.required && (answers[currentQ.id] ?? '').trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Please provide an answer before proceeding.'), backgroundColor: Colors.red),
//       );
//       return;
//     }

//     if (currentQuestionIndex < interviewQuestions.length - 1) {
//       setState(() {
//         currentQuestionIndex++;
//       });
//     } else {
//       setState(() {
//         endTime = DateTime.now();
//         currentStep = InterviewStep.review;
//       });
//     }
//   }

//   void submitInterview() {
//     setState(() {
//       currentStep = InterviewStep.completed;
//     });
//     Future.delayed(const Duration(seconds: 3), () {
//       if(mounted) Navigator.pop(context);
//     });
//   }

//   Widget _buildWelcomeScreen() {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Interview Simulation for ${widget.applicantName}',
//               style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.w800,
//                   color: Colors.indigo),
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'This assessment simulates the initial screening interview for the applicant. Start the test when ready.',
//               style: TextStyle(fontSize: 16, color: Colors.black54),
//             ),
//             const SizedBox(height: 32),
//             Center(
//               child: ElevatedButton(
//                 onPressed: startInterview,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.indigo.shade600,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                   elevation: 5,
//                 ),
//                 child: const Text('Start Interview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildQuestionInput(Question q) {
//     switch (q.type) {
//       case QuestionType.mcq:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             ...q.options.map((option) {
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 8.0),
//                 child: RadioListTile<String>(
//                   title: Text(option.label, style: const TextStyle(fontSize: 16)),
//                   value: option.value,
//                   groupValue: answers[q.id],
//                   onChanged: (value) => handleAnswerChange(q.id, value!),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
//                   tileColor: answers[q.id] == option.value ? Colors.indigo.shade50 : Colors.grey.shade50,
//                   activeColor: Colors.indigo,
//                   contentPadding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
//                 ),
//               );
//             }).toList(),
//           ],
//         );

//       case QuestionType.code:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             Container(
//               decoration: BoxDecoration(
//                 color: const Color(0xFF1E1E1E), // Dark background for code editor (VS Code style)
//                 borderRadius: BorderRadius.circular(8.0),
//                 border: Border.all(color: Colors.grey.shade800),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: TextField(
//                   onChanged: (value) => handleAnswerChange(q.id, value),
//                   maxLines: 10,
//                   minLines: 10,
//                   keyboardType: TextInputType.multiline,
//                   controller: TextEditingController(text: answers[q.id]),
//                   style: const TextStyle(
//                       color: Color(0xFFD4D4D4), // Light text color
//                       fontFamily: 'Consolas', // Monospaced font
//                       fontSize: 14),
//                   decoration: const InputDecoration(
//                     hintText: '// Write your function here...',
//                     hintStyle: TextStyle(color: Colors.grey),
//                     border: InputBorder.none,
//                     isDense: true,
//                     contentPadding: EdgeInsets.zero,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );

//       case QuestionType.text:
//         final currentLength = (answers[q.id] ?? '').length;
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
//             const SizedBox(height: 16),
//             TextField(
//               onChanged: (value) => handleAnswerChange(q.id, value),
//               maxLength: q.maxlength,
//               maxLines: 5,
//               minLines: 5,
//               controller: TextEditingController(text: answers[q.id]),
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(color: Colors.indigo, width: 2.0),
//                 ),
//                 hintText: 'Type your response here...',
//                 counterText: 'Characters remaining: ${q.maxlength! - currentLength}',
//                 counterStyle: const TextStyle(color: Colors.black54),
//               ),
//             ),
//           ],
//         );
//     }
//   }

//   Widget _buildInterviewScreen() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     final progress = (currentQuestionIndex + 1) / interviewQuestions.length;

//     return Column(
//       children: [
//         LinearProgressIndicator(
//           value: progress,
//           backgroundColor: Colors.indigo.shade100,
//           valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
//           minHeight: 8,
//         ),
//         Expanded(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(32.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Question ${currentQuestionIndex + 1} of ${interviewQuestions.length}',
//                   style: const TextStyle(fontSize: 18, color: Colors.black54),
//                 ),
//                 const SizedBox(height: 16),
//                 _buildQuestionInput(currentQ),
//                 const SizedBox(height: 32),
//               ],
//             ),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
//           child: Align(
//             alignment: Alignment.centerRight,
//             child: ElevatedButton(
//               onPressed: nextQuestion,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.indigo.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//               ),
//               child: Text(
//                 currentQuestionIndex == interviewQuestions.length - 1 ? 'Review & Finish' : 'Next Question',
//                 style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _reviewStat(String title, String value, Color color) {
//     return Column(
//       children: [
//         Text(title, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
//         const SizedBox(height: 4),
//         Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
//       ],
//     );
//   }

//   Widget _buildReviewScreen() {
//     final duration = endTime != null && startTime != null
//         ? _formatDuration(endTime!.difference(startTime!))
//         : 'N/A';
//     final answeredCount = answers.values.where((v) => v.trim().isNotEmpty).length;

//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Review Your Submission',
//                 style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.indigo),
//               ),
//               const SizedBox(height: 16),
//               Card(
//                 elevation: 2,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _reviewStat('Answered', '$answeredCount / ${interviewQuestions.length}', answeredCount == interviewQuestions.length ? Colors.green.shade700 : Colors.orange.shade700),
//                       _reviewStat('Time Taken', duration, Colors.black87),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               const Text('Details:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
//             ],
//           ),
//         ),
//         Expanded(
//           child: ListView.builder(
//             itemCount: interviewQuestions.length,
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             itemBuilder: (context, index) {
//               final q = interviewQuestions[index];
//               final answer = answers[q.id] ?? '';

//               return Card(
//                 margin: const EdgeInsets.only(bottom: 16.0),
//                 elevation: 1,
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 child: ExpansionTile(
//                   tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
//                   title: Text(
//                     'Q${index + 1}: ${q.text.substring(0, q.text.length > 50 ? 50 : q.text.length)}...',
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Your Answer:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
//                           const SizedBox(height: 8),
//                           q.type == QuestionType.code
//                               ? Container(
//                                   width: double.infinity,
//                                   padding: const EdgeInsets.all(10.0),
//                                   decoration: BoxDecoration(
//                                     color: const Color(0xFF1E1E1E),
//                                     borderRadius: BorderRadius.circular(8.0),
//                                   ),
//                                   child: Text(
//                                     answer.isEmpty ? 'No Code Provided' : answer,
//                                     style: const TextStyle(
//                                         color: Color(0xFFD4D4D4), fontFamily: 'Consolas', fontSize: 13),
//                                   ),
//                                 )
//                               : Text(
//                                   answer.isEmpty ? 'No Answer Provided' : answer,
//                                   style: TextStyle(fontStyle: answer.isEmpty ? FontStyle.italic : FontStyle.normal),
//                                 ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
//           child: Center(
//             child: ElevatedButton(
//               onPressed: submitInterview,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
//                 elevation: 5,
//               ),
//               child: const Text('Confirm and Submit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCompletedScreen() {
//     final duration = endTime != null && startTime != null
//         ? _formatDuration(endTime!.difference(startTime!))
//         : 'N/A';

//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.check_circle_outline, color: Colors.green.shade600, size: 80),
//             const SizedBox(height: 24),
//             Text(
//               'Interview Submitted Successfully!',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                   fontSize: 32,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.green.shade700),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               'Interview time recorded: $duration. Returning to Applicant List...',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStepContent() {
//     switch (currentStep) {
//       case InterviewStep.welcome:
//         return _buildWelcomeScreen();
//       case InterviewStep.interview:
//         return _buildInterviewScreen();
//       case InterviewStep.review:
//         return _buildReviewScreen();
//       case InterviewStep.completed:
//         return _buildCompletedScreen();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     String appBarTitle = 'Technical Interview';
//     if (currentStep == InterviewStep.interview) {
//       appBarTitle = 'Question ${currentQuestionIndex + 1}';
//     } else if (currentStep == InterviewStep.review) {
//       appBarTitle = 'Review Submission';
//     } else if (currentStep == InterviewStep.completed) {
//       appBarTitle = 'Submission Complete';
//     }
//     appBarTitle = '$appBarTitle for ${widget.applicantName}';

//     Duration? elapsedTime;
//     if (startTime != null && endTime == null) {
//       elapsedTime = DateTime.now().difference(startTime!);
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(appBarTitle),
//         backgroundColor: Colors.indigo.shade700,
//         foregroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         actions: [
//           if (elapsedTime != null)
//             Padding(
//               padding: const EdgeInsets.only(right: 16.0),
//               child: Center(
//                 child: Text(
//                   'Time: ${_formatDuration(elapsedTime).substring(0, 7)}',
//                   style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500),
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 800, maxHeight: 900),
//           child: Card(
//             elevation: 10,
//             margin: const EdgeInsets.all(20),
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             child: _buildStepContent(),
//           ),
//         ),
//       ),
//     );
//   }
// }
// // ----------------------------------------------------------------
// // --- END: Interview Simulator Data Models and Screen
// // ----------------------------------------------------------------

// // --- ApplicantsApp Widget and PDF Viewer (from user's code) ---

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   // Firebase initialization must be done before runApp in the entry point.
//   // Note: This requires proper Firebase configuration (e.g., firebase_options.dart)
//   // in a real project, which is assumed to be handled outside this file.
//   await Firebase.initializeApp();
//   runApp(const ApplicantsApp());
// }

// class ApplicantsApp extends StatelessWidget {
//   const ApplicantsApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Applicants',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF163968),
//           primary: const Color(0xFF163968),
//         ),
//         primaryColor: const Color(0xFF163968),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF163968),
//           foregroundColor: Colors.white,
//           elevation: 0,
//         ),
//         useMaterial3: true,
//       ),
//       home: const ApplicantsScreen(),
//     );
//   }
// }

// class PdfViewerScreen extends StatefulWidget {
//   final String pdfUrl;
//   const PdfViewerScreen({super.key, required this.pdfUrl});
//   @override
//   State<PdfViewerScreen> createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfViewerScreen> {
//   bool _isLoading = true;
//   bool _hasError = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted && widget.pdfUrl.isNotEmpty) {
//         // Assume PDF load starts here. SfPdfViewer.network handles success/failure.
//         setState(() => _isLoading = false);
//       } else if (widget.pdfUrl.isEmpty) {
//         setState(() {
//           _isLoading = false;
//           _hasError = true;
//         });
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicant Resume'),
//         backgroundColor: const Color(0xFF163968),
//       ),
//       body: _hasError
//           ? Center(
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   const Icon(Icons.error_outline, size: 64, color: Colors.red),
//                   const SizedBox(height: 16),
//                   const Text('Failed to Load PDF', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
//                   const SizedBox(height: 8),
//                   const Text(
//                     'The resume file cannot be accessed.\nIt may be moved, deleted, or restricted.',
//                     textAlign: TextAlign.center,
//                     style: TextStyle(color: Colors.grey),
//                   ),
//                   const SizedBox(height: 20),
//                   ElevatedButton.icon(
//                     onPressed: () {
//                       setState(() {
//                         _isLoading = true;
//                         _hasError = false;
//                       });
//                     },
//                     icon: const Icon(Icons.refresh),
//                     label: const Text('Try Again'),
//                   ),
//                 ],
//               ),
//             )
//           : Stack(
//               children: [
//                 SfPdfViewer.network(
//                   widget.pdfUrl,
//                   onDocumentLoaded: (_) => setState(() => _isLoading = false),
//                   onDocumentLoadFailed: (details) {
//                     debugPrint('PDF Load Failed: ${details.description}');
//                     setState(() {
//                       _isLoading = false;
//                       _hasError = true;
//                     });
//                   },
//                 ),
//                 if (_isLoading && !_hasError)
//                   const Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         CircularProgressIndicator(),
//                         SizedBox(height: 16),
//                         Text('Loading Resume...'),
//                       ],
//                     ),
//                   ),
//               ],
//             ),
//     );
//   }
// }

// String toTitleCase(String text) {
//   if (text.isEmpty) return text;
//   return text
//       .split('_')
//       .map((word) => word.isEmpty
//           ? ''
//           : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
//       .join(' ');
// }

// class ApplicantsScreen extends StatefulWidget {
//   const ApplicantsScreen({super.key});
//   @override
//   State<ApplicantsScreen> createState() => _ApplicantsScreenState();
// }

// class _ApplicantsScreenState extends State<ApplicantsScreen> {
//   String searchQuery = '';
//   String selectedTab = 'All';
//   final List<String> tabs = [
//     'All',
//     'submitted',
//     'under_review',
//     'shortlisted',
//     'test_assigned',
//     'interview',
//     'rejected',
//   ];
//   final Map<String, String> _urlCache = {};

//   Stream<QuerySnapshot> get filteredStream {
//     final collection = FirebaseFirestore.instance.collection('job_applications');

//     if (selectedTab == 'All') {
//       // Only "All" needs orderBy → requires composite index (create once)
//       return collection.orderBy('appliedAt', descending: true).snapshots();
//     } else {
//       // Filtered tabs: only where() → no composite index needed
//       return collection.where('status', isEqualTo: selectedTab).snapshots();
//     }
//   }

//   String? _extractGoogleDriveFileId(String url) {
//     try {
//       final uri = Uri.parse(url);
//       if (uri.pathSegments.length >= 3 && uri.pathSegments[0] == 'file' && uri.pathSegments[1] == 'd') {
//         return uri.pathSegments[2];
//       }
//       if (uri.queryParameters.containsKey('id')) {
//         return uri.queryParameters['id'];
//       }
//       final patterns = [RegExp(r'/d/([a-zA-Z0-9-_]+)'), RegExp(r'id=([a-zA-Z0-9-_]+)')];
//       for (final pattern in patterns) {
//         final match = pattern.firstMatch(url);
//         if (match != null && match.groupCount >= 1) {
//           return match.group(1);
//         }
//       }
//       return null;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<String> _getViewableUrl(String rawUrl) async {
//     final url = rawUrl.trim();
//     if (url.isEmpty) return '';
//     if (_urlCache.containsKey(url)) return _urlCache[url]!;

//     try {
//       String viewableUrl = '';
//       if (url.startsWith('gs://')) {
//         final ref = FirebaseStorage.instance.refFromURL(url);
//         viewableUrl = await ref.getDownloadURL();
//       } else if (url.contains('drive.google.com')) {
//         final fileId = _extractGoogleDriveFileId(url);
//         if (fileId != null) {
//           viewableUrl = 'https://drive.google.com/uc?export=download&id=$fileId';
//         }
//       } else if (url.startsWith('http')) {
//         viewableUrl = url;
//       }
//       _urlCache[url] = viewableUrl;
//       return viewableUrl;
//     } catch (e) {
//       _urlCache[url] = '';
//       return '';
//     }
//   }

//   void _openResume(String rawUrl) async {
//     if (rawUrl.isEmpty) {
//       _showSnack('Resume URL is missing', color: Colors.orange);
//       return;
//     }
//     _showSnack('Loading resume...', color: Colors.blue, duration: 2);
//     try {
//       final viewableUrl = await _getViewableUrl(rawUrl);
//       if (viewableUrl.isEmpty || !viewableUrl.startsWith('http')) {
//         _showSnack('Cannot access resume file. Check permissions.', color: Colors.red);
//         return;
//       }
//       if (!mounted) return;
//       // Using SfPdfViewer.network, which requires the syncfusion_flutter_pdfviewer package
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: viewableUrl)),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to load resume: ${e.toString()}', color: Colors.red);
//     }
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

//   // --- NEW: Handle Aptitude Test Submission and Status Update ---
//   Future<void> _handleAptitudeTestSubmission(
//       String docId, String name, int score, int total, bool passed) async {
//     try {
//       final newStatus = passed ? 'shortlisted' : 'rejected';

//       await FirebaseFirestore.instance.collection('job_applications').doc(docId).update({
//         'status': newStatus,
//         'aptitudeTestScore': score,
//         'aptitudeTestTotal': total,
//         'aptitudeTestPassed': passed,
//         'testSubmittedAt': FieldValue.serverTimestamp(),
//       });

//       if (!mounted) return;

//       String message = '$name submitted test. Status: ${toTitleCase(newStatus)}. Score: $score/$total.';
//       _showSnack(message, color: passed ? Colors.green : Colors.red, duration: 4);

//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Test submission update failed: $e', color: Colors.red);
//     }
//   }

//   // --- MODIFIED: _assignAptitudeTest to pass the callback ---
//   Future<void> _assignAptitudeTest(String docId, String name) async {
//     try {
//       const String internalTestMarker = 'internal_test';
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({
//         'status': 'test_assigned',
//         'aptitudeTestId': internalTestMarker,
//         'testAssignedAt': FieldValue.serverTimestamp(),
//         // Clear previous score/result on assignment
//         'aptitudeTestScore': FieldValue.delete(),
//         'aptitudeTestTotal': FieldValue.delete(),
//         'aptitudeTestPassed': FieldValue.delete(),
//         'testSubmittedAt': FieldValue.delete(),
//       });
//       if (!mounted) return;
//       _showSnack('Internal Aptitude Test assigned to $name. Status updated.', color: Colors.green);

//       // Navigate to the test screen right after assignment (as a preview/mock test)
//       Future.delayed(const Duration(milliseconds: 500), () {
//         if (mounted) {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => AptitudeTestScreen(
//                 applicantName: name,
//                 docId: docId,
//                 onSubmit: _handleAptitudeTestSubmission, // Pass the new handler
//               ),
//             ),
//           );
//         }
//       });

//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to assign test: $e', color: Colors.red);
//     }
//   }

//   Future<void> _openExternalLink(String url) async {
//     final uri = Uri.tryParse(url);
//     if (uri != null && await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       _showSnack('Could not launch link: $url', color: Colors.red);
//     }
//   }

//   // --- NEW: Schedule Interview Dialog and Logic ---
//   Future<void> _scheduleInterview(String docId, String name) async {
//     final linkController = TextEditingController();
//     DateTime? selectedDate = DateTime.now();
//     TimeOfDay? selectedTime = TimeOfDay.now();

//     await showDialog(
//       context: context,
//       builder: (ctx) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             Future<void> _selectDate() async {
//               final DateTime? picked = await showDatePicker(
//                 context: context,
//                 initialDate: selectedDate ?? DateTime.now(),
//                 firstDate: DateTime.now(),
//                 lastDate: DateTime(2030),
//                 builder: (context, child) {
//                   return Theme(
//                     data: ThemeData(colorScheme: ColorScheme.light(primary: Theme.of(context).primaryColor)),
//                     child: child!,
//                   );
//                 },
//               );
//               if (picked != null) {
//                 setState(() => selectedDate = picked);
//               }
//             }

//             Future<void> _selectTime() async {
//               final TimeOfDay? picked = await showTimePicker(
//                 context: context,
//                 initialTime: selectedTime ?? TimeOfDay.now(),
//                 builder: (context, child) {
//                   return Theme(
//                     data: ThemeData(colorScheme: ColorScheme.light(primary: Theme.of(context).primaryColor)),
//                     child: child!,
//                   );
//                 },
//               );
//               if (picked != null) {
//                 setState(() => selectedTime = picked);
//               }
//             }

//             final formattedDate = selectedDate != null
//                 ? DateFormat('EEE, MMM d, yyyy').format(selectedDate!)
//                 : 'Select Date';
//             final formattedTime = selectedTime != null
//                 ? selectedTime!.format(context)
//                 : 'Select Time';

//             return AlertDialog(
//               title: Text('Schedule Interview for $name'),
//               content: SingleChildScrollView(
//                 child: ListBody(
//                   children: <Widget>[
//                     const Text('Enter Zoom/Meeting Link:'),
//                     const SizedBox(height: 8),
//                     TextField(
//                       controller: linkController,
//                       decoration: const InputDecoration(
//                         hintText: 'e.g., https://zoom.us/j/1234567890',
//                         border: OutlineInputBorder(),
//                         isDense: true,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     const Text('Interview Date & Time:', style: TextStyle(fontWeight: FontWeight.bold)),
//                     const SizedBox(height: 10),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ElevatedButton.icon(
//                             onPressed: _selectDate,
//                             icon: const Icon(Icons.calendar_today, size: 18),
//                             label: Text(formattedDate, overflow: TextOverflow.ellipsis),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: ElevatedButton.icon(
//                             onPressed: _selectTime,
//                             icon: const Icon(Icons.access_time, size: 18),
//                             label: Text(formattedTime, overflow: TextOverflow.ellipsis),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               actions: <Widget>[
//                 TextButton(
//                   child: const Text('Cancel'),
//                   onPressed: () => Navigator.of(ctx).pop(),
//                 ),
//                 TextButton(
//                   style: TextButton.styleFrom(foregroundColor: Colors.indigo),
//                   child: const Text('Schedule'),
//                   onPressed: () async {
//                     if (linkController.text.trim().isEmpty || selectedDate == null || selectedTime == null) {
//                       _showSnack('Please fill in all details.', color: Colors.orange);
//                       return;
//                     }

//                     // Combine Date and Time
//                     final interviewDateTime = DateTime(
//                       selectedDate!.year,
//                       selectedDate!.month,
//                       selectedDate!.day,
//                       selectedTime!.hour,
//                       selectedTime!.minute,
//                     );

//                     try {
//                       await FirebaseFirestore.instance.collection('job_applications').doc(docId).update({
//                         'status': 'interview',
//                         'interviewLink': linkController.text.trim(),
//                         'interviewDateTime': interviewDateTime,
//                       });
//                       if (mounted) {
//                         Navigator.of(ctx).pop();
//                         _showSnack('Interview scheduled for $name. Status updated.', color: Colors.deepPurple);
//                       }
//                     } catch (e) {
//                       if (mounted) {
//                         Navigator.of(ctx).pop();
//                         _showSnack('Scheduling failed: $e', color: Colors.red);
//                       }
//                     }
//                   },
//                 ),
//               ],
//             );
//           },
//         );
//       },
//     );
//   }

//   // --- MODIFIED: _updateStatus to remove redundant interview launch ---
//   Future<void> _updateStatus(String docId, String newStatus, String name) async {
//     try {
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({'status': newStatus});
//       if (!mounted) return;

//       _showSnack('$name → ${toTitleCase(newStatus)}', color: _statusColor(newStatus));

//       // ONLY Launch Interview Simulator when status is set to 'interview'
//       // AND if it wasn't triggered by the schedule flow (for simulation consistency)
//       if (newStatus == 'interview') {
//         Future.delayed(const Duration(milliseconds: 500), () {
//             if (mounted) {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => InterviewScreen(applicantName: name)),
//                 );
//             }
//         });
//       }

//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Update failed: $e', color: Colors.red);
//     }
//   }

//   void _confirmReject(String docId, String name) {
//     showDialog(
//       context: context,
//       builder: (ctx) => AlertDialog(
//         title: const Text('Reject Applicant?'),
//         content: Text('Are you sure you want to reject $name?'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
//           TextButton(
//             style: TextButton.styleFrom(foregroundColor: Colors.red),
//             onPressed: () {
//               Navigator.pop(ctx);
//               _updateStatus(docId, 'rejected', name);
//             },
//             child: const Text('Reject'),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _statusColor(String status) {
//     switch (status) {
//       case 'submitted': return Colors.blue;
//       case 'under_review': return Colors.orange;
//       case 'shortlisted': return Colors.green;
//       case 'test_assigned': return Colors.purple;
//       case 'interview': return Colors.deepPurple;
//       case 'rejected': return Colors.red;
//       default: return Colors.grey;
//     }
//   }

//   // --- MODIFIED: _buildMenu to call the new logic ---
//   Widget _buildMenu(String docId, String name, String currentStatus) {
//     return PopupMenuButton<String>(
//       icon: const Icon(Icons.more_vert, color: Colors.grey),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       itemBuilder: (_) => [
//         // Assign Test is typically done after initial review/shortlist
//         if (currentStatus != 'test_assigned' && currentStatus != 'interview' && currentStatus != 'rejected')
//           _menuItem('Assign Test', Icons.assignment, Colors.purple, 'assign_test', currentStatus),

//         // Schedule Interview: Can be done after test or manual shortlist
//         if (currentStatus == 'shortlisted' || currentStatus == 'test_assigned')
//            _menuItem('Schedule Interview', Icons.schedule, Colors.deepPurple, 'schedule_interview', currentStatus),

//         if (currentStatus == 'shortlisted' || currentStatus == 'test_assigned' || currentStatus == 'submitted') const PopupMenuDivider(),

//         _menuItem('Under Review', Icons.remove_red_eye_outlined, Colors.orange, 'under_review', currentStatus),
//         _menuItem('Shortlist', Icons.check_circle_outline, Colors.green, 'shortlisted', currentStatus),
//         _menuItem('Start Interview', Icons.videocam, Colors.deepPurple, 'interview', currentStatus), // Direct launch for simulation
//         const PopupMenuDivider(),
//         _menuItem('Reject', Icons.close, Colors.red, 'rejected', currentStatus),
//       ],
//       onSelected: (value) {
//         if (value == 'rejected') {
//           _confirmReject(docId, name);
//         } else if (value == 'assign_test') {
//           _assignAptitudeTest(docId, name);
//         } else if (value == 'schedule_interview') { // NEW: Handle scheduling
//           _scheduleInterview(docId, name);
//         } else {
//           _updateStatus(docId, value, name);
//         }
//       },
//     );
//   }

//   PopupMenuItem<String> _menuItem(String title, IconData icon, Color color, String value, String cur) {
//     final active = cur == value;
//     return PopupMenuItem<String>(
//       value: value,
//       // Allow selecting current status if it's 'test_assigned' or 'shortlisted'
//       // because we want to enable 'Schedule Interview' regardless of current status for those steps.
//       enabled: !active || value == 'schedule_interview',
//       child: Row(
//         children: [
//           Icon(icon, size: 18, color: active ? Colors.grey : color),
//           const SizedBox(width: 12),
//           Text(title, style: TextStyle(color: active && value != 'schedule_interview' ? Colors.grey : Colors.black87, fontWeight: FontWeight.w500)),
//         ],
//       ),
//     );
//   }

//   Widget _buildTestResults(Map<String, dynamic> data) {
//     final score = data['aptitudeTestScore'] as int?;
//     final total = data['aptitudeTestTotal'] as int?;
//     final passed = data['aptitudeTestPassed'] as bool?;
//     final submittedAt = (data['testSubmittedAt'] as Timestamp?)?.toDate();

//     if (score == null || total == null || submittedAt == null) {
//       return const SizedBox.shrink();
//     }
//     final color = passed == true ? Colors.green.shade700 : Colors.red.shade700;
//     final bgColor = passed == true ? Colors.green.shade50 : Colors.red.shade50;
//     final statusText = passed == true ? 'PASSED' : 'FAILED';
//     final formattedDate = DateFormat('MMM dd, h:mm a').format(submittedAt);

//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10), border: Border.all(color: color.withOpacity(0.5))),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text('APTITUDE TEST RESULTS', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(5)),
//                 child: Text(statusText, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.military_tech, size: 16, color: color),
//               const SizedBox(width: 8),
//               Text('Score: $score / $total', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: color)),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text('Submitted: $formattedDate', style: TextStyle(fontSize: 11, color: color.withOpacity(0.8))),
//         ],
//       ),
//     );
//   }

//   // --- NEW: Interview Schedule Card ---
//   Widget _buildInterviewSchedule(Map<String, dynamic> data) {
//     final interviewLink = data['interviewLink'] as String?;
//     final interviewDateTime = (data['interviewDateTime'] as Timestamp?)?.toDate();

//     if (interviewLink == null || interviewDateTime == null) {
//       return const SizedBox.shrink();
//     }

//     final formattedDate = DateFormat('EEE, MMM dd, yyyy').format(interviewDateTime);
//     final formattedTime = DateFormat('h:mm a').format(interviewDateTime);

//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.deepPurple.shade50,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: Colors.deepPurple.shade100)
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text('SCHEDULED INTERVIEW', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.calendar_month, size: 16, color: Colors.deepPurple.shade700),
//               const SizedBox(width: 8),
//               Text('$formattedDate at $formattedTime', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.deepPurple.shade700)),
//             ],
//           ),
//           const SizedBox(height: 4),
//           InkWell(
//             onTap: () => _openExternalLink(interviewLink),
//             child: Row(
//               children: [
//                 Icon(Icons.link, size: 16, color: Colors.blue.shade700),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     interviewLink,
//                     style: TextStyle(fontSize: 13, color: Colors.blue.shade700, decoration: TextDecoration.underline),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 Icon(Icons.open_in_new, color: Colors.blue.shade700, size: 14),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicants', style: TextStyle(fontSize: 27)),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.info_outline),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder: (ctx) => AlertDialog(
//                   title: const Text('Firestore Index Requirement'),
//                   content: const Text(
//                     "If the list fails to load when filtering (e.g., on 'Submitted' tab), please copy the error link from the console and paste it into your browser to create the required Firebase composite index. The app is waiting for this external index to be built.",
//                   ),
//                   actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
//                 ),
//               );
//             },
//             tooltip: 'Index Info',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.grey[50],
//             child: TextField(
//               onChanged: (v) => setState(() => searchQuery = v.toLowerCase()),
//               decoration: InputDecoration(
//                 hintText: 'Search by name or phone...',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
//                 filled: true,
//                 fillColor: Colors.white,
//               ),
//             ),
//           ),

//           // Tabs
//           Container(
//             height: 56,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: tabs.length,
//               itemBuilder: (ctx, i) {
//                 final tab = tabs[i];
//                 final display = tab == 'All' ? 'All' : toTitleCase(tab);
//                 final selected = selectedTab == tab;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: ChoiceChip(
//                     label: Text(display),
//                     selected: selected,
//                     onSelected: (_) => setState(() => selectedTab = tab),
//                     selectedColor: const Color.fromARGB(255, 21, 57, 103),
//                     labelStyle: TextStyle(color: selected ? Colors.white : Colors.grey[700], fontWeight: FontWeight.w600),
//                     backgroundColor: Colors.grey[200],
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                   ),
//                 );
//               },
//             ),
//           ),

//           // List
//           Expanded(
//             child: StreamBuilder<QuerySnapshot>(
//               stream: filteredStream,
//               builder: (context, snapshot) {
//                 if (snapshot.connectionState == ConnectionState.waiting) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 if (snapshot.hasError) {
//                   final errorMessage = snapshot.error.toString();
//                   if (errorMessage.contains('failed-precondition') || errorMessage.contains('The query requires an index')) {
//                     final indexLinkMatch = RegExp(r'https://console\.firebase\.google\.com/v1/r/project/[^ \]]+').firstMatch(errorMessage)?.group(0);
//                     final linkToOpen = indexLinkMatch ?? "https://console.firebase.google.com/project/educourse-becce/firestore/indexes";

//                     return Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(24.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.error, size: 40, color: Colors.red),
//                             const SizedBox(height: 10),
//                             Text('FIREBASE INDEX ERROR:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.red.shade700)),
//                             const SizedBox(height: 5),
//                             const Text(
//                               'The query filter/sort combination requires a composite index. Please create the index in the Firebase Console and restart the app.',
//                               textAlign: TextAlign.center,
//                               style: TextStyle(fontSize: 14, color: Colors.black87),
//                             ),
//                             const SizedBox(height: 10),
//                             TextButton(
//                               onPressed: () async {
//                                 final uri = Uri.parse(linkToOpen);
//                                 if (await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//                                   _showSnack("Opening Firebase Index Console...", color: Colors.orange);
//                                 }
//                               },
//                               child: const Text("Open Firebase Index Console", style: TextStyle(color: Colors.blue)),
//                             )
//                           ],
//                         ),
//                       ),
//                     );
//                   }
//                   return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.red)));
//                 }

//                 if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                   return Center(child: Text('No applicants in "${toTitleCase(selectedTab)}"'));
//                 }

//                 final docs = snapshot.data!.docs.where((doc) {
//                   final data = doc.data()! as Map<String, dynamic>;
//                   final name = (data['studentName'] ?? '').toString().toLowerCase();
//                   final phone = (data['studentPhone'] ?? '').toString();
//                   return name.contains(searchQuery) || phone.contains(searchQuery);
//                 }).toList();

//                 if (docs.isEmpty && searchQuery.isNotEmpty) {
//                   return const Center(child: Text('No match found'));
//                 }

//                 return ListView.builder(
//                   padding: const EdgeInsets.all(16),
//                   itemCount: docs.length,
//                   itemBuilder: (ctx, idx) {
//                     final doc = docs[idx];
//                     final data = doc.data()! as Map<String, dynamic>;
//                     final name = data['studentName'] ?? 'Unknown';
//                     final phone = data['studentPhone'] ?? 'N/A';
//                     final appliedAt = (data['appliedAt'] as Timestamp?)?.toDate() ?? DateTime.now();
//                     final jobId = data['jobId']?.toString() ?? 'N/A';
//                     final status = data['status'] ?? 'submitted';
//                     final resumeUrl = data['resumeUrl']?.toString().trim() ?? '';
//                     final docId = doc.id;
//                     final testId = data['aptitudeTestId']?.toString().trim() ?? '';
//                     final aptitudeTestScore = data['aptitudeTestScore'] as int?;
//                     final avatar = name.isNotEmpty ? name[0].toUpperCase() : 'A';
//                     final statusColor = _statusColor(status);
//                     final statusText = toTitleCase(status);

//                     return Card(
//                       elevation: 4,
//                       margin: const EdgeInsets.only(bottom: 16),
//                       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//                       child: Container(
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           gradient: LinearGradient(colors: [Colors.white, statusColor.withOpacity(0.05)], begin: Alignment.topLeft, end: Alignment.bottomRight),
//                         ),
//                         padding: const EdgeInsets.all(18),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 CircleAvatar(radius: 28, backgroundColor: statusColor.withOpacity(0.2), child: Text(avatar, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: statusColor))),
//                                 const SizedBox(width: 14),
//                                 Expanded(
//                                   child: Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text(name, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
//                                       Text('Job ID: ${jobId.length > 8 ? jobId.substring(0, 8) + '...' : jobId}', style: TextStyle(fontSize: 13, color: Colors.grey[600])),
//                                     ],
//                                   ),
//                                 ),
//                                 Padding(padding: const EdgeInsets.only(top: 4), child: _buildMenu(docId, name, status)),
//                                 const SizedBox(width: 8),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                                   decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
//                                   child: Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12)),
//                                 ),
//                               ],
//                             ),
//                             const SizedBox(height: 16),
//                             Row(children: [const Icon(Icons.calendar_today, size: 16, color: Colors.grey), const SizedBox(width: 6), Text('Applied: ${DateFormat('MMM dd, yyyy • h:mm a').format(appliedAt)}', style: const TextStyle(fontSize: 13))]),
//                             const SizedBox(height: 6),
//                             Row(children: [const Icon(Icons.phone, size: 16, color: Colors.grey), const SizedBox(width: 6), Text('Phone: $phone', style: const TextStyle(fontSize: 13))]),

//                             // --- NEW CARDS INTEGRATION ---
//                             if (aptitudeTestScore != null) _buildTestResults(data),
//                             _buildInterviewSchedule(data),
//                             // --- END NEW CARDS INTEGRATION ---

//                             if (testId.isNotEmpty && aptitudeTestScore == null) ...[
//                               const SizedBox(height: 16),
//                               InkWell(
//                                 onTap: () {
//                                   if (testId.startsWith('http') || testId.contains('.')) {
//                                     _openExternalLink(testId);
//                                   } else {
//                                     // Modified: Pass the submission handler to the AptitudeTestScreen
//                                     Navigator.push(context, MaterialPageRoute(builder: (_) => AptitudeTestScreen(applicantName: name, docId: docId, onSubmit: _handleAptitudeTestSubmission)));
//                                   }
//                                 },
//                                 child: Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   decoration: BoxDecoration(color: Colors.purple.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.purple.shade100)),
//                                   child: Row(
//                                     mainAxisSize: MainAxisSize.max,
//                                     children: [
//                                       const Icon(Icons.assignment, color: Colors.purple, size: 20),
//                                       const SizedBox(width: 8),
//                                       Expanded(
//                                         child: Text(
//                                           testId == 'internal_test' ? 'Internal Test Assigned (Preview)' : 'External Link: ${testId.length > 30 ? '${testId.substring(0, 27)}...' : testId}',
//                                           overflow: TextOverflow.ellipsis,
//                                           style: TextStyle(color: Colors.purple[700], fontWeight: FontWeight.w600, fontSize: 13),
//                                         ),
//                                       ),
//                                       const Icon(Icons.open_in_new, color: Colors.purple, size: 16),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ] else if (resumeUrl.isNotEmpty) ...[
//                               const SizedBox(height: 16),
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   InkWell(
//                                     onTap: () => _openResume(resumeUrl),
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                       decoration: BoxDecoration(color: Colors.red.shade50, borderRadius: BorderRadius.circular(8), border: Border.all(color: Colors.red.shade100)),
//                                       child: Row(
//                                         mainAxisSize: MainAxisSize.min,
//                                         children: [
//                                           const Icon(Icons.picture_as_pdf, color: Colors.red, size: 20),
//                                           const SizedBox(width: 8),
//                                           Text('Open Resume PDF', style: TextStyle(color: Colors.red[700], fontWeight: FontWeight.w600)),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text('URL: ${resumeUrl.length > 50 ? '${resumeUrl.substring(0, 50)}...' : resumeUrl}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
//                                 ],
//                               ),
//                             ] else ...[
//                               const SizedBox(height: 16),
//                               Text('No resume available', style: TextStyle(fontSize: 12, color: Colors.grey[600], fontStyle: FontStyle.italic)),
//                             ],
//                           ],
//                         ),
//                       ),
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
/*************below code is working ****************** */

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'dart:async';

// // FIX: Define the required constant for test submission logic
// const String _currentStudentId = "current_student_uid_12345";

// // ====================================================================
// // HELPER FUNCTIONS
// // ====================================================================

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

// // ====================================================================
// // APTITUDE TEST DATA (15 Questions)
// // ====================================================================
// const List<Map<String, dynamic>> aptitudeTestQuestions = [
//   // --- Quantitative Aptitude (5 Questions) ---
//   {
//     'question':
//         'If 6 men can complete a work in 10 days, how many days will 15 men take to complete the same work?',
//     'options': ['4 days', '5 days', '3 days', '6 days'],
//     'correct_index': 0,
//   },
//   {
//     'question': 'What is the sum of the first 20 odd natural numbers?',
//     'options': ['400', '210', '420', '390'],
//     'correct_index': 0,
//   },
//   {
//     'question':
//         'A train 150m long is running at a speed of 60 km/hr. How long does it take to pass a pole?',
//     'options': ['8 seconds', '9 seconds', '10 seconds', '12 seconds'],
//     'correct_index': 1,
//   },
//   {
//     'question': 'Find the odd one out: 3, 5, 7, 9, 11, 13.',
//     'options': ['5', '7', '9', '13'],
//     'correct_index': 2,
//   },
//   {
//     'question':
//         'A product is sold for ₹1200 at a profit of 20%. What was the cost price?',
//     'options': ['₹1000', '₹960', '₹1100', '₹1080'],
//     'correct_index': 0,
//   },

//   // --- Logical Reasoning (5 Questions) ---
//   {
//     'question':
//         'Which word does NOT belong with the others: Index, Glossary, Chapter, Book',
//     'options': ['Index', 'Glossary', 'Chapter', 'Book'],
//     'correct_index': 3,
//   },
//   {
//     'question':
//         'Look at this series: 2, 6, 18, 54, ... What number should come next?',
//     'options': ['108', '162', '175', '216'],
//     'correct_index': 1,
//   },
//   {
//     'question':
//         'If "APPLE" is coded as 255125 (A=1, B=2...), what is the code for "GRAPE"?',
//     'options': ['718165', '718165', '7181165', '718165'],
//     'correct_index': 0,
//   },
//   {
//     'question': 'SCD, TEF, UGH, ___, WKL. What comes next?',
//     'options': ['CMN', 'VIJ', 'IJT', 'XYZ'],
//     'correct_index': 1,
//   },
//   {
//     'question':
//         'Pointing to a woman, a man said, "She is the only daughter of the mother of my mother." Who is the woman to the man?',
//     'options': ['Sister', 'Mother', 'Aunt', 'Cousin'],
//     'correct_index': 2,
//   },

//   // --- Verbal Ability (5 Questions) ---
//   {
//     'question':
//         'Choose the word most nearly **opposite** in meaning to **PERILOUS**.',
//     'options': ['Hazardous', 'Safe', 'Risky', 'Difficult'],
//     'correct_index': 1,
//   },
//   {
//     'question':
//         'Select the pair that expresses a similar relationship: **PETAL : FLOWER**',
//     'options': [
//       'Salt : Pepper',
//       'Engine : Car',
//       'Tire : Bicycle',
//       'Base : Ball',
//     ],
//     'correct_index': 1,
//   },
//   {
//     'question':
//         'Fill in the blank: The committee’s decision was _______ by the board.',
//     'options': ['ratified', 'denied', 'delayed', 'intervened'],
//     'correct_index': 0,
//   },
//   {
//     'question': 'Identify the correctly spelled word.',
//     'options': ['Maintanence', 'Maintinance', 'Maintenance', 'Maintenence'],
//     'correct_index': 2,
//   },
//   {
//     'question':
//         'Choose the part of the sentence that has an error: Despite of (A) / working hard (B) / he failed (C) / in the exam (D).',
//     'options': ['(A)', '(B)', '(C)', '(D)'],
//     'correct_index': 0,
//   },
// ];

// // ====================================================================
// // APTITUDE TEST SCREEN
// // ====================================================================

// class AptitudeTestScreen extends StatefulWidget {
//   final String applicantName;
//   final String docId;

//   const AptitudeTestScreen({
//     super.key,
//     required this.applicantName,
//     required this.docId,
//   });

//   @override
//   State<AptitudeTestScreen> createState() => _AptitudeTestScreenState();
// }

// class _AptitudeTestScreenState extends State<AptitudeTestScreen> {
//   // Map to store user responses: {questionIndex: selectedOptionIndex}
//   final Map<int, int> _userResponses = {};
//   int _currentQuestionIndex = 0;
//   bool _testCompleted = false;
//   bool _isSubmitting = false;

//   // --- TIMER LOGIC VARIABLES ---
//   final int _testDurationMinutes = 10; // 10 minutes for the test
//   late Timer _timer;
//   late int _secondsRemaining;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize responses map
//     for (int i = 0; i < aptitudeTestQuestions.length; i++) {
//       _userResponses[i] = -1; // -1 means un-answered
//     }

//     _secondsRemaining = _testDurationMinutes * 60;
//     _startTimer(); // Start the timer when the screen loads
//   }

//   @override
//   void dispose() {
//     _timer.cancel(); // CRITICAL: Stop the timer when the widget is removed
//     super.dispose();
//   }

//   // Helper to format remaining time
//   String _formatDuration(int totalSeconds) {
//     final minutes = (totalSeconds ~/ 60).toString().padLeft(2, '0');
//     final seconds = (totalSeconds % 60).toString().padLeft(2, '0');
//     return '$minutes:$seconds';
//   }

//   void _startTimer() {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (!mounted || _testCompleted || _isSubmitting) {
//         timer.cancel();
//         return;
//       }
//       setState(() {
//         if (_secondsRemaining > 0) {
//           _secondsRemaining--;
//         } else {
//           timer.cancel();
//           // Auto-submit test when time is up
//           _submitTest(isTimeUp: true);
//         }
//       });
//     });
//   }

//   void _selectAnswer(int optionIndex) {
//     if (_isSubmitting) return;
//     setState(() {
//       _userResponses[_currentQuestionIndex] = optionIndex;
//     });
//   }

//   // Next Button Logic
//   void _nextQuestion() {
//     if (_currentQuestionIndex < aptitudeTestQuestions.length - 1) {
//       setState(() {
//         _currentQuestionIndex++;
//       });
//     }
//   }

//   // Previous Button Logic
//   void _previousQuestion() {
//     if (_currentQuestionIndex > 0) {
//       setState(() {
//         _currentQuestionIndex--;
//       });
//     }
//   }

//   int _calculateScore() {
//     int score = 0;
//     for (int i = 0; i < aptitudeTestQuestions.length; i++) {
//       if (_userResponses[i] == aptitudeTestQuestions[i]['correct_index']) {
//         score++;
//       }
//     }
//     return score;
//   }

//   // Submit Button/Timer Expiration Logic
//   void _submitTest({bool isTimeUp = false}) async {
//     // If submission is already running or complete, exit
//     if (_testCompleted || _isSubmitting) return;

//     // Set state to submitting and cancel timer
//     _timer.cancel();
//     setState(() {
//       _isSubmitting = true;
//     });

//     // Show loading feedback
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           isTimeUp ? "Time expired. Submitting test..." : "Submitting test...",
//         ),
//         duration: const Duration(seconds: 5),
//         backgroundColor: Colors.blueGrey,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );

//     final score = _calculateScore();
//     final totalQuestions = aptitudeTestQuestions.length;
//     final passThreshold = totalQuestions * 0.7; // Example: 70% required
//     final passed = score >= passThreshold;

//     // Determine the next status based on results
//     final newStatus = passed ? 'interview' : 'rejected';

//     try {
//       // Update the application document using the provided docId
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(widget.docId)
//           .update({
//             'status': newStatus,
//             'aptitudeTestScore': score,
//             'aptitudeTestTotal': totalQuestions,
//             'aptitudeTestPassed': passed,
//             'testSubmittedAt': FieldValue.serverTimestamp(),
//             'submissionType': isTimeUp ? 'time_up' : 'manual',
//           });

//       if (!mounted) return;

//       setState(() {
//         _testCompleted = true;
//       });
//       // Show success message that persists slightly longer
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             "Test submitted. Score: $score/$totalQuestions. Status updated to ${toTitleCase(newStatus)}.",
//           ),
//           duration: const Duration(seconds: 5),
//           backgroundColor: passed ? Colors.green : Colors.red,
//           behavior: SnackBarBehavior.floating,
//         ),
//       );
//     } catch (e) {
//       debugPrint('Error submitting test results: $e');
//       if (!mounted) return;
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Failed to record test results. Check Firestore access.',
//           ),
//           backgroundColor: Colors.red,
//         ),
//       );
//       setState(() {
//         _isSubmitting = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bool isLastMinute = _secondsRemaining <= 60;
//     // Timer display color scheme
//     final Color timerBgColor =
//         isLastMinute ? Colors.red.shade900 : Theme.of(context).primaryColor;
//     final Color timerFgColor = isLastMinute ? Colors.white : Colors.white;

//     if (_testCompleted) {
//       final score = _calculateScore();
//       final total = aptitudeTestQuestions.length;
//       final passed = score >= (total * 0.7);

//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('Test Results'),
//           backgroundColor: passed ? Colors.green : Colors.red,
//         ),
//         body: Center(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   passed ? Icons.check_circle_outline : Icons.cancel_outlined,
//                   size: 100,
//                   color: passed ? Colors.green : Colors.red,
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   passed
//                       ? 'Test Passed Successfully!'
//                       : 'Test Failed - Below Threshold',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 26,
//                     fontWeight: FontWeight.bold,
//                     color: passed ? Colors.green.shade800 : Colors.red.shade800,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 Text(
//                   'Your Score: $score / $total',
//                   style: const TextStyle(fontSize: 20),
//                 ),
//                 const SizedBox(height: 5),
//                 Text(
//                   'Next Status: ${toTitleCase(passed ? 'interview' : 'rejected')}',
//                   style: const TextStyle(fontSize: 16, color: Colors.grey),
//                 ),
//                 const SizedBox(height: 30),
//                 ElevatedButton.icon(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Icons.list),
//                   label: const Text('Return to Applicant List'),
//                   style: ElevatedButton.styleFrom(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 12,
//                     ),
//                     backgroundColor: Theme.of(context).primaryColor,
//                     foregroundColor: Colors.white,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       );
//     }

//     final currentQuestion = aptitudeTestQuestions[_currentQuestionIndex];
//     final selectedOption = _userResponses[_currentQuestionIndex];

//     return WillPopScope(
//       onWillPop:
//           () async => false, // Prevent physical back button use during test
//       child: Scaffold(
//         appBar: AppBar(
//           title: Text('${widget.applicantName} Aptitude Test'),
//           automaticallyImplyLeading: false, // Prevent navigation away
//           actions: [
//             Padding(
//               padding: const EdgeInsets.only(right: 16.0),
//               child: Center(
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 10,
//                     vertical: 4,
//                   ),
//                   decoration: BoxDecoration(
//                     color: timerBgColor,
//                     border: Border.all(color: Colors.white),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Row(
//                     children: [
//                       Icon(Icons.timer, color: timerFgColor),
//                       const SizedBox(width: 4),
//                       Text(
//                         _formatDuration(_secondsRemaining),
//                         style: TextStyle(
//                           color: timerFgColor,
//                           fontWeight: FontWeight.bold,
//                           fontSize: 16,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Progress Indicator (Question Number Display)
//               LinearProgressIndicator(
//                 value:
//                     (_currentQuestionIndex + 1) / aptitudeTestQuestions.length,
//                 backgroundColor: Colors.grey[300],
//                 color: Theme.of(context).primaryColor,
//               ),
//               const SizedBox(height: 8),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     'Question ${_currentQuestionIndex + 1} of ${aptitudeTestQuestions.length}',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: Colors.grey[700],
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ),
//               const Divider(height: 20),

//               // Question Text
//               Card(
//                 elevation: 4,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Text(
//                     currentQuestion['question'],
//                     style: const TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Options List
//               Expanded(
//                 child: ListView.builder(
//                   itemCount: currentQuestion['options'].length,
//                   itemBuilder: (context, optionIndex) {
//                     final optionText = currentQuestion['options'][optionIndex];
//                     final isSelected = selectedOption == optionIndex;

//                     return Card(
//                       elevation: isSelected ? 4 : 1,
//                       margin: const EdgeInsets.symmetric(vertical: 8),
//                       child: ListTile(
//                         tileColor:
//                             isSelected
//                                 ? Theme.of(
//                                   context,
//                                 ).primaryColor.withOpacity(0.1)
//                                 : Colors.white,
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(8),
//                           side: BorderSide(
//                             color:
//                                 isSelected
//                                     ? Theme.of(context).primaryColor
//                                     : Colors.grey.shade300,
//                             width: 1.5,
//                           ),
//                         ),
//                         title: Text(optionText),
//                         leading: Radio<int>(
//                           value: optionIndex,
//                           groupValue: selectedOption,
//                           onChanged: (int? value) {
//                             if (value != null) {
//                               _selectAnswer(value);
//                             }
//                           },
//                         ),
//                         onTap: () => _selectAnswer(optionIndex),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               // Navigation Buttons (Previous, Next, Submit)
//               Padding(
//                 padding: const EdgeInsets.only(top: 8.0),
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     TextButton.icon(
//                       // Previous button logic
//                       onPressed:
//                           _currentQuestionIndex > 0 && !_isSubmitting
//                               ? _previousQuestion
//                               : null,
//                       icon: const Icon(Icons.arrow_back),
//                       label: const Text('Previous'),
//                     ),

//                     if (_currentQuestionIndex <
//                         aptitudeTestQuestions.length - 1)
//                       // Next button logic
//                       ElevatedButton.icon(
//                         onPressed:
//                             selectedOption != -1 && !_isSubmitting
//                                 ? _nextQuestion
//                                 : null,
//                         icon: const Icon(Icons.arrow_forward),
//                         label: const Text('Next'),
//                       )
//                     else
//                       // Submit button logic (Visible only on the last question)
//                       ElevatedButton.icon(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.green,
//                           foregroundColor: Colors.white,
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 24,
//                             vertical: 12,
//                           ),
//                         ),
//                         // Submit logic runs only if an option is selected and not already submitting
//                         onPressed:
//                             selectedOption != -1 && !_isSubmitting
//                                 ? _submitTest
//                                 : null,
//                         icon:
//                             _isSubmitting
//                                 ? const SizedBox(
//                                   width: 16,
//                                   height: 16,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                                 : const Icon(Icons.done_all),
//                         label: Text(
//                           _isSubmitting ? 'Submitting...' : 'Submit Test',
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================================
// // INTERVIEW SIMULATOR
// // ====================================================================

// enum QuestionType { mcq, code, text }

// enum InterviewStep { welcome, interview, review, completed }

// class Option {
//   final String label;
//   final String value;
//   Option({required this.label, required this.value});
// }

// class Question {
//   final String id;
//   final QuestionType type;
//   final String text;
//   final List<Option> options;
//   final int? maxlength;
//   final bool required;

//   Question({
//     required this.id,
//     required this.type,
//     required this.text,
//     this.options = const [],
//     this.maxlength,
//     required this.required,
//   });
// }

// final List<Question> interviewQuestions = [
//   Question(
//     id: 'q1',
//     type: QuestionType.mcq,
//     text:
//         'Which of the following is NOT a fundamental principle of object-oriented programming (OOP)?',
//     options: [
//       Option(label: 'A. Encapsulation', value: 'encapsulation'),
//       Option(label: 'B. Inheritance', value: 'inheritance'),
//       Option(label: 'C. Polymorphism', value: 'polymorphism'),
//       Option(label: 'D. Recursion', value: 'recursion'),
//     ],
//     required: true,
//   ),
//   Question(
//     id: 'q2',
//     type: QuestionType.code,
//     text:
//         'Write a Dart function called `reverseString` that takes a string as input and returns the string reversed. Write your complete, commented code below.',
//     required: true,
//   ),
//   Question(
//     id: 'q3',
//     type: QuestionType.text,
//     text:
//         'Describe a complex technical challenge you faced and how you successfully resolved it. (Max 500 characters)',
//     maxlength: 500,
//     required: true,
//   ),
//   Question(
//     id: 'q4',
//     type: QuestionType.mcq,
//     text: 'In web development, what does the acronym "CORS" stand for?',
//     options: [
//       Option(
//         label: 'A. Client-Origin Resource Sharing',
//         value: 'client_origin',
//       ),
//       Option(
//         label: 'B. Cross-Origin Request Scripting',
//         value: 'request_scripting',
//       ),
//       Option(
//         label: 'C. Cross-Origin Resource Sharing',
//         value: 'resource_sharing',
//       ),
//       Option(
//         label: 'D. Content-Ordering Response System',
//         value: 'content_ordering',
//       ),
//     ],
//     required: true,
//   ),
// ];

// class InterviewScreen extends StatefulWidget {
//   final String applicantName;
//   const InterviewScreen({super.key, required this.applicantName});

//   @override
//   State<InterviewScreen> createState() => _InterviewScreenState();
// }

// class _InterviewScreenState extends State<InterviewScreen> {
//   InterviewStep currentStep = InterviewStep.welcome;
//   int currentQuestionIndex = 0;
//   Map<String, String> answers = {};
//   DateTime? startTime;
//   DateTime? endTime;
//   Timer? _timer;
//   Duration _elapsedTime = Duration.zero;

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   void dispose() {
//     _timer?.cancel();
//     super.dispose();
//   }

//   String _formatDuration(Duration duration) {
//     String twoDigits(int n) => n.toString().padLeft(2, "0");
//     String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
//     String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
//     return "${twoDigits(duration.inHours)}h ${twoDigitMinutes}m ${twoDigitSeconds}s";
//   }

//   void _startTimer() {
//     _timer?.cancel();
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (currentStep == InterviewStep.interview && startTime != null) {
//         setState(() {
//           _elapsedTime = DateTime.now().difference(startTime!);
//         });
//       } else {
//         timer.cancel();
//       }
//     });
//   }

//   void startInterview() {
//     setState(() {
//       startTime = DateTime.now();
//       _elapsedTime = Duration.zero;
//       currentStep = InterviewStep.interview;
//       currentQuestionIndex = 0;
//     });
//     _startTimer();
//   }

//   void handleAnswerChange(String questionId, String value) {
//     setState(() {
//       answers[questionId] = value;
//     });
//   }

//   void nextQuestion() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     if (currentQ.required && (answers[currentQ.id] ?? '').trim().isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please provide an answer before proceeding.'),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
//     if (currentQuestionIndex < interviewQuestions.length - 1) {
//       setState(() {
//         currentQuestionIndex++;
//       });
//     } else {
//       setState(() {
//         endTime = DateTime.now();
//         currentStep = InterviewStep.review;
//       });
//       _timer?.cancel();
//     }
//   }

//   void submitInterview() {
//     setState(() {
//       currentStep = InterviewStep.completed;
//     });
//     Future.delayed(const Duration(seconds: 3), () {
//       if (mounted) Navigator.pop(context);
//     });
//   }

//   Widget _buildWelcomeScreen() {
//     return SingleChildScrollView(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Interview Simulation for ${widget.applicantName}',
//               style: TextStyle(
//                 fontSize: 28,
//                 fontWeight: FontWeight.w800,
//                 color: Colors.indigo,
//               ),
//             ),
//             const SizedBox(height: 16),
//             const Text(
//               'This assessment simulates the initial screening interview for the applicant. Start the test when ready.',
//               style: TextStyle(fontSize: 16, color: Colors.black54),
//             ),
//             const SizedBox(height: 32),
//             Center(
//               child: ElevatedButton(
//                 onPressed: startInterview,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.indigo.shade600,
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 40,
//                     vertical: 15,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   elevation: 5,
//                 ),
//                 child: const Text(
//                   'Start Interview',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildQuestionInput(Question q) {
//     String currentAnswer = answers[q.id] ?? '';
//     switch (q.type) {
//       case QuestionType.mcq:
//         return Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               q.text,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 16),
//             ...q.options.map((option) {
//               return Padding(
//                 padding: const EdgeInsets.only(bottom: 8.0),
//                 child: RadioListTile<String>(
//                   title: Text(
//                     option.label,
//                     style: const TextStyle(fontSize: 16),
//                   ),
//                   value: option.value,
//                   groupValue: currentAnswer,
//                   onChanged: (value) => handleAnswerChange(q.id, value!),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12.0),
//                   ),
//                   tileColor:
//                       currentAnswer == option.value
//                           ? Colors.indigo.shade50
//                           : Colors.grey.shade50,
//                   activeColor: Colors.indigo,
//                   contentPadding: const EdgeInsets.symmetric(
//                     vertical: 4.0,
//                     horizontal: 16.0,
//                   ),
//                 ),
//               );
//             }).toList(),
//           ],
//         );

//       case QuestionType.code:
//         final controller = TextEditingController(text: currentAnswer);
//         controller.addListener(() {
//           handleAnswerChange(q.id, controller.text);
//         });
//         return Column(
//           key: ValueKey(q.id),
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               q.text,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 16),
//             Container(
//               decoration: BoxDecoration(
//                 color: const Color(0xFF1E1E1E),
//                 borderRadius: BorderRadius.circular(8.0),
//                 border: Border.all(color: Colors.grey.shade800),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(12.0),
//                 child: TextField(
//                   controller: controller,
//                   maxLines: 10,
//                   minLines: 10,
//                   keyboardType: TextInputType.multiline,
//                   style: const TextStyle(
//                     color: Color(0xFFD4D4D4),
//                     fontFamily: 'Consolas',
//                     fontSize: 14,
//                   ),
//                   decoration: const InputDecoration(
//                     hintText: '// Write your function here...',
//                     hintStyle: TextStyle(color: Colors.grey),
//                     border: InputBorder.none,
//                     isDense: true,
//                     contentPadding: EdgeInsets.zero,
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );

//       case QuestionType.text:
//         final controller = TextEditingController(text: currentAnswer);
//         controller.addListener(() {
//           handleAnswerChange(q.id, controller.text);
//         });
//         final currentLength = currentAnswer.length;
//         return Column(
//           key: ValueKey(q.id),
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               q.text,
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//             ),
//             const SizedBox(height: 16),
//             TextField(
//               controller: controller,
//               maxLength: q.maxlength,
//               maxLines: 5,
//               minLines: 5,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: BorderSide(color: Colors.grey.shade300),
//                 ),
//                 focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8.0),
//                   borderSide: const BorderSide(
//                     color: Colors.indigo,
//                     width: 2.0,
//                   ),
//                 ),
//                 hintText: 'Type your response here...',
//                 counterText:
//                     'Characters remaining: ${q.maxlength! - currentLength}',
//                 counterStyle: const TextStyle(color: Colors.black54),
//               ),
//             ),
//           ],
//         );
//     }
//   }

//   Widget _buildInterviewScreen() {
//     final currentQ = interviewQuestions[currentQuestionIndex];
//     final progress = (currentQuestionIndex + 1) / interviewQuestions.length;
//     return Column(
//       children: [
//         LinearProgressIndicator(
//           value: progress,
//           backgroundColor: Colors.indigo.shade100,
//           valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
//           minHeight: 8,
//         ),
//         Expanded(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(32.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Question ${currentQuestionIndex + 1} of ${interviewQuestions.length}',
//                   style: const TextStyle(fontSize: 18, color: Colors.black54),
//                 ),
//                 const SizedBox(height: 16),
//                 _buildQuestionInput(currentQ),
//                 const SizedBox(height: 32),
//               ],
//             ),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
//           child: Align(
//             alignment: Alignment.centerRight,
//             child: ElevatedButton(
//               onPressed: nextQuestion,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.indigo.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 24,
//                   vertical: 12,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               child: Text(
//                 currentQuestionIndex == interviewQuestions.length - 1
//                     ? 'Review & Finish'
//                     : 'Next Question',
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildReviewScreen() {
//     final duration =
//         endTime != null && startTime != null
//             ? _formatDuration(endTime!.difference(startTime!))
//             : 'N/A';
//     final answeredCount =
//         answers.values.where((v) => v.trim().isNotEmpty).length;
//     return Column(
//       children: [
//         Padding(
//           padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               const Text(
//                 'Review Your Submission',
//                 style: TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.indigo,
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Card(
//                 elevation: 2,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       _reviewStat(
//                         'Answered',
//                         '$answeredCount / ${interviewQuestions.length}',
//                         answeredCount == interviewQuestions.length
//                             ? Colors.green.shade700
//                             : Colors.orange.shade700,
//                       ),
//                       _reviewStat('Time Taken', duration, Colors.black87),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 24),
//               const Text(
//                 'Details:',
//                 style: TextStyle(
//                   fontSize: 20,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black87,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         Expanded(
//           child: ListView.builder(
//             itemCount: interviewQuestions.length,
//             padding: const EdgeInsets.symmetric(horizontal: 32.0),
//             itemBuilder: (context, index) {
//               final q = interviewQuestions[index];
//               final answer = answers[q.id] ?? '';
//               return Card(
//                 margin: const EdgeInsets.only(bottom: 16.0),
//                 elevation: 1,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: ExpansionTile(
//                   tilePadding: const EdgeInsets.symmetric(
//                     horizontal: 16.0,
//                     vertical: 8.0,
//                   ),
//                   title: Text(
//                     'Q${index + 1}: ${q.text.substring(0, q.text.length > 50 ? 50 : q.text.length)}...',
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text(
//                             'Your Answer:',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.indigo,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           q.type == QuestionType.code
//                               ? Container(
//                                 width: double.infinity,
//                                 padding: const EdgeInsets.all(10.0),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFF1E1E1E),
//                                   borderRadius: BorderRadius.circular(8.0),
//                                 ),
//                                 child: Text(
//                                   answer.isEmpty ? 'No Code Provided' : answer,
//                                   style: const TextStyle(
//                                     color: Color(0xFFD4D4D4),
//                                     fontFamily: 'Consolas',
//                                     fontSize: 13,
//                                   ),
//                                 ),
//                               )
//                               : Text(
//                                 answer.isEmpty ? 'No Answer Provided' : answer,
//                                 style: TextStyle(
//                                   fontStyle:
//                                       answer.isEmpty
//                                           ? FontStyle.italic
//                                           : FontStyle.normal,
//                                 ),
//                               ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
//           child: Center(
//             child: ElevatedButton(
//               onPressed: submitInterview,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.green.shade600,
//                 foregroundColor: Colors.white,
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 40,
//                   vertical: 15,
//                 ),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 elevation: 5,
//               ),
//               child: const Text(
//                 'Confirm and Submit',
//                 style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _reviewStat(String title, String value, Color color) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
//         ),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: color,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildCompletedScreen() {
//     final duration =
//         endTime != null && startTime != null
//             ? _formatDuration(endTime!.difference(startTime!))
//             : 'N/A';
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               Icons.check_circle_outline,
//               color: Colors.green.shade600,
//               size: 80,
//             ),
//             const SizedBox(height: 24),
//             Text(
//               'Interview Submitted Successfully!',
//               textAlign: TextAlign.center,
//               style: TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green.shade700,
//               ),
//             ),
//             const SizedBox(height: 16),
//             Text(
//               'Interview time recorded: $duration. Returning to Applicant List...',
//               textAlign: TextAlign.center,
//               style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStepContent() {
//     switch (currentStep) {
//       case InterviewStep.welcome:
//         return _buildWelcomeScreen();
//       case InterviewStep.interview:
//         return _buildInterviewScreen();
//       case InterviewStep.review:
//         return _buildReviewScreen();
//       case InterviewStep.completed:
//         return _buildCompletedScreen();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     String appBarTitle = 'Technical Interview';
//     if (currentStep == InterviewStep.interview) {
//       appBarTitle = 'Question ${currentQuestionIndex + 1}';
//     } else if (currentStep == InterviewStep.review) {
//       appBarTitle = 'Review Submission';
//     } else if (currentStep == InterviewStep.completed) {
//       appBarTitle = 'Submission Complete';
//     }
//     appBarTitle = '$appBarTitle for ${widget.applicantName}';

//     Duration? elapsedTime;
//     if (startTime != null && endTime == null) {
//       elapsedTime = DateTime.now().difference(startTime!);
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(appBarTitle),
//         backgroundColor: Colors.indigo.shade700,
//         foregroundColor: Colors.white,
//         automaticallyImplyLeading: false,
//         actions: [
//           if (elapsedTime != null)
//             Padding(
//               padding: const EdgeInsets.only(right: 16.0),
//               child: Center(
//                 child: Text(
//                   'Time: ${_formatDuration(elapsedTime).substring(0, 7)}',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     color: Colors.white,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//       body: Center(
//         child: ConstrainedBox(
//           constraints: const BoxConstraints(maxWidth: 800, maxHeight: 900),
//           child: Card(
//             elevation: 10,
//             margin: const EdgeInsets.all(20),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(16),
//             ),
//             child: _buildStepContent(),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ====================================================================
// // MAIN APP + PDF VIEWER + APPLICANTS SCREEN
// // ====================================================================

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   runApp(const ApplicantsApp());
// }

// class ApplicantsApp extends StatelessWidget {
//   const ApplicantsApp({super.key});
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Applicants',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color(0xFF163968),
//           primary: const Color(0xFF163968),
//         ),
//         primaryColor: const Color(0xFF163968),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF163968),
//           foregroundColor: Colors.white,
//           elevation: 0,
//         ),
//         useMaterial3: true,
//       ),
//       home: const ApplicantsScreen(),
//     );
//   }
// }

// class PdfViewerScreen extends StatefulWidget {
//   final String pdfUrl;
//   const PdfViewerScreen({super.key, required this.pdfUrl});
//   @override
//   State<PdfViewerScreen> createState() => _PdfViewerScreenState();
// }

// class _PdfViewerScreenState extends State<PdfViewerScreen> {
//   bool _isLoading = true;
//   bool _hasError = false;

//   @override
//   void initState() {
//     super.initState();
//     Future.delayed(const Duration(milliseconds: 500), () {
//       if (mounted && widget.pdfUrl.isNotEmpty) {
//         setState(() => _isLoading = false);
//       } else if (widget.pdfUrl.isEmpty) {
//         setState(() {
//           _isLoading = false;
//           _hasError = true;
//         });
//       }
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicant Resume'),
//         backgroundColor: const Color(0xFF163968),
//       ),
//       body:
//           _hasError
//               ? Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(
//                       Icons.error_outline,
//                       size: 64,
//                       color: Colors.red,
//                     ),
//                     const SizedBox(height: 16),
//                     const Text(
//                       'Failed to Load PDF',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 8),
//                     const Text(
//                       'The resume file cannot be accessed.\nIt may be moved, deleted, or restricted.',
//                       textAlign: TextAlign.center,
//                       style: TextStyle(color: Colors.grey),
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton.icon(
//                       onPressed:
//                           () => setState(() {
//                             _isLoading = true;
//                             _hasError = false;
//                           }),
//                       icon: const Icon(Icons.refresh),
//                       label: const Text('Try Again'),
//                     ),
//                   ],
//                 ),
//               )
//               : Stack(
//                 children: [
//                   SfPdfViewer.network(
//                     widget.pdfUrl,
//                     onDocumentLoaded: (_) => setState(() => _isLoading = false),
//                     onDocumentLoadFailed: (details) {
//                       debugPrint('PDF Load Failed: ${details.description}');
//                       setState(() {
//                         _isLoading = false;
//                         _hasError = true;
//                       });
//                     },
//                   ),
//                   if (_isLoading && !_hasError)
//                     const Center(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           CircularProgressIndicator(),
//                           SizedBox(height: 16),
//                           Text('Loading Resume...'),
//                         ],
//                       ),
//                     ),
//                 ],
//               ),
//     );
//   }
// }

// class ApplicantsScreen extends StatefulWidget {
//   const ApplicantsScreen({super.key});
//   @override
//   State<ApplicantsScreen> createState() => _ApplicantsScreenState();
// }

// // class _ApplicantsScreenState extends State<ApplicantsScreen> {
// //   String searchQuery = '';
// //   String selectedTab = 'All';
// //   final List<String> tabs = [
// //     'All',
// //     'submitted',
// //     'under_review',
// //     'shortlisted',
// //     'test_assigned',
// //     'interview',
// //     'rejected',
// //   ];
// //   final Map<String, String> _urlCache = {};

// //   Stream<QuerySnapshot> get filteredStream {
// //     final col = FirebaseFirestore.instance.collection('job_applications');
// //     if (selectedTab == 'All') {
// //       return col.snapshots();
// //     }
// //     return col
// //         .where('status', isEqualTo: selectedTab)
// //         .orderBy('appliedAt', descending: true)
// //         .snapshots();
// //   }

// // ... (omitted code above for brevity)

// class _ApplicantsScreenState extends State<ApplicantsScreen> {
//   String searchQuery = '';
//   String selectedTab = 'All';
//   final List<String> tabs = [
//     'All',
//     'submitted',
//     'under_review',
//     'shortlisted',
//     'test_assigned',
//     'interview',
//     'rejected',
//   ];
//   final Map<String, String> _urlCache = {};

//   Stream<QuerySnapshot> get filteredStream {
//     final col = FirebaseFirestore.instance.collection('job_applications');
//     if (selectedTab == 'All') {
//       // For 'All', we only need to sort by appliedAt (single field index required)
//       return col.orderBy('appliedAt', descending: true).snapshots();
//     }

//     // THE QUERY CAUSING THE ERROR: where('status') + orderBy('appliedAt')
//     // This correctly implements the desired logic (Filter by status, then sort by time)
//     // and **requires a composite index in the Firebase console.**
//     return col
//         .where('status', isEqualTo: selectedTab)
//         .orderBy('appliedAt', descending: true)
//         .snapshots();
//   }

//   // ... (omitted code below for brevity)
//   Future<void> _onRefresh() async => setState(() {});

//   String? _extractGoogleDriveFileId(String url) {
//     try {
//       final uri = Uri.parse(url);
//       if (uri.pathSegments.length >= 3 &&
//           uri.pathSegments[0] == 'file' &&
//           uri.pathSegments[1] == 'd')
//         return uri.pathSegments[2];
//       if (uri.queryParameters.containsKey('id'))
//         return uri.queryParameters['id'];
//       final patterns = [
//         RegExp(r'/d/([a-zA-Z0-9-_]+)'),
//         RegExp(r'id=([a-zA-Z0-9-_]+)'),
//       ];
//       for (final pattern in patterns) {
//         final match = pattern.firstMatch(url);
//         if (match != null && match.groupCount >= 1) return match.group(1);
//       }
//       return null;
//     } catch (e) {
//       return null;
//     }
//   }

//   Future<String> _getViewableUrl(String rawUrl) async {
//     final url = rawUrl.trim();
//     if (url.isEmpty) return '';
//     if (_urlCache.containsKey(url)) return _urlCache[url]!;
//     try {
//       String viewableUrl = '';
//       if (url.startsWith('gs://')) {
//         final ref = FirebaseStorage.instance.refFromURL(url);
//         viewableUrl = await ref.getDownloadURL();
//       } else if (url.contains('drive.google.com')) {
//         final fileId = _extractGoogleDriveFileId(url);
//         if (fileId != null)
//           viewableUrl =
//               'https://drive.google.com/uc?export=download&id=$fileId';
//       } else if (url.startsWith('http')) {
//         viewableUrl = url;
//       }
//       _urlCache[url] = viewableUrl;
//       return viewableUrl;
//     } catch (e) {
//       _urlCache[url] = '';
//       return '';
//     }
//   }

//   void _openResume(String rawUrl) async {
//     if (rawUrl.isEmpty)
//       return _showSnack('Resume URL is missing', color: Colors.orange);
//     _showSnack('Loading resume...', color: Colors.blue, duration: 2);
//     try {
//       final viewableUrl = await _getViewableUrl(rawUrl);
//       if (viewableUrl.isEmpty || !viewableUrl.startsWith('http'))
//         return _showSnack(
//           'Cannot access resume file. Check permissions.',
//           color: Colors.red,
//         );
//       if (!mounted) return;
//       Navigator.push(
//         context,
//         MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: viewableUrl)),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to load resume: $e', color: Colors.red);
//     }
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

//   // FIX: MODIFIED _assignAptitudeTest to only update status
//   Future<void> _assignAptitudeTest(String docId, String name) async {
//     try {
//       const String internalTestMarker = 'internal_test';
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({
//             'status': 'test_assigned',
//             'aptitudeTestId': internalTestMarker,
//             'testAssignedAt': FieldValue.serverTimestamp(),
//             // Clear previous score/result on assignment
//             'aptitudeTestScore': FieldValue.delete(),
//             'aptitudeTestTotal': FieldValue.delete(),
//             'aptitudeTestPassed': FieldValue.delete(),
//             'testSubmittedAt': FieldValue.delete(),
//           });
//       if (!mounted) return;
//       _showSnack(
//         'Internal Aptitude Test assigned to $name. Status updated.',
//         color: Colors.green,
//       );
//       // Removed immediate navigation. Test is launched by clicking the link on the card.
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Failed to assign test: $e', color: Colors.red);
//     }
//   }

//   Future<void> _scheduleInterview(String docId, String name) async {
//     final linkController = TextEditingController();
//     DateTime? selectedDate = DateTime.now();
//     TimeOfDay? selectedTime = TimeOfDay.now();

//     final result = await showDialog<Map<String, dynamic>>(
//       context: context,
//       builder: (BuildContext dialogContext) {
//         return AlertDialog(
//           title: const Text('Schedule Interview'),
//           content: StatefulBuilder(
//             builder: (BuildContext context, StateSetter setState) {
//               return SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     ListTile(
//                       title: Text(
//                         'Date: ${DateFormat('MMM dd, yyyy').format(selectedDate!)}',
//                         style: const TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                       trailing: const Icon(Icons.calendar_today),
//                       onTap: () async {
//                         final date = await showDatePicker(
//                           context: context,
//                           initialDate: selectedDate!,
//                           firstDate: DateTime.now().subtract(
//                             const Duration(days: 1),
//                           ),
//                           lastDate: DateTime.now().add(
//                             const Duration(days: 365),
//                           ),
//                         );
//                         if (date != null) setState(() => selectedDate = date);
//                       },
//                     ),
//                     ListTile(
//                       title: Text(
//                         'Time: ${selectedTime!.format(context)}',
//                         style: const TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                       trailing: const Icon(Icons.schedule),
//                       onTap: () async {
//                         final time = await showTimePicker(
//                           context: context,
//                           initialTime: selectedTime!,
//                         );
//                         if (time != null) setState(() => selectedTime = time);
//                       },
//                     ),
//                     const SizedBox(height: 16),
//                     TextField(
//                       controller: linkController,
//                       decoration: const InputDecoration(
//                         labelText: 'Zoom/Meeting Link',
//                         hintText: 'e.g., https://zoom.us/j/...',
//                         border: OutlineInputBorder(),
//                         prefixIcon: Icon(Icons.link),
//                       ),
//                       keyboardType: TextInputType.url,
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(dialogContext),
//               child: const Text('Cancel'),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 if (linkController.text.trim().isEmpty ||
//                     selectedDate == null ||
//                     selectedTime == null) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(
//                       content: Text(
//                         'Please select a date/time and provide a link.',
//                       ),
//                       backgroundColor: Colors.red,
//                     ),
//                   );
//                   return;
//                 }
//                 final finalDateTime = DateTime(
//                   selectedDate!.year,
//                   selectedDate!.month,
//                   selectedDate!.day,
//                   selectedTime!.hour,
//                   selectedTime!.minute,
//                 );
//                 Navigator.pop(dialogContext, {
//                   'dateTime': finalDateTime,
//                   'link': linkController.text.trim(),
//                 });
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.deepPurple,
//                 foregroundColor: Colors.white,
//               ),
//               child: const Text('Schedule'),
//             ),
//           ],
//         );
//       },
//     );

//     if (result != null) {
//       final finalDateTime = result['dateTime'] as DateTime;
//       final link = result['link'] as String;
//       try {
//         await FirebaseFirestore.instance
//             .collection('job_applications')
//             .doc(docId)
//             .update({
//               'status': 'interview',
//               'interviewDate': finalDateTime,
//               'interviewLink': link,
//             });
//         if (!mounted) return;
//         _showSnack(
//           'Interview scheduled for $name on ${DateFormat('MMM dd, h:mm a').format(finalDateTime)}.',
//           color: Colors.deepPurple,
//         );
//       } catch (e) {
//         if (!mounted) return;
//         _showSnack('Scheduling failed: $e', color: Colors.red);
//       }
//     }
//   }

//   Future<void> _openExternalLink(String url) async {
//     final uri = Uri.tryParse(url);
//     if (uri != null && await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     } else {
//       _showSnack('Could not launch link: $url', color: Colors.red);
//     }
//   }

//   // MODIFIED: _updateStatus - Note: Interview handling moved to _scheduleInterview
//   Future<void> _updateStatus(
//     String docId,
//     String newStatus,
//     String name,
//   ) async {
//     if (newStatus == 'interview') {
//       await _scheduleInterview(docId, name);
//       return;
//     }
//     try {
//       await FirebaseFirestore.instance
//           .collection('job_applications')
//           .doc(docId)
//           .update({'status': newStatus});
//       if (!mounted) return;
//       _showSnack(
//         '$name → ${toTitleCase(newStatus)}',
//         color: _statusColor(newStatus),
//       );
//     } catch (e) {
//       if (!mounted) return;
//       _showSnack('Update failed: $e', color: Colors.red);
//     }
//   }

//   void _confirmReject(String docId, String name) {
//     showDialog(
//       context: context,
//       builder:
//           (ctx) => AlertDialog(
//             title: const Text('Reject Applicant?'),
//             content: Text('Are you sure you want to reject $name?'),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(ctx),
//                 child: const Text('Cancel'),
//               ),
//               TextButton(
//                 style: TextButton.styleFrom(foregroundColor: Colors.red),
//                 onPressed: () {
//                   Navigator.pop(ctx);
//                   _updateStatus(docId, 'rejected', name);
//                 },
//                 child: const Text('Reject'),
//               ),
//             ],
//           ),
//     );
//   }

//   Color _statusColor(String status) {
//     switch (status) {
//       case 'submitted':
//         return Colors.blue;
//       case 'under_review':
//         return Colors.orange;
//       case 'shortlisted':
//         return Colors.green;
//       case 'test_assigned':
//         return Colors.purple;
//       case 'interview':
//         return Colors.deepPurple;
//       case 'rejected':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   Widget _buildMenu(String docId, String name, String currentStatus) {
//     return PopupMenuButton<String>(
//       icon: const Icon(Icons.more_vert, color: Colors.grey),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       itemBuilder:
//           (_) => [
//             if (currentStatus != 'test_assigned' &&
//                 currentStatus != 'interview' &&
//                 currentStatus != 'rejected')
//               _menuItem(
//                 'Assign Test',
//                 Icons.assignment,
//                 Colors.purple,
//                 'assign_test',
//                 currentStatus,
//               ),
//             if (currentStatus != 'interview' && currentStatus != 'rejected')
//               const PopupMenuDivider(),
//             _menuItem(
//               'Under Review',
//               Icons.remove_red_eye_outlined,
//               Colors.orange,
//               'under_review',
//               currentStatus,
//             ),
//             _menuItem(
//               'Shortlist',
//               Icons.check_circle_outline,
//               Colors.green,
//               'shortlisted',
//               currentStatus,
//             ),
//             _menuItem(
//               'Schedule Interview',
//               Icons.schedule,
//               Colors.deepPurple,
//               'interview',
//               currentStatus,
//             ),
//             const PopupMenuDivider(),
//             _menuItem(
//               'Reject',
//               Icons.close,
//               Colors.red,
//               'rejected',
//               currentStatus,
//             ),
//           ],
//       onSelected: (value) {
//         if (value == 'rejected') {
//           _confirmReject(docId, name);
//         } else if (value == 'assign_test') {
//           _assignAptitudeTest(docId, name);
//         } else {
//           _updateStatus(docId, value, name);
//         }
//       },
//     );
//   }

//   PopupMenuItem<String> _menuItem(
//     String title,
//     IconData icon,
//     Color color,
//     String value,
//     String cur,
//   ) {
//     final active = cur == value;
//     return PopupMenuItem<String>(
//       value: value,
//       enabled: !active || value == 'assign_test' || value == 'interview',
//       child: Row(
//         children: [
//           Icon(
//             icon,
//             size: 18,
//             color:
//                 active && value != 'assign_test' && value != 'interview'
//                     ? Colors.grey
//                     : color,
//           ),
//           const SizedBox(width: 12),
//           Text(
//             title,
//             style: TextStyle(
//               color:
//                   active && value != 'assign_test' && value != 'interview'
//                       ? Colors.grey
//                       : Colors.black87,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildTestResults(Map<String, dynamic> data) {
//     final score = data['aptitudeTestScore'] as int?;
//     final total = data['aptitudeTestTotal'] as int?;
//     final passed = data['aptitudeTestPassed'] as bool?;
//     final submittedAt = (data['testSubmittedAt'] as Timestamp?)?.toDate();
//     if (score == null || total == null || submittedAt == null)
//       return const SizedBox.shrink();
//     final color = passed == true ? Colors.green.shade700 : Colors.red.shade700;
//     final bgColor = passed == true ? Colors.green.shade50 : Colors.red.shade50;
//     final statusText = passed == true ? 'PASSED' : 'FAILED';
//     final formattedDate = DateFormat('MMM dd, h:mm a').format(submittedAt);
//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: color.withOpacity(0.5)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'APTITUDE TEST RESULTS',
//                 style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black54,
//                 ),
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
//                 decoration: BoxDecoration(
//                   color: color,
//                   borderRadius: BorderRadius.circular(5),
//                 ),
//                 child: Text(
//                   statusText,
//                   style: const TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w700,
//                     color: Colors.white,
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.military_tech, size: 16, color: color),
//               const SizedBox(width: 8),
//               Text(
//                 'Score: $score / $total',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           Text(
//             'Submitted: $formattedDate',
//             style: TextStyle(fontSize: 11, color: color.withOpacity(0.8)),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildInterviewDetails(Map<String, dynamic> data) {
//     final interviewDate = (data['interviewDate'] as Timestamp?)?.toDate();
//     final interviewLink = data['interviewLink']?.toString().trim() ?? '';
//     if (interviewDate == null || interviewLink.isEmpty)
//       return const SizedBox.shrink();
//     final formattedDate = DateFormat('MMM dd, yyyy').format(interviewDate);
//     final formattedTime = DateFormat('h:mm a').format(interviewDate);
//     final linkDisplay =
//         interviewLink.length > 30
//             ? '${interviewLink.substring(0, 27)}...'
//             : interviewLink;
//     final color = Colors.deepPurple.shade700;
//     final bgColor = Colors.deepPurple.shade50;
//     return Container(
//       margin: const EdgeInsets.only(top: 16),
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         color: bgColor,
//         borderRadius: BorderRadius.circular(10),
//         border: Border.all(color: color.withOpacity(0.5)),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             'SCHEDULED INTERVIEW',
//             style: TextStyle(
//               fontSize: 12,
//               fontWeight: FontWeight.bold,
//               color: Colors.black54,
//             ),
//           ),
//           const SizedBox(height: 6),
//           Row(
//             children: [
//               Icon(Icons.calendar_month, size: 16, color: color),
//               const SizedBox(width: 8),
//               Text(
//                 '$formattedDate at $formattedTime',
//                 style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: color,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           InkWell(
//             onTap: () => _openExternalLink(interviewLink),
//             child: Row(
//               children: [
//                 Icon(Icons.link, size: 16, color: color),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Text(
//                     linkDisplay,
//                     style: TextStyle(
//                       fontSize: 13,
//                       color: color,
//                       decoration: TextDecoration.underline,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//                 Icon(Icons.open_in_new, size: 14, color: color),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Applicants', style: TextStyle(fontSize: 27)),
//         centerTitle: true,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.info_outline),
//             onPressed: () {
//               showDialog(
//                 context: context,
//                 builder:
//                     (ctx) => AlertDialog(
//                       title: const Text('Firestore Index Requirement'),
//                       content: const Text(
//                         "The list sorting/filtering requires composite indexes in Firebase Firestore. If you see a persistent error, copy the error link from the console to create the index in the Firebase Console and restart the app.",
//                       ),
//                       actions: [
//                         TextButton(
//                           onPressed: () => Navigator.pop(ctx),
//                           child: const Text('OK'),
//                         ),
//                       ],
//                     ),
//               );
//             },
//             tooltip: 'Index Info',
//           ),
//         ],
//       ),
//       body: Column(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.grey[50],
//             child: TextField(
//               onChanged: (v) => setState(() => searchQuery = v.toLowerCase()),
//               decoration: InputDecoration(
//                 hintText: 'Search by name or phone...',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide.none,
//                 ),
//                 filled: true,
//                 fillColor: Colors.white,
//               ),
//             ),
//           ),
//           Container(
//             height: 56,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: ListView.builder(
//               scrollDirection: Axis.horizontal,
//               itemCount: tabs.length,
//               itemBuilder: (ctx, i) {
//                 final tab = tabs[i];
//                 final display = tab == 'All' ? 'All' : toTitleCase(tab);
//                 final selected = selectedTab == tab;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: ChoiceChip(
//                     label: Text(display),
//                     selected: selected,
//                     onSelected: (_) => setState(() => selectedTab = tab),
//                     selectedColor: const Color.fromARGB(255, 21, 57, 103),
//                     labelStyle: TextStyle(
//                       color: selected ? Colors.white : Colors.grey[700],
//                       fontWeight: FontWeight.w600,
//                     ),
//                     backgroundColor: Colors.grey[200],
//                     padding: const EdgeInsets.symmetric(horizontal: 12),
//                   ),
//                 );
//               },
//             ),
//           ),
//           Expanded(
//             child: RefreshIndicator(
//               onRefresh: _onRefresh,
//               child: StreamBuilder<QuerySnapshot>(
//                 stream: filteredStream,
//                 builder: (context, snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting)
//                     return const Center(child: CircularProgressIndicator());
//                   if (snapshot.hasError) {
//                     final errorMessage = snapshot.error.toString();
//                     if (errorMessage.contains('failed-precondition') ||
//                         errorMessage.contains('The query requires an index')) {
//                       final indexLinkMatch = RegExp(
//                         r'https://console\.firebase\.google\.com/v1/r/project/[^ \]]+',
//                       ).firstMatch(errorMessage)?.group(0);
//                       final linkToOpen =
//                           indexLinkMatch ??
//                           "https://console.firebase.google.com";
//                       return Center(
//                         child: Padding(
//                           padding: const EdgeInsets.all(24.0),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               const Icon(
//                                 Icons.error,
//                                 size: 40,
//                                 color: Colors.red,
//                               ),
//                               const SizedBox(height: 10),
//                               Text(
//                                 'FIREBASE INDEX ERROR:',
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.red.shade700,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               const Text(
//                                 'The query filter/sort combination requires a composite index. Please create the index in the Firebase Console and restart the app.',
//                                 textAlign: TextAlign.center,
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.black87,
//                                 ),
//                               ),
//                               const SizedBox(height: 10),
//                               TextButton(
//                                 onPressed: () async {
//                                   final uri = Uri.parse(linkToOpen);
//                                   await launchUrl(
//                                     uri,
//                                     mode: LaunchMode.externalApplication,
//                                   );
//                                 },
//                                 child: const Text(
//                                   "Open Firebase Index Console",
//                                   style: TextStyle(color: Colors.blue),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }
//                     return Center(
//                       child: Text(
//                         'Error: ${snapshot.error}',
//                         style: const TextStyle(color: Colors.red),
//                       ),
//                     );
//                   }
//                   if (!snapshot.hasData || snapshot.data!.docs.isEmpty)
//                     return Center(
//                       child: Text(
//                         'No applicants in "${toTitleCase(selectedTab)}"',
//                       ),
//                     );

//                   final docs =
//                       snapshot.data!.docs.where((doc) {
//                         final data = doc.data()! as Map<String, dynamic>;
//                         final name =
//                             (data['studentName'] ?? '')
//                                 .toString()
//                                 .toLowerCase();
//                         final phone = (data['studentPhone'] ?? '').toString();
//                         return name.contains(searchQuery) ||
//                             phone.contains(searchQuery);
//                       }).toList();

//                   if (docs.isEmpty && searchQuery.isNotEmpty)
//                     return const Center(child: Text('No match found'));

//                   return ListView.builder(
//                     physics: const AlwaysScrollableScrollPhysics(),
//                     padding: const EdgeInsets.all(16),
//                     itemCount: docs.length,
//                     itemBuilder: (ctx, idx) {
//                       final doc = docs[idx];
//                       final data = doc.data()! as Map<String, dynamic>;
//                       final name = data['studentName'] ?? 'Unknown';
//                       final phone = data['studentPhone'] ?? 'N/A';
//                       final appliedAt =
//                           (data['appliedAt'] as Timestamp?)?.toDate() ??
//                           DateTime.now();
//                       final jobId = data['jobId']?.toString() ?? 'N/A';
//                       final status = data['status'] ?? 'submitted';
//                       final resumeUrl =
//                           data['resumeUrl']?.toString().trim() ?? '';
//                       final docId = doc.id;
//                       final testId =
//                           data['aptitudeTestId']?.toString().trim() ?? '';
//                       final aptitudeTestScore =
//                           data['aptitudeTestScore'] as int?;
//                       final avatar =
//                           name.isNotEmpty ? name[0].toUpperCase() : 'A';
//                       final statusColor = _statusColor(status);
//                       final statusText = toTitleCase(status);

//                       return Card(
//                         elevation: 4,
//                         margin: const EdgeInsets.only(bottom: 16),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                         ),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(20),
//                             gradient: LinearGradient(
//                               colors: [
//                                 Colors.white,
//                                 statusColor.withOpacity(0.05),
//                               ],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                           ),
//                           padding: const EdgeInsets.all(18),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   CircleAvatar(
//                                     radius: 28,
//                                     backgroundColor: statusColor.withOpacity(
//                                       0.2,
//                                     ),
//                                     child: Text(
//                                       avatar,
//                                       style: TextStyle(
//                                         fontSize: 22,
//                                         fontWeight: FontWeight.bold,
//                                         color: statusColor,
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(width: 14),
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           name,
//                                           style: const TextStyle(
//                                             fontSize: 19,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                         Text(
//                                           'Job ID: ${jobId.length > 8 ? jobId.substring(0, 8) + '...' : jobId}',
//                                           style: TextStyle(
//                                             fontSize: 13,
//                                             color: Colors.grey[600],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(top: 4),
//                                     child: _buildMenu(docId, name, status),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 12,
//                                       vertical: 6,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: statusColor.withOpacity(0.2),
//                                       borderRadius: BorderRadius.circular(20),
//                                     ),
//                                     child: Text(
//                                       statusText,
//                                       style: TextStyle(
//                                         color: statusColor,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 12,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 16),
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.calendar_today,
//                                     size: 16,
//                                     color: Colors.grey,
//                                   ),
//                                   const SizedBox(width: 6),
//                                   Text(
//                                     'Applied: ${DateFormat('MMM dd, yyyy • h:mm a').format(appliedAt)}',
//                                     style: const TextStyle(fontSize: 13),
//                                   ),
//                                 ],
//                               ),
//                               const SizedBox(height: 6),
//                               Row(
//                                 children: [
//                                   const Icon(
//                                     Icons.phone,
//                                     size: 16,
//                                     color: Colors.grey,
//                                   ),
//                                   const SizedBox(width: 6),
//                                   Text(
//                                     'Phone: $phone',
//                                     style: const TextStyle(fontSize: 13),
//                                   ),
//                                 ],
//                               ),
//                               if (aptitudeTestScore != null)
//                                 _buildTestResults(data),
//                               if (status == 'interview')
//                                 _buildInterviewDetails(data),
//                               if (testId.isNotEmpty &&
//                                   aptitudeTestScore == null &&
//                                   status == 'test_assigned') ...[
//                                 const SizedBox(height: 16),
//                                 InkWell(
//                                   // Launch the actual quiz screen
//                                   onTap: () async {
//                                     if (testId.startsWith('http') ||
//                                         testId.contains('.')) {
//                                       _openExternalLink(testId);
//                                     } else {
//                                       await Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder:
//                                               (_) => AptitudeTestScreen(
//                                                 applicantName: name,
//                                                 docId: docId,
//                                               ),
//                                         ),
//                                       );
//                                       _onRefresh();
//                                     }
//                                   },
//                                   child: Container(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 12,
//                                       vertical: 8,
//                                     ),
//                                     decoration: BoxDecoration(
//                                       color: Colors.purple.shade50,
//                                       borderRadius: BorderRadius.circular(8),
//                                       border: Border.all(
//                                         color: Colors.purple.shade100,
//                                       ),
//                                     ),
//                                     child: Row(
//                                       mainAxisSize: MainAxisSize.max,
//                                       children: [
//                                         const Icon(
//                                           Icons.assignment,
//                                           color: Colors.purple,
//                                           size: 20,
//                                         ),
//                                         const SizedBox(width: 8),
//                                         Expanded(
//                                           child: Text(
//                                             testId == 'internal_test'
//                                                 ? 'Internal Test Assigned (Start Test)'
//                                                 : 'External Link: ${testId.length > 30 ? '${testId.substring(0, 27)}...' : testId}',
//                                             overflow: TextOverflow.ellipsis,
//                                             style: TextStyle(
//                                               color: Colors.purple[700],
//                                               fontWeight: FontWeight.w600,
//                                               fontSize: 13,
//                                             ),
//                                           ),
//                                         ),
//                                         const Icon(
//                                           Icons.open_in_new,
//                                           color: Colors.purple,
//                                           size: 16,
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ] else if (resumeUrl.isNotEmpty) ...[
//                                 const SizedBox(height: 16),
//                                 Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     InkWell(
//                                       onTap: () => _openResume(resumeUrl),
//                                       child: Container(
//                                         padding: const EdgeInsets.symmetric(
//                                           horizontal: 12,
//                                           vertical: 8,
//                                         ),
//                                         decoration: BoxDecoration(
//                                           color: Colors.red.shade50,
//                                           borderRadius: BorderRadius.circular(
//                                             8,
//                                           ),
//                                           border: Border.all(
//                                             color: Colors.red.shade100,
//                                           ),
//                                         ),
//                                         child: Row(
//                                           mainAxisSize: MainAxisSize.min,
//                                           children: [
//                                             const Icon(
//                                               Icons.picture_as_pdf,
//                                               color: Colors.red,
//                                               size: 20,
//                                             ),
//                                             const SizedBox(width: 8),
//                                             Text(
//                                               'Open Resume PDF',
//                                               style: TextStyle(
//                                                 color: Colors.red[700],
//                                                 fontWeight: FontWeight.w600,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4),
//                                     Text(
//                                       'URL: ${resumeUrl.length > 50 ? '${resumeUrl.substring(0, 50)}...' : resumeUrl}',
//                                       style: const TextStyle(
//                                         fontSize: 10,
//                                         color: Colors.grey,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ] else ...[
//                                 const SizedBox(height: 16),
//                                 Text(
//                                   'No resume available',
//                                   style: TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.grey[600],
//                                     fontStyle: FontStyle.italic,
//                                   ),
//                                 ),
//                               ],
//                             ],
//                           ),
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
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:async';

// FIX: Define the required constant for test submission logic
const String _currentStudentId = "current_student_uid_12345";

// ====================================================================
// HELPER FUNCTIONS
// ====================================================================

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
// APTITUDE TEST SCREEN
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
      debugPrint('Error submitting test results: $e');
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
                  label: const Text('Return to Applicant List'),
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
                    final isSelected = selectedOption == optionIndex;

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
                          groupValue: selectedOption,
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

// ====================================================================
// INTERVIEW SIMULATOR
// ====================================================================

enum QuestionType { mcq, code, text }

enum InterviewStep { welcome, interview, review, completed }

class Option {
  final String label;
  final String value;
  Option({required this.label, required this.value});
}

class Question {
  final String id;
  final QuestionType type;
  final String text;
  final List<Option> options;
  final int? maxlength;
  final bool required;

  Question({
    required this.id,
    required this.type,
    required this.text,
    this.options = const [],
    this.maxlength,
    required this.required,
  });
}

final List<Question> interviewQuestions = [
  Question(
    id: 'q1',
    type: QuestionType.mcq,
    text:
        'Which of the following is NOT a fundamental principle of object-oriented programming (OOP)?',
    options: [
      Option(label: 'A. Encapsulation', value: 'encapsulation'),
      Option(label: 'B. Inheritance', value: 'inheritance'),
      Option(label: 'C. Polymorphism', value: 'polymorphism'),
      Option(label: 'D. Recursion', value: 'recursion'),
    ],
    required: true,
  ),
  Question(
    id: 'q2',
    type: QuestionType.code,
    text:
        'Write a Dart function called `reverseString` that takes a string as input and returns the string reversed. Write your complete, commented code below.',
    required: true,
  ),
  Question(
    id: 'q3',
    type: QuestionType.text,
    text:
        'Describe a complex technical challenge you faced and how you successfully resolved it. (Max 500 characters)',
    maxlength: 500,
    required: true,
  ),
  Question(
    id: 'q4',
    type: QuestionType.mcq,
    text: 'In web development, what does the acronym "CORS" stand for?',
    options: [
      Option(
        label: 'A. Client-Origin Resource Sharing',
        value: 'client_origin',
      ),
      Option(
        label: 'B. Cross-Origin Request Scripting',
        value: 'request_scripting',
      ),
      Option(
        label: 'C. Cross-Origin Resource Sharing',
        value: 'resource_sharing',
      ),
      Option(
        label: 'D. Content-Ordering Response System',
        value: 'content_ordering',
      ),
    ],
    required: true,
  ),
];

class InterviewScreen extends StatefulWidget {
  final String applicantName;
  const InterviewScreen({super.key, required this.applicantName});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  InterviewStep currentStep = InterviewStep.welcome;
  int currentQuestionIndex = 0;
  Map<String, String> answers = {};
  DateTime? startTime;
  DateTime? endTime;
  Timer? _timer;
  Duration _elapsedTime = Duration.zero;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "${twoDigits(duration.inHours)}h ${twoDigitMinutes}m ${twoDigitSeconds}s";
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (currentStep == InterviewStep.interview && startTime != null) {
        setState(() {
          _elapsedTime = DateTime.now().difference(startTime!);
        });
      } else {
        timer.cancel();
      }
    });
  }

  void startInterview() {
    setState(() {
      startTime = DateTime.now();
      _elapsedTime = Duration.zero;
      currentStep = InterviewStep.interview;
      currentQuestionIndex = 0;
    });
    _startTimer();
  }

  void handleAnswerChange(String questionId, String value) {
    setState(() {
      answers[questionId] = value;
    });
  }

  void nextQuestion() {
    final currentQ = interviewQuestions[currentQuestionIndex];
    if (currentQ.required && (answers[currentQ.id] ?? '').trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please provide an answer before proceeding.'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    if (currentQuestionIndex < interviewQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      setState(() {
        endTime = DateTime.now();
        currentStep = InterviewStep.review;
      });
      _timer?.cancel();
    }
  }

  void submitInterview() {
    setState(() {
      currentStep = InterviewStep.completed;
    });
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) Navigator.pop(context);
    });
  }

  Widget _buildWelcomeScreen() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Interview Simulation for ${widget.applicantName}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'This assessment simulates the initial screening interview for the applicant. Start the test when ready.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: startInterview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Start Interview',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionInput(Question q) {
    String currentAnswer = answers[q.id] ?? '';
    switch (q.type) {
      case QuestionType.mcq:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              q.text,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ...q.options.map((option) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: RadioListTile<String>(
                  title: Text(
                    option.label,
                    style: const TextStyle(fontSize: 16),
                  ),
                  value: option.value,
                  groupValue: currentAnswer,
                  onChanged: (value) => handleAnswerChange(q.id, value!),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  tileColor:
                      currentAnswer == option.value
                          ? Colors.indigo.shade50
                          : Colors.grey.shade50,
                  activeColor: Colors.indigo,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 4.0,
                    horizontal: 16.0,
                  ),
                ),
              );
            }).toList(),
          ],
        );

      case QuestionType.code:
        final controller = TextEditingController(text: currentAnswer);
        controller.addListener(() {
          handleAnswerChange(q.id, controller.text);
        });
        return Column(
          key: ValueKey(q.id),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              q.text,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.grey.shade800),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: controller,
                  maxLines: 10,
                  minLines: 10,
                  keyboardType: TextInputType.multiline,
                  style: const TextStyle(
                    color: Color(0xFFD4D4D4),
                    fontFamily: 'Consolas',
                    fontSize: 14,
                  ),
                  decoration: const InputDecoration(
                    hintText: '// Write your function here...',
                    hintStyle: TextStyle(color: Colors.grey),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ),
            ),
          ],
        );

      case QuestionType.text:
        final controller = TextEditingController(text: currentAnswer);
        controller.addListener(() {
          handleAnswerChange(q.id, controller.text);
        });
        final currentLength = currentAnswer.length;
        return Column(
          key: ValueKey(q.id),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              q.text,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              maxLength: q.maxlength,
              maxLines: 5,
              minLines: 5,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(
                    color: Colors.indigo,
                    width: 2.0,
                  ),
                ),
                hintText: 'Type your response here...',
                counterText:
                    'Characters remaining: ${q.maxlength! - currentLength}',
                counterStyle: const TextStyle(color: Colors.black54),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildInterviewScreen() {
    final currentQ = interviewQuestions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / interviewQuestions.length;
    return Column(
      children: [
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.indigo.shade100,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
          minHeight: 8,
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Question ${currentQuestionIndex + 1} of ${interviewQuestions.length}',
                  style: const TextStyle(fontSize: 18, color: Colors.black54),
                ),
                const SizedBox(height: 16),
                _buildQuestionInput(currentQ),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                currentQuestionIndex == interviewQuestions.length - 1
                    ? 'Review & Finish'
                    : 'Next Question',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewScreen() {
    final duration =
        endTime != null && startTime != null
            ? _formatDuration(endTime!.difference(startTime!))
            : 'N/A';
    final answeredCount =
        answers.values.where((v) => v.trim().isNotEmpty).length;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(32.0, 32.0, 32.0, 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Review Your Submission',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _reviewStat(
                        'Answered',
                        '$answeredCount / ${interviewQuestions.length}',
                        answeredCount == interviewQuestions.length
                            ? Colors.green.shade700
                            : Colors.orange.shade700,
                      ),
                      _reviewStat('Time Taken', duration, Colors.black87),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Details:',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: interviewQuestions.length,
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            itemBuilder: (context, index) {
              final q = interviewQuestions[index];
              final answer = answers[q.id] ?? '';
              return Card(
                margin: const EdgeInsets.only(bottom: 16.0),
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8.0,
                  ),
                  title: Text(
                    'Q${index + 1}: ${q.text.substring(0, q.text.length > 50 ? 50 : q.text.length)}...',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Your Answer:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.indigo,
                            ),
                          ),
                          const SizedBox(height: 8),
                          q.type == QuestionType.code
                              ? Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10.0),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E1E1E),
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: Text(
                                  answer.isEmpty ? 'No Code Provided' : answer,
                                  style: const TextStyle(
                                    color: Color(0xFFD4D4D4),
                                    fontFamily: 'Consolas',
                                    fontSize: 13,
                                  ),
                                ),
                              )
                              : Text(
                                answer.isEmpty ? 'No Answer Provided' : answer,
                                style: TextStyle(
                                  fontStyle:
                                      answer.isEmpty
                                          ? FontStyle.italic
                                          : FontStyle.normal,
                                ),
                              ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Center(
            child: ElevatedButton(
              onPressed: submitInterview,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 5,
              ),
              child: const Text(
                'Confirm and Submit',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _reviewStat(String title, String value, Color color) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildCompletedScreen() {
    final duration =
        endTime != null && startTime != null
            ? _formatDuration(endTime!.difference(startTime!))
            : 'N/A';
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.check_circle_outline,
              color: Colors.green.shade600,
              size: 80,
            ),
            const SizedBox(height: 24),
            Text(
              'Interview Submitted Successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.green.shade700,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Interview time recorded: $duration. Returning to Applicant List...',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    switch (currentStep) {
      case InterviewStep.welcome:
        return _buildWelcomeScreen();
      case InterviewStep.interview:
        return _buildInterviewScreen();
      case InterviewStep.review:
        return _buildReviewScreen();
      case InterviewStep.completed:
        return _buildCompletedScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    String appBarTitle = 'Technical Interview';
    if (currentStep == InterviewStep.interview) {
      appBarTitle = 'Question ${currentQuestionIndex + 1}';
    } else if (currentStep == InterviewStep.review) {
      appBarTitle = 'Review Submission';
    } else if (currentStep == InterviewStep.completed) {
      appBarTitle = 'Submission Complete';
    }
    appBarTitle = '$appBarTitle for ${widget.applicantName}';

    Duration? elapsedTime;
    if (startTime != null && endTime == null) {
      elapsedTime = DateTime.now().difference(startTime!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        actions: [
          if (elapsedTime != null)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Text(
                  'Time: ${_formatDuration(elapsedTime).substring(0, 7)}',
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800, maxHeight: 900),
          child: Card(
            elevation: 10,
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: _buildStepContent(),
          ),
        ),
      ),
    );
  }
}

// ====================================================================
// MAIN APP + PDF VIEWER + APPLICANTS SCREEN
// ====================================================================

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const ApplicantsApp());
}

class ApplicantsApp extends StatelessWidget {
  const ApplicantsApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Applicants',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF163968),
          primary: const Color(0xFF163968),
        ),
        primaryColor: const Color(0xFF163968),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF163968),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: const ApplicantsScreen(),
    );
  }
}

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  const PdfViewerScreen({super.key, required this.pdfUrl});
  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted && widget.pdfUrl.isNotEmpty) {
        setState(() => _isLoading = false);
      } else if (widget.pdfUrl.isEmpty) {
        setState(() {
          _isLoading = false;
          _hasError = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Applicant Resume'),
        backgroundColor: const Color(0xFF163968),
      ),
      body:
          _hasError
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Failed to Load PDF',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'The resume file cannot be accessed.\nIt may be moved, deleted, or restricted.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed:
                          () => setState(() {
                            _isLoading = true;
                            _hasError = false;
                          }),
                      icon: const Icon(Icons.refresh),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              )
              : Stack(
                children: [
                  SfPdfViewer.network(
                    widget.pdfUrl,
                    onDocumentLoaded: (_) => setState(() => _isLoading = false),
                    onDocumentLoadFailed: (details) {
                      debugPrint('PDF Load Failed: ${details.description}');
                      setState(() {
                        _isLoading = false;
                        _hasError = true;
                      });
                    },
                  ),
                  if (_isLoading && !_hasError)
                    const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircularProgressIndicator(),
                          SizedBox(height: 16),
                          Text('Loading Resume...'),
                        ],
                      ),
                    ),
                ],
              ),
    );
  }
}

class ApplicantsScreen extends StatefulWidget {
  const ApplicantsScreen({super.key});
  @override
  State<ApplicantsScreen> createState() => _ApplicantsScreenState();
}

class _ApplicantsScreenState extends State<ApplicantsScreen> {
  String searchQuery = '';
  String selectedTab = 'All';
  final List<String> tabs = [
    'All',
    'submitted',
    'under_review',
    'shortlisted',
    'test_assigned',
    'interview',
    'rejected',
  ];
  final Map<String, String> _urlCache = {};

  // ==========================================================
  // FIX: This stream definition requires a COMPOSITE INDEX in Firebase
  // for the 'status' and 'appliedAt' fields when selectedTab != 'All'.
  // ==========================================================
  Stream<QuerySnapshot> get filteredStream {
    final col = FirebaseFirestore.instance.collection('job_applications');

    // Base query for all documents, sorted by time
    Query query = col.orderBy('appliedAt', descending: true);

    if (selectedTab != 'All') {
      // THIS COMBINATION REQUIRES INDEX: where('status') + orderBy('appliedAt')
      query = query.where('status', isEqualTo: selectedTab);
    }

    return query.snapshots();
  }

  Future<void> _onRefresh() async => setState(() {});

  String? _extractGoogleDriveFileId(String url) {
    try {
      final uri = Uri.parse(url);
      if (uri.pathSegments.length >= 3 &&
          uri.pathSegments[0] == 'file' &&
          uri.pathSegments[1] == 'd')
        return uri.pathSegments[2];
      if (uri.queryParameters.containsKey('id'))
        return uri.queryParameters['id'];
      final patterns = [
        RegExp(r'/d/([a-zA-Z0-9-_]+)'),
        RegExp(r'id=([a-zA-Z0-9-_]+)'),
      ];
      for (final pattern in patterns) {
        final match = pattern.firstMatch(url);
        if (match != null && match.groupCount >= 1) return match.group(1);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<String> _getViewableUrl(String rawUrl) async {
    final url = rawUrl.trim();
    if (url.isEmpty) return '';
    if (_urlCache.containsKey(url)) return _urlCache[url]!;
    try {
      String viewableUrl = '';
      if (url.startsWith('gs://')) {
        final ref = FirebaseStorage.instance.refFromURL(url);
        viewableUrl = await ref.getDownloadURL();
      } else if (url.contains('drive.google.com')) {
        final fileId = _extractGoogleDriveFileId(url);
        if (fileId != null)
          viewableUrl =
              'https://drive.google.com/uc?export=download&id=$fileId';
      } else if (url.startsWith('http')) {
        viewableUrl = url;
      }
      _urlCache[url] = viewableUrl;
      return viewableUrl;
    } catch (e) {
      _urlCache[url] = '';
      return '';
    }
  }

  void _openResume(String rawUrl) async {
    if (rawUrl.isEmpty)
      return _showSnack('Resume URL is missing', color: Colors.orange);
    _showSnack('Loading resume...', color: Colors.blue, duration: 2);
    try {
      final viewableUrl = await _getViewableUrl(rawUrl);
      if (viewableUrl.isEmpty || !viewableUrl.startsWith('http'))
        return _showSnack(
          'Cannot access resume file. Check permissions.',
          color: Colors.red,
        );
      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => PdfViewerScreen(pdfUrl: viewableUrl)),
      );
    } catch (e) {
      if (!mounted) return;
      _showSnack('Failed to load resume: $e', color: Colors.red);
    }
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

  // FIX: MODIFIED _assignAptitudeTest to only update status
  Future<void> _assignAptitudeTest(String docId, String name) async {
    try {
      const String internalTestMarker = 'internal_test';
      await FirebaseFirestore.instance
          .collection('job_applications')
          .doc(docId)
          .update({
            'status': 'test_assigned',
            'aptitudeTestId': internalTestMarker,
            'testAssignedAt': FieldValue.serverTimestamp(),
            // Clear previous score/result on assignment
            'aptitudeTestScore': FieldValue.delete(),
            'aptitudeTestTotal': FieldValue.delete(),
            'aptitudeTestPassed': FieldValue.delete(),
            'testSubmittedAt': FieldValue.delete(),
          });
      if (!mounted) return;
      _showSnack(
        'Internal Aptitude Test assigned to $name. Status updated.',
        color: Colors.green,
      );
      // Removed immediate navigation. Test is launched by clicking the link on the card.
    } catch (e) {
      if (!mounted) return;
      _showSnack('Failed to assign test: $e', color: Colors.red);
    }
  }

  Future<void> _scheduleInterview(String docId, String name) async {
    final linkController = TextEditingController();
    DateTime? selectedDate = DateTime.now();
    TimeOfDay? selectedTime = TimeOfDay.now();

    final result = await showDialog<Map<String, dynamic>>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Schedule Interview'),
          content: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text(
                        'Date: ${DateFormat('MMM dd, yyyy').format(selectedDate!)}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final date = await showDatePicker(
                          context: context,
                          initialDate: selectedDate!,
                          firstDate: DateTime.now().subtract(
                            const Duration(days: 1),
                          ),
                          lastDate: DateTime.now().add(
                            const Duration(days: 365),
                          ),
                        );
                        if (date != null) setState(() => selectedDate = date);
                      },
                    ),
                    ListTile(
                      title: Text(
                        'Time: ${selectedTime!.format(context)}',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      trailing: const Icon(Icons.schedule),
                      onTap: () async {
                        final time = await showTimePicker(
                          context: context,
                          initialTime: selectedTime!,
                        );
                        if (time != null) setState(() => selectedTime = time);
                      },
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: linkController,
                      decoration: const InputDecoration(
                        labelText: 'Zoom/Meeting Link',
                        hintText: 'e.g., https://zoom.us/j/...',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.link),
                      ),
                      keyboardType: TextInputType.url,
                    ),
                  ],
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (linkController.text.trim().isEmpty ||
                    selectedDate == null ||
                    selectedTime == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Please select a date/time and provide a link.',
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }
                final finalDateTime = DateTime(
                  selectedDate!.year,
                  selectedDate!.month,
                  selectedDate!.day,
                  selectedTime!.hour,
                  selectedTime!.minute,
                );
                Navigator.pop(dialogContext, {
                  'dateTime': finalDateTime,
                  'link': linkController.text.trim(),
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Schedule'),
            ),
          ],
        );
      },
    );

    if (result != null) {
      final finalDateTime = result['dateTime'] as DateTime;
      final link = result['link'] as String;
      try {
        await FirebaseFirestore.instance
            .collection('job_applications')
            .doc(docId)
            .update({
              'status': 'interview',
              'interviewDate': finalDateTime,
              'interviewLink': link,
            });
        if (!mounted) return;
        _showSnack(
          'Interview scheduled for $name on ${DateFormat('MMM dd, h:mm a').format(finalDateTime)}.',
          color: Colors.deepPurple,
        );
      } catch (e) {
        if (!mounted) return;
        _showSnack('Scheduling failed: $e', color: Colors.red);
      }
    }
  }

  Future<void> _openExternalLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      _showSnack('Could not launch link: $url', color: Colors.red);
    }
  }

  // MODIFIED: _updateStatus - Note: Interview handling moved to _scheduleInterview
  Future<void> _updateStatus(
    String docId,
    String newStatus,
    String name,
  ) async {
    if (newStatus == 'interview') {
      await _scheduleInterview(docId, name);
      return;
    }
    try {
      await FirebaseFirestore.instance
          .collection('job_applications')
          .doc(docId)
          .update({'status': newStatus});
      if (!mounted) return;
      _showSnack(
        '$name → ${toTitleCase(newStatus)}',
        color: _statusColor(newStatus),
      );
    } catch (e) {
      if (!mounted) return;
      _showSnack('Update failed: $e', color: Colors.red);
    }
  }

  void _confirmReject(String docId, String name) {
    showDialog(
      context: context,
      builder:
          (ctx) => AlertDialog(
            title: const Text('Reject Applicant?'),
            content: Text('Are you sure you want to reject $name?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel'),
              ),
              TextButton(
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () {
                  Navigator.pop(ctx);
                  _updateStatus(docId, 'rejected', name);
                },
                child: const Text('Reject'),
              ),
            ],
          ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'submitted':
        return Colors.blue;
      case 'under_review':
        return Colors.orange;
      case 'shortlisted':
        return Colors.green;
      case 'test_assigned':
        return Colors.purple;
      case 'interview':
        return Colors.deepPurple;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildMenu(String docId, String name, String currentStatus) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert, color: Colors.grey),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      itemBuilder:
          (_) => [
            if (currentStatus != 'test_assigned' &&
                currentStatus != 'interview' &&
                currentStatus != 'rejected')
              _menuItem(
                'Assign Test',
                Icons.assignment,
                Colors.purple,
                'assign_test',
                currentStatus,
              ),
            if (currentStatus != 'interview' && currentStatus != 'rejected')
              const PopupMenuDivider(),
            _menuItem(
              'Under Review',
              Icons.remove_red_eye_outlined,
              Colors.orange,
              'under_review',
              currentStatus,
            ),
            _menuItem(
              'Shortlist',
              Icons.check_circle_outline,
              Colors.green,
              'shortlisted',
              currentStatus,
            ),
            _menuItem(
              'Schedule Interview',
              Icons.schedule,
              Colors.deepPurple,
              'interview',
              currentStatus,
            ),
            const PopupMenuDivider(),
            _menuItem(
              'Reject',
              Icons.close,
              Colors.red,
              'rejected',
              currentStatus,
            ),
          ],
      onSelected: (value) {
        if (value == 'rejected') {
          _confirmReject(docId, name);
        } else if (value == 'assign_test') {
          _assignAptitudeTest(docId, name);
        } else {
          _updateStatus(docId, value, name);
        }
      },
    );
  }

  PopupMenuItem<String> _menuItem(
    String title,
    IconData icon,
    Color color,
    String value,
    String cur,
  ) {
    final active = cur == value;
    return PopupMenuItem<String>(
      value: value,
      enabled: !active || value == 'assign_test' || value == 'interview',
      child: Row(
        children: [
          Icon(
            icon,
            size: 18,
            color:
                active && value != 'assign_test' && value != 'interview'
                    ? Colors.grey
                    : color,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              color:
                  active && value != 'assign_test' && value != 'interview'
                      ? Colors.grey
                      : Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTestResults(Map<String, dynamic> data) {
    final score = data['aptitudeTestScore'] as int?;
    final total = data['aptitudeTestTotal'] as int?;
    final passed = data['aptitudeTestPassed'] as bool?;
    final submittedAt = (data['testSubmittedAt'] as Timestamp?)?.toDate();
    if (score == null || total == null || submittedAt == null)
      return const SizedBox.shrink();
    final color = passed == true ? Colors.green.shade700 : Colors.red.shade700;
    final bgColor = passed == true ? Colors.green.shade50 : Colors.red.shade50;
    final statusText = passed == true ? 'PASSED' : 'FAILED';
    final formattedDate = DateFormat('MMM dd, h:mm a').format(submittedAt);
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'APTITUDE TEST RESULTS',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  statusText,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.military_tech, size: 16, color: color),
              const SizedBox(width: 8),
              Text(
                'Score: $score / $total',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Submitted: $formattedDate',
            style: TextStyle(fontSize: 11, color: color.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  Widget _buildInterviewDetails(Map<String, dynamic> data) {
    final interviewDate = (data['interviewDate'] as Timestamp?)?.toDate();
    final interviewLink = data['interviewLink']?.toString().trim() ?? '';
    if (interviewDate == null || interviewLink.isEmpty)
      return const SizedBox.shrink();
    final formattedDate = DateFormat('MMM dd, yyyy').format(interviewDate);
    final formattedTime = DateFormat('h:mm a').format(interviewDate);
    final linkDisplay =
        interviewLink.length > 30
            ? '${interviewLink.substring(0, 27)}...'
            : interviewLink;
    final color = Colors.deepPurple.shade700;
    final bgColor = Colors.deepPurple.shade50;
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'SCHEDULED INTERVIEW',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(Icons.calendar_month, size: 16, color: color),
              const SizedBox(width: 8),
              Text(
                '$formattedDate at $formattedTime',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () => _openExternalLink(interviewLink),
            child: Row(
              children: [
                Icon(Icons.link, size: 16, color: color),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    linkDisplay,
                    style: TextStyle(
                      fontSize: 13,
                      color: color,
                      decoration: TextDecoration.underline,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(Icons.open_in_new, size: 14, color: color),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Applicants', style: TextStyle(fontSize: 27)),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder:
                    (ctx) => AlertDialog(
                      title: const Text('Firestore Index Requirement'),
                      content: const Text(
                        "The list sorting/filtering requires composite indexes in Firebase Firestore. If you see a persistent error, copy the error link from the console to create the index in the Firebase Console and restart the app.",
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
              );
            },
            tooltip: 'Index Info',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey[50],
            child: TextField(
              onChanged: (v) => setState(() => searchQuery = v.toLowerCase()),
              decoration: InputDecoration(
                hintText: 'Search by name or phone...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
          ),
          Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: tabs.length,
              itemBuilder: (ctx, i) {
                final tab = tabs[i];
                final display = tab == 'All' ? 'All' : toTitleCase(tab);
                final selected = selectedTab == tab;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(display),
                    selected: selected,
                    onSelected: (_) => setState(() => selectedTab = tab),
                    selectedColor: const Color.fromARGB(255, 21, 57, 103),
                    labelStyle: TextStyle(
                      color: selected ? Colors.white : Colors.grey[700],
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: Colors.grey[200],
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: RefreshIndicator(
              onRefresh: _onRefresh,
              child: StreamBuilder<QuerySnapshot>(
                stream: filteredStream,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting)
                    return const Center(child: CircularProgressIndicator());
                  if (snapshot.hasError) {
                    final errorMessage = snapshot.error.toString();
                    if (errorMessage.contains('failed-precondition') ||
                        errorMessage.contains('The query requires an index')) {
                      final indexLinkMatch = RegExp(
                        r'https://console\.firebase\.google\.com/v1/r/project/[^ \]]+',
                      ).firstMatch(errorMessage)?.group(0);
                      final linkToOpen =
                          indexLinkMatch ??
                          "https://console.firebase.google.com";
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.error,
                                size: 40,
                                color: Colors.red,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'FIREBASE INDEX ERROR:',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red.shade700,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'The query filter/sort combination requires a composite index. Please create the index in the Firebase Console and restart the app.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextButton(
                                onPressed: () async {
                                  final uri = Uri.parse(linkToOpen);
                                  await launchUrl(
                                    uri,
                                    mode: LaunchMode.externalApplication,
                                  );
                                },
                                child: const Text(
                                  "Open Firebase Index Console",
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return Center(
                      child: Text(
                        'Error: ${snapshot.error}',
                        style: const TextStyle(color: Colors.red),
                      ),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty)
                    return Center(
                      child: Text(
                        'No applicants in "${toTitleCase(selectedTab)}"',
                      ),
                    );

                  final docs =
                      snapshot.data!.docs.where((doc) {
                        final data = doc.data()! as Map<String, dynamic>;
                        final name =
                            (data['studentName'] ?? '')
                                .toString()
                                .toLowerCase();
                        final phone = (data['studentPhone'] ?? '').toString();
                        return name.contains(searchQuery) ||
                            phone.contains(searchQuery);
                      }).toList();

                  if (docs.isEmpty && searchQuery.isNotEmpty)
                    return const Center(child: Text('No match found'));

                  return ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: docs.length,
                    itemBuilder: (ctx, idx) {
                      final doc = docs[idx];
                      final data = doc.data()! as Map<String, dynamic>;
                      final name = data['studentName'] ?? 'Unknown';
                      final phone = data['studentPhone'] ?? 'N/A';
                      final appliedAt =
                          (data['appliedAt'] as Timestamp?)?.toDate() ??
                          DateTime.now();
                      final jobId = data['jobId']?.toString() ?? 'N/A';
                      final status = data['status'] ?? 'submitted';
                      final resumeUrl =
                          data['resumeUrl']?.toString().trim() ?? '';
                      final docId = doc.id;
                      final testId =
                          data['aptitudeTestId']?.toString().trim() ?? '';
                      final aptitudeTestScore =
                          data['aptitudeTestScore'] as int?;
                      final avatar =
                          name.isNotEmpty ? name[0].toUpperCase() : 'A';
                      final statusColor = _statusColor(status);
                      final statusText = toTitleCase(status);

                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.only(bottom: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              colors: [
                                Colors.white,
                                statusColor.withOpacity(0.05),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                          ),
                          padding: const EdgeInsets.all(18),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleAvatar(
                                    radius: 28,
                                    backgroundColor: statusColor.withOpacity(
                                      0.2,
                                    ),
                                    child: Text(
                                      avatar,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: statusColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          name,
                                          style: const TextStyle(
                                            fontSize: 19,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          'Job ID: ${jobId.length > 8 ? jobId.substring(0, 8) + '...' : jobId}',
                                          style: TextStyle(
                                            fontSize: 13,
                                            color: Colors.grey[600],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(top: 4),
                                    child: _buildMenu(docId, name, status),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: statusColor.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      statusText,
                                      style: TextStyle(
                                        color: statusColor,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Applied: ${DateFormat('MMM dd, yyyy • h:mm a').format(appliedAt)}',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.phone,
                                    size: 16,
                                    color: Colors.grey,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    'Phone: $phone',
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                ],
                              ),
                              if (aptitudeTestScore != null)
                                _buildTestResults(data),
                              if (status == 'interview')
                                _buildInterviewDetails(data),
                              if (testId.isNotEmpty &&
                                  aptitudeTestScore == null &&
                                  status == 'test_assigned') ...[
                                const SizedBox(height: 16),
                                InkWell(
                                  // Launch the actual quiz screen
                                  onTap: () async {
                                    if (testId.startsWith('http') ||
                                        testId.contains('.')) {
                                      _openExternalLink(testId);
                                    } else {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder:
                                              (_) => AptitudeTestScreen(
                                                applicantName: name,
                                                docId: docId,
                                              ),
                                        ),
                                      );
                                      _onRefresh();
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.purple.shade50,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: Colors.purple.shade100,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        const Icon(
                                          Icons.assignment,
                                          color: Colors.purple,
                                          size: 20,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            testId == 'internal_test'
                                                ? 'Internal Test Assigned (Start Test)'
                                                : 'External Link: ${testId.length > 30 ? '${testId.substring(0, 27)}...' : testId}',
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: Colors.purple[700],
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ),
                                        const Icon(
                                          Icons.open_in_new,
                                          color: Colors.purple,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ] else if (resumeUrl.isNotEmpty) ...[
                                const SizedBox(height: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    InkWell(
                                      onTap: () => _openResume(resumeUrl),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.red.shade50,
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          border: Border.all(
                                            color: Colors.red.shade100,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.picture_as_pdf,
                                              color: Colors.red,
                                              size: 20,
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Open Resume PDF',
                                              style: TextStyle(
                                                color: Colors.red[700],
                                                fontWeight: FontWeight.w600,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'URL: ${resumeUrl.length > 50 ? '${resumeUrl.substring(0, 50)}...' : resumeUrl}',
                                      style: const TextStyle(
                                        fontSize: 10,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ] else ...[
                                const SizedBox(height: 16),
                                Text(
                                  'No resume available',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
