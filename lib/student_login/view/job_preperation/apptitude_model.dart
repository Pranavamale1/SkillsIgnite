import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/custom_cards.dart';
import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import 'package:flutter_animate/flutter_animate.dart'; // Import for animations

// --- NEW: Define stages for the quiz modal ---
enum QuizStage {
  loading,
  quizInProgress,
  quizFinished,
} // Removed topicSelection

class AptitudeQuizModal extends StatefulWidget {
  AptitudeQuizModal({super.key});

  @override
  State<AptitudeQuizModal> createState() => _AptitudeQuizModalState();
}

class _AptitudeQuizModalState extends State<AptitudeQuizModal> {
  // --- State Variables ---
  QuizModel? _quiz;
  int _currentIndex = 0;
  int? _selectedOptionIndex;
  bool _evaluated = false;
  int _score = 0;
  String? _geminiFeedback;

  // --- NEW: State management for flow ---
  QuizStage _stage = QuizStage.loading; // Directly start with loading
  String _finalAdvice = "";
  String _currentTopicTitle = "Important Aptitude Test"; // Default topic title
  final int _numberOfQuestions = 5; // Fixed number of questions

  @override
  void initState() {
    super.initState();
    _fetchQuiz(); // Automatically start fetching quiz
  }

  Future<void> _fetchQuiz() async {
    final service = Provider.of<GeminiService>(context, listen: false);

    setState(() {
      _stage = QuizStage.loading; // Set loading state
      _quiz = null;
      _currentIndex = 0;
      _selectedOptionIndex = null;
      _evaluated = false;
      _score = 0;
      _geminiFeedback = null;
    });

    try {
      // Fetch a general aptitude set, asking for 20 questions
      _quiz = await service.fetchAptitudeSet(
        topic: "Important Aptitude Test", // Fixed topic for generation
        numQuestions: _numberOfQuestions,
      ); // Request 20 questions

      if (_quiz != null && _quiz!.questions.isNotEmpty) {
        setState(() {
          _currentTopicTitle =
              _quiz!.topic; // Use topic title from Gemini if available
          _stage = QuizStage.quizInProgress; // Move to quiz
        });
      } else {
        // Handle case where API returns no questions
        setState(() {
          _stage =
              QuizStage
                  .quizFinished; // Show an error in results view if no questions
          _finalAdvice =
              "Failed to generate aptitude questions. Please try again.";
          _score = 0; // Ensure score is 0 on failure
        });
      }
    } catch (e) {
      // Handle error
      setState(() {
        _stage = QuizStage.quizFinished; // Show an error in results view
        _finalAdvice = 'Failed to load quiz: ${e.toString()}';
        _score = 0; // Ensure score is 0 on failure
      });
    }
  }

  void _handleOptionTap(int optionIndex) {
    if (_evaluated) return;
    setState(() {
      _selectedOptionIndex = optionIndex;
    });
  }

  void _submitAnswer() {
    if (_evaluated || _selectedOptionIndex == null || _quiz == null) return;

    final question = _quiz!.questions[_currentIndex];
    final bool isCorrect = _selectedOptionIndex == question.answerIndex;

    setState(() {
      _evaluated = true;
      if (isCorrect) {
        _score++;
      }
    });

    // Simulate AI feedback delay
    Future.delayed(const Duration(milliseconds: 300), () {
      if (!mounted) return;

      ///here i have made the hange

      setState(() {
        _geminiFeedback =
            isCorrect
                ? "✅ Correct! Explanation: ${question.explanation}"
                : "❌ Incorrect. The correct answer is '${question.options[question.answerIndex]}'. Explanation: ${question.explanation}";
      });
    });
  }

  void _goToNext() {
    if (_quiz == null) return;
    if (_currentIndex < _quiz!.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _evaluated = false;
        _selectedOptionIndex = null;
        _geminiFeedback = null;
      });
    } else {
      _showFinalResults(); // Move to the results screen
    }
  }

  void _showFinalResults() {
    final total = _quiz?.questions.length ?? _numberOfQuestions;
    final percent = total > 0 ? (_score / total) * 100 : 0.0;

    // Generate dynamic feedback
    if (percent == 100) {
      _finalAdvice =
          "Perfect Score! 🏆 You're an aptitude master. Fantastic job!";
    } else if (percent >= 75) {
      _finalAdvice =
          "Excellent work! You have a strong grasp of aptitude. Review the missed questions for perfection.";
    } else if (percent >= 50) {
      _finalAdvice =
          "Good effort! You're on the right track. Consistent practice will boost your score significantly.";
    } else {
      _finalAdvice =
          "A solid start. Aptitude can be tricky! Let's review the basics and try again. Every attempt helps you learn!";
    }

    setState(() {
      _stage = QuizStage.quizFinished;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: BoxDecoration(
        color: kCardBackground, // Use the lighter gray for the modal background
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        children: [
          // --- Consistent Header ---
          Container(
            padding: kContentPadding,
            decoration: const BoxDecoration(
              color: kPrimaryColor, // White header
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "AI Aptitude Quiz",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                  color: kMutedTextColor,
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: kMutedTextColor),

          // --- Dynamic Body based on Stage ---
          Expanded(child: _buildBody()),
        ],
      ),
    );
  }

  Widget _buildBody() {
    switch (_stage) {
      case QuizStage.loading:
        return _buildLoading();
      case QuizStage.quizInProgress:
        return _buildQuizView();
      case QuizStage.quizFinished:
        return _buildResultsView();
    }
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LoadingAnimationWidget.staggeredDotsWave(
            color: kAccentColor,
            size: 50,
          ),
          const SizedBox(height: 20),
          Text(
            "Generating Important Aptitude Test (5 Questions)...",
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 300.ms),
        ],
      ),
    );
  }

  // --- NEW: Final Results Screen ---
  Widget _buildResultsView() {
    final total = _quiz?.questions.length ?? _numberOfQuestions;
    final bool isPerfect = _score == total;

    return Center(
      child: Padding(
        padding: kContentPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isPerfect ? Icons.emoji_events_rounded : Icons.task_alt_rounded,
              size: 100,
              color: isPerfect ? kWarningColor : kSuccessColor,
            ).animate().scale(
              delay: 200.ms,
              duration: 500.ms,
              curve: Curves.elasticOut,
            ),
            const SizedBox(height: 20),
            Text(
              "Test Completed!",
              style: Theme.of(context).textTheme.headlineLarge,
            ).animate().fadeIn(delay: 300.ms),
            const SizedBox(height: 10),
            Text(
              "Your Score: $_score / $total",
              style: Theme.of(
                context,
              ).textTheme.headlineSmall!.copyWith(color: kAccentColor),
            ).animate().fadeIn(delay: 400.ms),
            const SizedBox(height: 25),
            CustomCard(
              backgroundColor: kPrimaryColor, // White card on gray background
              padding: const EdgeInsets.all(20),
              child: Text(
                _finalAdvice, // The dynamic AI feedback
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center,
              ),
            ).animate().fadeIn(delay: 500.ms),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _fetchQuiz, // Start a new quiz directly
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Take Another Test"),
              ),
            ).animate().fadeIn(delay: 600.ms),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Done"),
              ),
            ).animate().fadeIn(delay: 700.ms),
          ],
        ),
      ),
    );
  }

  // --- MODIFIED: _buildQuizView for more color and vibrancy ---
  Widget _buildQuizView() {
    if (_quiz == null || _quiz!.questions.isEmpty) {
      return Center(
        child: Text(
          "No questions were generated. Please try again.",
          style: TextStyle(color: kErrorColor),
        ),
      );
    }

    final q = _quiz!.questions[_currentIndex];
    final progress = (_currentIndex + 1) / _quiz!.questions.length;
    final isLast = _currentIndex == _quiz!.questions.length - 1;

    // --- Dynamic colors for progress and question count ---
    final Color progressColor =
        HSVColor.fromAHSV(
          1.0,
          progress * 120,
          0.8,
          0.9,
        ).toColor(); // Green-yellow-orange gradient
    final Color questionCountColor =
        HSVColor.fromAHSV(1.0, (1 - progress) * 120, 0.7, 0.7).toColor();

    return Padding(
      padding: kContentPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Progress Bar ---
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: progress,
              color: progressColor, // Dynamic progress color
              backgroundColor: kMutedTextColor.withOpacity(0.1),
              minHeight: 10,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Question ${_currentIndex + 1} of ${_quiz!.questions.length} - ${_currentTopicTitle}",
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
              color: questionCountColor,
              fontWeight: FontWeight.bold,
            ), // Dynamic color
          ).animate().fadeIn(delay: 100.ms),
          const SizedBox(height: 20),

          // --- Question Card ---
          Expanded(
            child: CustomCard(
              backgroundColor: kPrimaryColor,
              padding: const EdgeInsets.all(20),
              // Added subtle animation to question card
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Q${_currentIndex + 1}: ${q.q}",
                      style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: kAccentDark,
                      ), // Stronger question color
                    ).animate().fadeIn(delay: 200.ms).slideY(begin: 0.1),
                    const SizedBox(height: 20),
                    ...List.generate(
                      q.options.length,
                      (i) => _buildOptionTile(q, i),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // --- Feedback Box ---
          if (_geminiFeedback != null)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10.0),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (q.answerIndex == _selectedOptionIndex
                        ? kSuccessColor
                        : kErrorColor)
                    .withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: (q.answerIndex == _selectedOptionIndex
                          ? kSuccessColor
                          : kErrorColor)
                      .withOpacity(0.4),
                ),
              ),
              child: Text(
                _geminiFeedback!,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color:
                      q.answerIndex == _selectedOptionIndex
                          ? kSuccessColor
                          : kErrorColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ).animate().fadeIn(),
          const SizedBox(height: 10),

          // --- Submit/Next Button ---
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed:
                  _evaluated
                      ? _goToNext
                      : (_selectedOptionIndex != null ? _submitAnswer : null),
              icon: Icon(
                _evaluated
                    ? (isLast
                        ? Icons.leaderboard_rounded
                        : Icons.arrow_forward_ios_rounded)
                    : Icons.check_circle_rounded,
                color: kPrimaryColor,
              ),
              label: Text(
                _evaluated
                    ? (isLast ? "View Results" : "Next Question")
                    : "Check Answer",
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _selectedOptionIndex != null
                        ? kAccentColor
                        : kMutedTextColor,
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  // --- MODIFIED: Option Tile Widget for more color and interactivity ---
  Widget _buildOptionTile(AptitudeQuestion q, int index) {
    final isSelected = _selectedOptionIndex == index;
    final isCorrect = index == q.answerIndex;
    final isEvaluated = _evaluated;

    Color buttonBgColor = kPrimaryColor;
    Color borderColor = kMutedTextColor.withOpacity(0.3);
    Color textColor = kTextColor;
    Widget? icon;

    if (isEvaluated) {
      if (isCorrect) {
        buttonBgColor = kSuccessColor.withOpacity(0.15);
        borderColor = kSuccessColor;
        textColor = kSuccessColor;
        icon = const Icon(Icons.check_circle, color: kSuccessColor);
      } else if (isSelected) {
        buttonBgColor = kErrorColor.withOpacity(0.15);
        borderColor = kErrorColor;
        textColor = kErrorColor;
        icon = const Icon(Icons.cancel, color: kErrorColor);
      } else {
        // Other non-selected, incorrect options
        buttonBgColor = kPrimaryColor.withOpacity(0.8); // Slightly dimmed
        borderColor = kMutedTextColor.withOpacity(0.2);
        textColor = kMutedTextColor;
      }
    } else if (isSelected) {
      buttonBgColor = kAccentColor.withOpacity(0.15); // More vibrant selection
      borderColor = kAccentColor;
      textColor = kAccentColor;
    } else {
      buttonBgColor = kPrimaryColor;
      borderColor = kMutedTextColor.withOpacity(0.3);
      textColor = kTextColor;
    }

    return GestureDetector(
      onTap: _evaluated ? null : () => _handleOptionTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: buttonBgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: borderColor,
            width:
                isSelected || (isEvaluated && isCorrect)
                    ? 2.5
                    : 1.5, // Thicker border for selection/correct
          ),
          boxShadow:
              isSelected && !isEvaluated
                  ? [
                    BoxShadow(
                      // Glow effect for selected option
                      color: kAccentColor.withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                  : [],
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                q.options[index],
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                  color: textColor,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (icon != null)
              icon.animate().scale(duration: 200.ms, curve: Curves.elasticOut),
          ],
        ),
      ),
    );
  }
}
