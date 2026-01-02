import 'package:educourse/student_login/view/job_preperation/ai_help_model.dart';
import 'package:educourse/student_login/view/job_preperation/apptitude_model.dart';
import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/custom_cards.dart';
import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:educourse/student_login/view/job_preperation/interview_model.dart';
import 'package:educourse/student_login/view/job_preperation/qna_lab.dart';
import 'package:educourse/student_login/view/job_preperation/resume_analyzer_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';

// =======================================================
// 1. MAIN SCROLLABLE PAGE WIDGET
// =======================================================

class PlacementPrepHubPage extends StatelessWidget {
  const PlacementPrepHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. UI Improvement: Change scaffold background for better contrast
      backgroundColor: kCardBackground,
      body: CustomScrollView(
        slivers: [
          // 2. UI Improvement: Use the new, powerful header
          _buildPowerfulHeader(context),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                // Adjust top padding to account for the curved header
                padding: kContentPadding.copyWith(
                  top: 20,
                  bottom: 80,
                ), // Added bottom padding for FAB clearance
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- 1. Aptitude Practice ---
                    AptitudePracticeCard()
                        .animate()
                        .fadeIn(delay: 200.ms, duration: 400.ms)
                        .slideX(begin: 0.1),
                    const SizedBox(height: 25),

                    // --- 2. Mock Interview ---
                    MockInterviewCard()
                        .animate()
                        .fadeIn(delay: 400.ms, duration: 400.ms)
                        .slideX(begin: -0.1),
                    const SizedBox(height: 25),

                    // --- 3. Resume Analyzer ---
                    ResumeAnalyzerCard()
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 400.ms)
                        .slideX(begin: 0.1),
                    const SizedBox(height: 25),

                    // --- 4. Q&A Library (New Feature) ---
                    const QnALibraryCard()
                        .animate()
                        .fadeIn(delay: 800.ms, duration: 400.ms)
                        .slideX(begin: -0.1),
                    const SizedBox(height: 25),

                    // --- 5. Performance Summary (Progress/Tips) ---
                    ProgressTipsCard()
                        .animate()
                        .fadeIn(delay: 1000.ms, duration: 400.ms)
                        .slideX(begin: 0.1),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        // FIXED: Correctly calls the AI help modal
        onPressed: () => _showAIHelp(context),
        label: const Text("AI Help"),
        icon: const Icon(Icons.psychology_rounded),
        backgroundColor: kWarningColor,
        foregroundColor: kTextColor,
      ).animate().slideY(begin: 0.3, duration: 500.ms),
    );
  }

  // NEW: Powerful Gradient Header
  SliverAppBar _buildPowerfulHeader(BuildContext context) {
    return SliverAppBar(
      automaticallyImplyLeading: false,
      pinned: true, // Pins the header as you scroll
      stretch: true,
      backgroundColor:
          Colors
              .transparent, // Make app bar transparent so the container's decoration is visible
      toolbarHeight: 0,
      expandedHeight: 160, // Increased height for more presence
      flexibleSpace: Container(
        // Decoration for gradient, curved bottom, and shadow
        decoration: BoxDecoration(
          gradient: kPrimaryGradient, // Assumed from constants.dart
          borderRadius: const BorderRadius.vertical(
            bottom: Radius.circular(30), // Modern curved shape
          ),
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(
                255,
                1,
                22,
                64,
              ).withOpacity(0.4), // Assumed from constants.dart
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: FlexibleSpaceBar(
          titlePadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 25,
          ),
          title: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 45),
              Text(
                "Placement Prep Hub 🚀",
                // Adjust text color for contrast with the gradient
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: kPrimaryColor,
                ), // Assumed kPrimaryColor is white/light
              ).animate().fadeIn().moveY(begin: 10),
              const SizedBox(height: 4),
              Text(
                "Smart prep for placements.",
                // Adjust text color for contrast with the gradient
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: kPrimaryColor.withOpacity(0.8),
                ),
              ).animate().fadeIn(delay: 200.ms).moveY(begin: 10),
            ],
          ),
          centerTitle: false,
        ),
      ),
    );
  }

  // CORRECTED: This method now properly shows your AIHelpChatModal
  void _showAIHelp(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (ctx) =>
              const AIHelpChatModal(), // Correctly instantiate and show the modal
    );
  }
}

// =======================================================
// 2. FEATURE CARDS (Delegation) - No changes needed here based on your request
// =======================================================

// --- 2.1. APTITUDE PRACTICE CARD ---
class AptitudePracticeCard extends StatelessWidget {
  AptitudePracticeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFeatureCard(
      title: "AI Aptitude Practice",
      subtitle: "Dynamic quizzes with AI-generated questions and explanations.",
      icon: Icons.auto_stories_rounded,
      iconColor: kSuccessColor,
      onTap: () => _showAptitudeModal(context),
      buttonText: "Start Practice Test",
    );
  }

  void _showAptitudeModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => AptitudeQuizModal(),
    );
  }
}

// --- 2.2. MOCK INTERVIEW CARD (VOICE) ---
class MockInterviewCard extends StatelessWidget {
  MockInterviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomFeatureCard(
      title: "AI Interview Simulation (Voice)",
      subtitle: "Real-time voice-to-text interview with spoken AI feedback.",
      icon: Icons.mic_rounded,
      iconColor: const Color.fromARGB(255, 126, 173, 245),
      onTap: () => _showMockInterviewModal(context),
      buttonText: "Start Voice Interview",
    );
  }

  void _showMockInterviewModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => MockInterviewModal(),
    );
  }
}

// --- 2.3. RESUME ANALYZER CARD ---
class ResumeAnalyzerCard extends StatefulWidget {
  ResumeAnalyzerCard({super.key});

  @override
  State<ResumeAnalyzerCard> createState() => _ResumeAnalyzerCardState();
}

class _ResumeAnalyzerCardState extends State<ResumeAnalyzerCard> {
  // NOTE: Full logic is within ResumeAnalyzerModal and uses FilePicker/GeminiService.
  // This state is just to show a change in the card's text.

  @override
  Widget build(BuildContext context) {
    return CustomFeatureCard(
      title: "Resume Feedback Integration",
      subtitle:
          "Upload your resume for deep AI analysis and keyword suggestions.",
      icon: Icons.description_rounded,
      iconColor: kWarningColor,
      onTap: () => _showResumeAnalyzerModal(context),
      buttonText: "Analyze Resume (PDF/TXT)",
    );
  }

  void _showResumeAnalyzerModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ResumeAnalyzerModal(),
    );
  }
}

// --- 2.4. PROGRESS & TIPS CARD - Dynamic ---
class ProgressTipsCard extends StatefulWidget {
  ProgressTipsCard({super.key});

  @override
  State<ProgressTipsCard> createState() => _ProgressTipsCardState();
}

class _ProgressTipsCardState extends State<ProgressTipsCard> {
  ProgressTipsData? _progressData;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchProgress();
  }

  Future<void> _fetchProgress() async {
    // Ensure GeminiService is correctly provided higher up in your widget tree (e.g., in main.dart)
    final service = Provider.of<GeminiService>(context, listen: false);
    setState(() => _isLoading = true);
    try {
      final data = await service.fetchProgressTips(); // Assumed method
      setState(() => _progressData = data);
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to load progress: $e')));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ensure ShimmerLoadingCard is defined in custom_cards.dart
    if (_isLoading && _progressData == null) {
      return const ShimmerLoadingCard();
    }

    // Ensure CustomCard is defined in custom_cards.dart
    return CustomCard(
      padding: kContentPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Your Performance Summary",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Icon(
                Icons.bar_chart_rounded,
                color: kAccentColor.withOpacity(0.8),
              ),
            ],
          ),
          const Divider(height: 25),
          if (_isLoading)
            Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: kAccentColor,
                size: 30,
              ),
            )
          else if (_progressData != null)
            _buildProgressView(_progressData!),

          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _isLoading ? null : _fetchProgress,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Regenerate Smart Tips"),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressView(ProgressTipsData data) {
    final double readiness = data.readinessPercent / 100.0;
    final int apt = data.aptitudeScore;
    final int inter = data.interviewScore;
    final int resume = data.resumeScore;
    final List<String> tips = data.dynamicTips;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          // Ensure CircularProgressIndicatorWidget is defined in custom_cards.dart
          child: CircularProgressIndicatorWidget(
            readiness: readiness,
            label: "Readiness: ${data.readinessPercent}%",
          ),
        ).animate().fadeIn(),
        const Divider(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildMiniStat(
              Icons.trending_up_rounded,
              "Aptitude",
              "$apt%",
              kSuccessColor,
            ),
            _buildMiniStat(
              Icons.star_half_rounded,
              "Interview",
              "$inter%",
              kAccentColor,
            ),
            _buildMiniStat(
              Icons.description_rounded,
              "Resume",
              "$resume%",
              kWarningColor,
            ),
          ],
        ),
        const Divider(height: 30),

        Text(
          "AI Improvement Tips",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 10),

        ...tips.asMap().entries.map(
          (entry) => TipCard(
                // Ensure TipCard is defined in custom_cards.dart
                title: entry.value,
                icon: Icons.lightbulb_outline_rounded,
                color: const Color.fromARGB(255, 74, 145, 250).withOpacity(0.8),
              )
              .animate()
              .fadeIn(delay: (200 * entry.key).ms, duration: 400.ms)
              .slideY(begin: 0.2),
        ),
      ],
    );
  }

  Widget _buildMiniStat(
    IconData icon,
    String title,
    String value,
    Color color,
  ) {
    return Column(
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: kTextColor,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(title, style: TextStyle(color: kMutedTextColor, fontSize: 12)),
      ],
    );
  }
}

// =======================================================
// 3. REUSABLE COMPONENTS - These are expected to be in custom_cards.dart
// =======================================================

// If TipCard is also used here (and not just in custom_cards.dart as a helper),
// make sure its definition is available to this file, or it's simply a delegate
// to the one in custom_cards.dart. I've removed the duplicate definitions here
// assuming they are centralized in custom_cards.dart as they should be.
/*
class TipCard extends StatelessWidget { ... }
class CircularProgressIndicatorWidget extends StatelessWidget { ... }
*/
