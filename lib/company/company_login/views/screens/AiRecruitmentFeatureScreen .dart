// main.dart
// This single file contains the complete, FULLY DYNAMIC Flutter feature.
// It will not run until you add your Gemini API key at the bottom.

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart'; // For some icons
import 'dart:math'; // For dummy chart data
import 'dart:convert'; // For handling JSON data
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

// --- Add these dependencies to your pubspec.yaml ---
// dependencies:
//   flutter:
//     sdk: flutter
//   google_generative_ai: ^0.4.3
//   flutter_animate: ^4.5.0
//   cached_network_image: ^3.3.1
//   fl_chart: ^0.68.0
//   loading_animation_widget: ^1.2.1
// -----------------------------------------------------

// --- App Theme Colors (Based on your request) ---
const kAppBarPurple = Color(0xFF163968); // Dark Purple
// backgroundColor: Color(0xFF163968),
const kIndigoGradientStart = Color(0xFF163968);
const kIndigoGradientEnd = Color(0xFF163968);
const kButtonGradient = LinearGradient(
  colors: [kIndigoGradientEnd, kIndigoGradientStart],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Company Dashboard',
//       theme: ThemeData(
//         primaryColor: kAppBarPurple,
//         scaffoldBackgroundColor: const Color(0xFFF4F7FA), // Light grey bg
//         fontFamily: 'Roboto', // A clean, professional font
//         appBarTheme: const AppBarTheme(
//           backgroundColor: kAppBarPurple,
//           elevation: 0,
//           titleTextStyle: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//           iconTheme: IconThemeData(color: Colors.white),
//         ),
//         cardTheme: CardThemeData(
//           elevation: 4,
//           shadowColor: Colors.black.withOpacity(0.1),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16.0),
//           ),
//         ),
//       ),
//       home: const DummyHomeScreen(), // Starts with your dummy home screen
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // -------------------------------------------------------------------
// // 1. DUMMY HOME SCREEN (As you requested)
// // This screen mimics your "Overview" screenshot to provide an entry point.
// // -------------------------------------------------------------------

// class DummyHomeScreen extends StatelessWidget {
//   const DummyHomeScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Overview'),
//         leading: const Icon(Icons.menu),
//         actions: [
//           IconButton(
//             icon: const Icon(CupertinoIcons.bell_fill),
//             onPressed: () {},
//           ),
//           const Padding(
//             padding: EdgeInsets.all(8.0),
//             child: CircleAvatar(
//               backgroundImage: NetworkImage(
//                   'https://i.pravatar.cc/150?img=12'), // Dummy profile pic
//             ),
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Quick Navigation',
//                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//               ),
//               const SizedBox(height: 16),
//               // --- Your existing UI cards ---
//               Row(
//                 children: [
//                   Expanded(
//                     child: _buildQuickNavCard(
//                       context,
//                       icon: CupertinoIcons.person_3_fill,
//                       label: 'Manage Students',
//                       color: Colors.blue.shade700,
//                       onTap: () {
//                         // Your existing navigation
//                       },
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: _buildQuickNavCard(
//                       context,
//                       icon: CupertinoIcons.flame_fill,
//                       label: 'New Hackathon',
//                       color: Colors.red.shade600,
//                       onTap: () {
//                         // Your existing navigation
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               // --- THE DUMMY BUTTON FOR YOUR NEW FEATURE ---
//               _buildQuickNavCard(
//                 context,
//                 icon: CupertinoIcons.sparkles,
//                 label: 'AI Recruitment Assistant',
//                 color: kAppBarPurple,
//                 onTap: () {
//                   // This is the navigation you requested
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) =>
//                           const AiRecruitmentFeatureScreen(),
//                     ),
//                   );
//                 },
//               ),
//               const SizedBox(height: 24),
//               // Placeholder for other content from your screenshots
//               Text(
//                 'Upcoming Deadlines & Events',
//                 style: Theme.of(context).textTheme.titleLarge?.copyWith(
//                       fontWeight: FontWeight.bold,
//                     ),
//               ),
//               const SizedBox(height: 16),
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     children: [
//                       _buildDeadlineItem('Q4 Budget Review', 'Oct 15', Colors.red),
//                       _buildDeadlineItem('Student Placement Drive', 'Oct 20', Colors.green),
//                       _buildDeadlineItem('AI Challenge Submission', 'Nov 05', Colors.orange),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildQuickNavCard(
//     BuildContext context, {
//     required IconData icon,
//     required String label,
//     required Color color,
//     required VoidCallback onTap,
//   }) {
//     return Card(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(16.0),
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, size: 36, color: color),
//               const SizedBox(height: 12),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 15,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildDeadlineItem(String title, String date, Color dotColor) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           Container(
//             width: 10,
//             height: 10,
//             decoration: BoxDecoration(
//               color: dotColor,
//               shape: BoxShape.circle,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(title, style: const TextStyle(fontSize: 16)),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//             decoration: BoxDecoration(
//               color: dotColor.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Text(
//               date,
//               style: TextStyle(color: dotColor, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// -------------------------------------------------------------------
// 2. AI RECRUITMENT FEATURE SCREEN
// This is the main screen for your new feature.
// -------------------------------------------------------------------

class AiRecruitmentFeatureScreen extends StatefulWidget {
  const AiRecruitmentFeatureScreen({super.key});

  @override
  State<AiRecruitmentFeatureScreen> createState() =>
      _AiRecruitmentFeatureScreenState();
}

class _AiRecruitmentFeatureScreenState
    extends State<AiRecruitmentFeatureScreen> {
  final _jobTitleController = TextEditingController();
  final _geminiService = GeminiService(); // This is the DYNAMIC service

  bool _isLoading = false;
  AiRecruitmentData? _generatedData;
  String? _errorMessage;

  // This function now ONLY calls the real Gemini service
  Future<void> _generateRecruitmentData() async {
    if (_jobTitleController.text.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter a job role.';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _generatedData = null; // Clear old data
    });

    try {
      // --- THIS IS THE DYNAMIC API CALL ---
      // It calls the 100% dynamic function
      final data = await _geminiService.getRealDataFromGemini(
        _jobTitleController.text,
      );
      // ----------------------------------

      setState(() {
        _generatedData = data;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        // Show the real error from the API
        _errorMessage = 'Error: ${e.toString()}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'AI Recruitment Assistant',
          style: TextStyle(color: Colors.white),
        ),
        // foregroundColor: Colors.white,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: kButtonGradient),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- 1. Input Card ---
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    TextField(
                      controller: _jobTitleController,
                      decoration: InputDecoration(
                        labelText: 'Enter Job Role',
                        hintText: 'e.g., Flutter Developer Intern',
                        prefixIcon: const Icon(Icons.work_outline),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // --- Generate Button ---
                    _isLoading
                        ? Center(
                          child: LoadingAnimationWidget.progressiveDots(
                            color: kAppBarPurple,
                            size: 60,
                          ),
                        )
                        : InkWell(
                          onTap: _generateRecruitmentData,
                          borderRadius: BorderRadius.circular(12),
                          child: Ink(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              gradient: kButtonGradient,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: kAppBarPurple.withOpacity(0.4),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  CupertinoIcons.sparkles,
                                  color: Colors.white,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Generate JD',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                    if (_errorMessage != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            // --- 2. Loading Shimmer ---
            if (_isLoading) _buildShimmerLoading(),

            // --- 3. Generated Results ---
            if (_generatedData != null)
              Column(
                children: [
                  _buildJdAndSkillsCard(_generatedData!),
                  const SizedBox(height: 16),
                  _buildJdOptimizerCard(_generatedData!),
                  const SizedBox(height: 16),
                  _buildPosterCard(_generatedData!, _jobTitleController.text),
                  const SizedBox(height: 16),
                  _buildInterviewPlanner(_generatedData!),
                  const SizedBox(height: 16),
                  _buildAnalyticsDashboard(_generatedData!),
                ],
              ).animate().fadeIn(duration: 500.ms), // Animate results
          ],
        ),
      ),
    );
  }

  // --- UI WIDGETS FOR GENERATED DATA ---

  // --- Shimmer Loading Widget ---
  Widget _buildShimmerLoading() {
    return Column(
          children: [
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _shimmerBox(width: 150, height: 20),
                    const SizedBox(height: 16),
                    _shimmerBox(width: double.infinity, height: 15),
                    const SizedBox(height: 8),
                    _shimmerBox(width: double.infinity, height: 15),
                    const SizedBox(height: 8),
                    _shimmerBox(width: 200, height: 15),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _shimmerBox(width: 200, height: 20),
                    const SizedBox(height: 16),
                    _shimmerBox(width: double.infinity, height: 30),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: SizedBox(
                height: 300,
                child: Center(
                  child: _shimmerBox(width: double.infinity, height: 300),
                ),
              ),
            ),
          ],
        )
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(duration: 1200.ms, color: Colors.grey.shade300);
  }

  Widget _shimmerBox({required double width, required double height}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.grey.shade400,
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  // --- Job Description & Skills Card ---
  Widget _buildJdAndSkillsCard(AiRecruitmentData data) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('Job Description', CupertinoIcons.doc_text_fill),
            const SizedBox(height: 10),
            Text(
              data.jobDescription,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade800,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
            _buildSectionTitle(
              'Required Skills',
              CupertinoIcons.staroflife_fill,
            ),
            const SizedBox(height: 10),
            Text(
              'Technical Skills',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            _buildChipList(data.techSkills, Colors.blue.shade700),
            const SizedBox(height: 16),
            Text('Soft Skills', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            _buildChipList(data.softSkills, Colors.green.shade700),
            const SizedBox(height: 20),
            _buildSectionTitle(
              'Salary Range (Approx)',
              CupertinoIcons.money_dollar_circle_fill,
            ),
            const SizedBox(height: 10),
            Text(
              data.salaryRange,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- JD Optimizer Card ---
  Widget _buildJdOptimizerCard(AiRecruitmentData data) {
    final scoreColor =
        data.jdAttractionScore < 40
            ? Colors.red
            : data.jdAttractionScore < 75
            ? Colors.orange
            : Colors.green;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(
              'JD Attraction Score',
              CupertinoIcons.graph_circle_fill,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  '${data.jdAttractionScore}/100',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: scoreColor,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: data.jdAttractionScore / 100.0,
                      minHeight: 12,
                      valueColor: AlwaysStoppedAnimation(scoreColor),
                      backgroundColor: scoreColor.withOpacity(0.2),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 10),
            _buildSectionTitle('AI Suggestion', CupertinoIcons.lightbulb_fill),
            const SizedBox(height: 10),
            Text(
              data.jdSuggestion,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade800,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- AI Poster Card (The main visual) ---
  Widget _buildPosterCard(AiRecruitmentData data, String jobTitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AI-Generated Job Poster',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          clipBehavior: Clip.antiAlias, // Important for rounded corners
          elevation: 10,
          shadowColor: kAppBarPurple.withOpacity(0.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Container(
            width: double.infinity,
            height: 450, // Fixed height for a poster look
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [kIndigoGradientStart, Color(0xFF3a0ca3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Stack(
              children: [
                // --- Background Gradient Overlay ---
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.black.withOpacity(0.3),
                        Colors.transparent,
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
                // --- Content ---
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // --- Header: Logo and Tagline ---
                      Row(
                        children: [
                          // Dynamic Company Logo
                          ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: CachedNetworkImage(
                              imageUrl: data.companyLogoUrl,
                              width: 60,
                              height: 60,
                              fit: BoxFit.cover,
                              placeholder:
                                  (context, url) =>
                                      Container(color: Colors.white24),
                              errorWidget:
                                  (context, url, error) =>
                                      const Icon(Icons.business),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Text(
                              data.posterTagline,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      // --- Main Job Title ---
                      Text(
                        // Use the job title from the text field for a dynamic feel
                        jobTitle.isEmpty ? "Sample Job Title" : jobTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black26,
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      // --- Job Summary ---
                      Text(
                        data.posterSummary,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 18,
                          height: 1.4,
                        ),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      // --- "Apply Now" Button (UI Only) ---
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Text(
                            'Apply Now',
                            style: TextStyle(
                              color: kAppBarPurple,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // --- Share/Save Buttons ---
        Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  /* TODO: Implement save logic */
                },
                icon: const Icon(Icons.save_alt),
                label: const Text('Save Poster'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: Colors.white,
                  foregroundColor: const Color.fromARGB(255, 35, 2, 59),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: kAppBarPurple),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  /* TODO: Implement share logic */
                },
                icon: const Icon(Icons.share),
                label: const Text('Share'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  backgroundColor: kAppBarPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // --- Interview Planner Card ---
  Widget _buildInterviewPlanner(AiRecruitmentData data) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('AI Interview Planner', CupertinoIcons.calendar),
            const SizedBox(height: 16),
            // Using a TabController to match your app's existing UI
            DefaultTabController(
              length: data.interviewRounds.length,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TabBar(
                    isScrollable: true,
                    labelColor: const Color.fromARGB(255, 224, 203, 239),
                    unselectedLabelColor: Colors.grey.shade600,
                    indicatorColor: kAppBarPurple,
                    indicatorWeight: 3,
                    labelStyle: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    tabs:
                        data.interviewRounds
                            .map((round) => Tab(text: round.roundName))
                            .toList(),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 300, // Fixed height for the TabBarView
                    child: TabBarView(
                      children:
                          data.interviewRounds
                              .map(
                                (round) => _buildQuestionList(round.questions),
                              )
                              .toList(),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                /* TODO: Implement PDF export */
              },
              icon: const Icon(Icons.picture_as_pdf),
              label: const Text('Export Questions as PDF'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red.shade700,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for interview questions
  Widget _buildQuestionList(List<String> questions) {
    return ListView.builder(
      itemCount: questions.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${index + 1}.',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: kAppBarPurple,
                  fontSize: 16,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  questions[index],
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- Analytics Dashboard Card ---
  Widget _buildAnalyticsDashboard(AiRecruitmentData data) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle(
              'Analytics Dashboard',
              CupertinoIcons.chart_bar_fill,
            ),
            const SizedBox(height: 16),
            // --- Stat Cards (matching your UI style) ---
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    'Total JDs',
                    '1',
                    Colors.purple.shade700,
                    CupertinoIcons.doc_chart_fill,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Avg. Score',
                    '${data.jdAttractionScore}',
                    Colors.orange.shade700,
                    CupertinoIcons.checkmark_shield_fill,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    'Top Role',
                    _jobTitleController.text.split(' ').first.isEmpty
                        ? 'N/A'
                        : _jobTitleController.text.split(' ').first,
                    Colors.blue.shade700,
                    CupertinoIcons.briefcase_fill,
                    isSmallText: true,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'JDs Generated (Last 7 Days)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            // --- Dynamic Chart ---
            SizedBox(
              height: 200,
              child: LineChart(
                _createDummyChartData(),
              ).animate().fadeIn(duration: 600.ms),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for Stat Cards
  Widget _buildStatCard(
    String title,
    String value,
    Color color,
    IconData icon, {
    bool isSmallText = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: isSmallText ? 16 : 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(fontSize: 14, color: color.withOpacity(0.8)),
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets ---
  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: kAppBarPurple, size: 22),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: kAppBarPurple,
          ),
        ),
      ],
    );
  }

  Widget _buildChipList(List<String> items, Color color) {
    return Wrap(
      spacing: 8.0,
      runSpacing: 6.0,
      children:
          items
              .map(
                (item) => Chip(
                  label: Text(item),
                  labelStyle: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                  ),
                  backgroundColor: color.withOpacity(0.1),
                  side: BorderSide.none,
                ),
              )
              .toList(),
    );
  }

  // --- Dummy Chart Data ---
  LineChartData _createDummyChartData() {
    final random = Random();
    final spots = List.generate(
      7,
      (index) =>
          FlSpot(index.toDouble(), (random.nextDouble() * 5) + 1), // 1-6 JDs
    );
    // Add today's generated JD
    spots.add(FlSpot(7, spots.last.y + 1));

    return LineChartData(
      gridData: const FlGridData(show: false),
      titlesData: FlTitlesData(
        leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        rightTitles: const AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            getTitlesWidget: (value, meta) {
              const style = TextStyle(color: Colors.grey, fontSize: 12);
              switch (value.toInt()) {
                case 1:
                  return const Text('Mon', style: style);
                case 2:
                  return const Text('Tue', style: style);
                case 3:
                  return const Text('Wed', style: style);
                case 4:
                  return const Text('Thu', style: style);
                case 5:
                  return const Text('Fri', style: style);
                case 6:
                  return const Text('Sat', style: style);
                case 7:
                  return const Text('Sun', style: style);
              }
              return const Text('');
            },
          ),
        ),
      ),
      borderData: FlBorderData(show: false),
      lineBarsData: [
        LineChartBarData(
          spots: spots,
          isCurved: true,
          gradient: const LinearGradient(
            colors: [kIndigoGradientEnd, kIndigoGradientStart],
          ),
          barWidth: 5,
          isStrokeCapRound: true,
          dotData: const FlDotData(show: false),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: [
                kIndigoGradientEnd.withOpacity(0.3),
                kIndigoGradientStart.withOpacity(0.0),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------------------
// 3. DATA MODELS (NOW WITH .fromJson)
// These classes now know how to build themselves from Gemini's JSON response.
// -------------------------------------------------------------------

class AiRecruitmentData {
  final String jobDescription;
  final List<String> techSkills;
  final List<String> softSkills;
  final String salaryRange;
  final String jobTagline;
  final int jdAttractionScore;
  final String jdSuggestion;
  final String posterTagline;
  final String posterSummary;
  final String companyLogoUrl;
  final List<InterviewRound> interviewRounds;

  AiRecruitmentData({
    required this.jobDescription,
    required this.techSkills,
    required this.softSkills,
    required this.salaryRange,
    required this.jobTagline,
    required this.jdAttractionScore,
    required this.jdSuggestion,
    required this.posterTagline,
    required this.posterSummary,
    required this.companyLogoUrl,
    required this.interviewRounds,
  });

  // --- NEW ---
  // Factory constructor to create an instance from a JSON map
  factory AiRecruitmentData.fromJson(Map<String, dynamic> json) {
    var roundsList = json['interviewRounds'] as List? ?? [];
    List<InterviewRound> rounds =
        roundsList.map((i) => InterviewRound.fromJson(i)).toList();

    return AiRecruitmentData(
      jobDescription: json['jobDescription'] ?? 'No description provided.',
      techSkills: List<String>.from(json['techSkills'] ?? []),
      softSkills: List<String>.from(json['softSkills'] ?? []),
      salaryRange: json['salaryRange'] ?? 'Not specified',
      jobTagline: json['jobTagline'] ?? 'Join our team!',
      jdAttractionScore: (json['jdAttractionScore'] ?? 0).toInt(),
      jdSuggestion: json['jdSuggestion'] ?? 'No suggestions.',
      posterTagline: json['posterTagline'] ?? 'We\'re Hiring!',
      posterSummary: json['posterSummary'] ?? 'Apply today.',
      companyLogoUrl:
          json['companyLogoUrl'] ??
          'https://i.pravatar.cc/150?img=7', // Fallback logo
      interviewRounds: rounds,
    );
  }
}

class InterviewRound {
  final String roundName;
  final List<String> questions;
  InterviewRound({required this.roundName, required this.questions});

  // --- NEW ---
  // Factory constructor to create an instance from a JSON map
  factory InterviewRound.fromJson(Map<String, dynamic> json) {
    return InterviewRound(
      roundName: json['roundName'] ?? 'General Round',
      questions: List<String>.from(json['questions'] ?? []),
    );
  }
}

// -------------------------------------------------------------------
// 4. 100% DYNAMIC GEMINI SERVICE
// This service now ONLY calls the real Gemini API.
// The static getMockData() function is GONE.
// -------------------------------------------------------------------

class GeminiService {
  // --- This is the ONLY function. It calls the real Gemini API. ---
  Future<AiRecruitmentData> getRealDataFromGemini(String jobTitle) async {
    //
    // --- !!! PASTE YOUR KEY HERE !!! ---
    //
    const String YOUR_GEMINI_API_KEY =
        'GEMINI_API_KEY_REDACTED';
    //
    // --- !!! PASTE YOUR KEY HERE !!! ---
    //

    if (YOUR_GEMINI_API_KEY == 'YOUR_GEMINI_API_KEY_HERE') {
      throw Exception(
        'Please add your Gemini API Key to the GeminiService class.',
      );
    }

    // 1. Initialize the model
    final model = GenerativeModel(
      model: 'gemini-2.5-flash', // Using a fast model
      apiKey: YOUR_GEMINI_API_KEY,
      generationConfig: GenerationConfig(
        responseMimeType: 'application/json', // Force JSON output
      ),
    );

    // 2. Create your complex prompt
    //    We ask Gemini to return ONLY a valid JSON object.
    final prompt = '''
    As an expert HR and recruitment specialist, generate a complete recruitment package for the job role: "$jobTitle".
    Respond ONLY with a valid JSON object (no markdown, no ```json tags, just the raw JSON) in the following format:
    {
      "jobDescription": "A detailed job description...",
      "techSkills": ["skill1", "skill2"],
      "softSkills": ["skill1", "skill2"],
      "salaryRange": "approximate salary range",
      "jobTagline": "A short, catchy tagline for a job card",
      "jdAttractionScore": 85,
      "jdSuggestion": "A suggestion to improve the JD",
      "posterTagline": "A short tagline for the top of the poster",
      "posterSummary": "A 2-3 line summary for the poster",
      "companyLogoUrl": "https://i.pravatar.cc/150?img=${Random().nextInt(70)}",
      "interviewRounds": [
        {
          "roundName": "Aptitude Round",
          "questions": ["q1", "q2", "q3"]
        },
        {
          "roundName": "Technical Round",
          "questions": ["q1", "q2", "q3"]
        },
        {
          "roundName": "HR Round",
          "questions": ["q1", "q2", "q3"]
        }
      ]
    }
    ''';

    // 3. Send the request
    try {
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      final text = response.text;

      if (text == null) {
        throw Exception('Gemini returned no data.');
      }

      // 4. Parse the JSON response
      final jsonResponse = jsonDecode(text) as Map<String, dynamic>;

      // 5. Create and return the AiRecruitmentData object
      return AiRecruitmentData.fromJson(jsonResponse);
    } catch (e) {
      print('Error from Gemini: ${e.toString()}');
      throw Exception(
        'Failed to get dynamic data from Gemini. Check your API key and prompt.',
      );
    }
  }
}
