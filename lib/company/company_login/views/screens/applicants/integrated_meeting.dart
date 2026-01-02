import 'package:flutter/material.dart';
import 'dart:core'; // Required for basic types like String, int, and DateTime

void main() {
  // Since this is a single file for the user to view/copy, we include the necessary setup.
  runApp(const InterviewApp());
}

// --- Data Models ---

// Enum to define the different types of questions
enum QuestionType { mcq, code, text }
// Enum to define the different steps in the interview flow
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

// --- Global State / Questions Data ---

final List<Question> interviewQuestions = [
  Question(
    id: 'q1',
    type: QuestionType.mcq,
    text: 'Which of the following is NOT a fundamental principle of object-oriented programming (OOP)?',
    options: [
      Option(label: 'A. Encapsulation', value: 'encapsulation'),
      Option(label: 'B. Inheritance', value: 'inheritance'),
      Option(label: 'C. Polymorphism', value: 'polymorphism'),
      Option(label: 'D. Recursion', value: 'recursion'), // Correct for the question
    ],
    required: true,
  ),
  Question(
    id: 'q2',
    type: QuestionType.code,
    text: 'Write a Dart function called `reverseString` that takes a string as input and returns the string reversed. Write your complete, commented code below.',
    required: true,
  ),
  Question(
    id: 'q3',
    type: QuestionType.text,
    text: 'Describe a complex technical challenge you faced and how you successfully resolved it. (Max 500 characters)',
    maxlength: 500,
    required: true,
  ),
  Question(
    id: 'q4',
    type: QuestionType.mcq,
    text: 'In web development, what does the acronym "CORS" stand for?',
    options: [
      Option(label: 'A. Client-Origin Resource Sharing', value: 'client_origin'),
      Option(label: 'B. Cross-Origin Request Scripting', value: 'request_scripting'),
      Option(label: 'C. Cross-Origin Resource Sharing', value: 'resource_sharing'), // Correct
      Option(label: 'D. Content-Ordering Response System', value: 'content_ordering'),
    ],
    required: true,
  )
];


// --- Main Application Widget ---

class InterviewApp extends StatelessWidget {
  const InterviewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'In-App Interview',
      // Using a clean, professional theme
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        fontFamily: 'Inter',
        useMaterial3: true,
        // Customize text theme for better readability
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black54),
        ),
      ),
      home: const InterviewScreen(),
    );
  }
}

// --- Interview Screen (Stateful Widget) ---

class InterviewScreen extends StatefulWidget {
  const InterviewScreen({super.key});

  @override
  State<InterviewScreen> createState() => _InterviewScreenState();
}

class _InterviewScreenState extends State<InterviewScreen> {
  InterviewStep currentStep = InterviewStep.welcome;
  int currentQuestionIndex = 0;
  Map<String, String> answers = {};
  DateTime? startTime;
  DateTime? endTime;
  
  // Note: An actual timer (`dart:async` Timer) should be used here to update the UI
  // every second, but for a simple static example, we rely on the difference between
  // start and end times upon state changes.

  void startInterview() {
    setState(() {
      startTime = DateTime.now();
      currentStep = InterviewStep.interview;
      currentQuestionIndex = 0;
      // You would typically start a Timer here for real-time elapsed time display.
    });
  }

  void handleAnswerChange(String questionId, String value) {
    // Ensures the UI is updated immediately when the input changes
    setState(() {
      answers[questionId] = value;
    });
  }

  void nextQuestion() {
    // Basic validation
    final currentQ = interviewQuestions[currentQuestionIndex];
    if (currentQ.required && (answers[currentQ.id] ?? '').trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please provide an answer before proceeding.'), backgroundColor: Colors.red),
      );
      return;
    }

    if (currentQuestionIndex < interviewQuestions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      // Last question reached, move to review
      setState(() {
        endTime = DateTime.now();
        currentStep = InterviewStep.review;
      });
    }
  }

  void submitInterview() {
    // In a production app, this is where data would be serialized and sent to a backend.
    setState(() {
      currentStep = InterviewStep.completed;
    });
  }

  // Utility to format Duration into HH:MM:SS
  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    String twoDigitHours = twoDigits(duration.inHours);
    return "${twoDigitHours}h ${twoDigitMinutes}m ${twoDigitSeconds}s";
  }

  // --- Screen Builders ---

  Widget _buildWelcomeScreen() {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome to Your Technical Screen',
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.indigo),
            ),
            const SizedBox(height: 16),
            const Text(
              'Thank you for taking the time to complete this in-app interview. This assessment is designed to quickly evaluate your foundational knowledge and problem-solving skills.',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 24),
            Card(
              elevation: 0,
              color: Colors.indigo.shade50,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  side: BorderSide(color: Colors.indigo.shade200)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Instructions:',
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.indigo),
                    ),
                    const SizedBox(height: 12),
                    ...[
                      'There are ${interviewQuestions.length} questions in total.',
                      'The estimated time to complete the assessment is 25 minutes.',
                      'Your time starts the moment you click "Start Interview".',
                      'You cannot go back to previous questions once submitted.',
                      'Please ensure you have a stable internet connection.',
                    ].map((text) => Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 4.0),
                            child: Icon(Icons.circle, size: 8, color: Colors.indigo),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
                        ],
                      ),
                    )).toList(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Center(
              child: ElevatedButton(
                onPressed: startInterview,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  elevation: 5,
                ),
                child: const Text('Start Interview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInterviewScreen() {
    final currentQ = interviewQuestions[currentQuestionIndex];
    final progress = (currentQuestionIndex + 1) / interviewQuestions.length;

    return Column(
      children: [
        // Progress Bar
        LinearProgressIndicator(
          value: progress,
          backgroundColor: Colors.indigo.shade100,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.indigo.shade600),
          minHeight: 8,
        ),
        // Question Content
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
        // Footer Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16.0),
          child: Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: nextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(
                currentQuestionIndex == interviewQuestions.length - 1 ? 'Review & Finish' : 'Next Question',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildQuestionInput(Question q) {
    switch (q.type) {
      case QuestionType.mcq:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            ...q.options.map((option) {
              // Ensure immediate state update for selected radio button
              return Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: RadioListTile<String>(
                  title: Text(option.label, style: const TextStyle(fontSize: 16)),
                  value: option.value,
                  groupValue: answers[q.id],
                  onChanged: (value) => handleAnswerChange(q.id, value!),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  tileColor: answers[q.id] == option.value ? Colors.indigo.shade50 : Colors.grey.shade50,
                  activeColor: Colors.indigo,
                  contentPadding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
                ),
              );
            }).toList(),
          ],
        );

      case QuestionType.code:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E), // Dark background for code editor (VS Code style)
                borderRadius: BorderRadius.circular(8.0),
                border: Border.all(color: Colors.grey.shade800),
              ),
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  onChanged: (value) => handleAnswerChange(q.id, value),
                  maxLines: 10,
                  minLines: 10,
                  keyboardType: TextInputType.multiline,
                  controller: TextEditingController(text: answers[q.id]),
                  style: const TextStyle(
                      color: Color(0xFFD4D4D4), // Light text color
                      fontFamily: 'Consolas', // Monospaced font
                      fontSize: 14),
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
        final currentLength = (answers[q.id] ?? '').length;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(q.text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 16),
            TextField(
              onChanged: (value) => handleAnswerChange(q.id, value),
              maxLength: q.maxlength,
              maxLines: 5,
              minLines: 5,
              controller: TextEditingController(text: answers[q.id]),
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide(color: Colors.grey.shade300),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: const BorderSide(color: Colors.indigo, width: 2.0),
                ),
                hintText: 'Type your response here...',
                // Custom counter text to show remaining characters
                counterText: 'Characters remaining: ${q.maxlength! - currentLength}',
                counterStyle: const TextStyle(color: Colors.black54),
              ),
            ),
          ],
        );
    }
  }

  Widget _buildReviewScreen() {
    final duration = endTime != null && startTime != null
        ? _formatDuration(endTime!.difference(startTime!))
        : 'N/A';
    final answeredCount = answers.values.where((v) => v.trim().isNotEmpty).length;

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
                    color: Colors.indigo),
              ),
              const SizedBox(height: 16),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _reviewStat('Answered', '$answeredCount / ${interviewQuestions.length}', answeredCount == interviewQuestions.length ? Colors.green.shade700 : Colors.orange.shade700),
                      _reviewStat('Time Taken', duration, Colors.black87),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text('Details:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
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
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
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
                          const Text('Your Answer:', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo)),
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
                                        color: Color(0xFFD4D4D4), fontFamily: 'Consolas', fontSize: 13),
                                  ),
                                )
                              : Text(
                                  answer.isEmpty ? 'No Answer Provided' : answer,
                                  style: TextStyle(fontStyle: answer.isEmpty ? FontStyle.italic : FontStyle.normal),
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
        // Submit Button
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Center(
            child: ElevatedButton(
              onPressed: submitInterview,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 5,
              ),
              child: const Text('Confirm and Submit', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),
        ),
      ],
    );
  }

  Widget _reviewStat(String title, String value, Color color) {
    return Column(
      children: [
        Text(title, style: TextStyle(fontSize: 16, color: Colors.grey.shade700)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }

  Widget _buildCompletedScreen() {
    final duration = endTime != null && startTime != null
        ? _formatDuration(endTime!.difference(startTime!))
        : 'N/A';

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle_outline, color: Colors.green.shade600, size: 80),
            const SizedBox(height: 24),
            Text(
              'Interview Submitted Successfully!',
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.green.shade700),
            ),
            const SizedBox(height: 16),
            Text(
              'Thank you for completing the technical screen. Your responses have been recorded and will be reviewed shortly.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
            ),
            const SizedBox(height: 24),
            Text(
              'Time taken: $duration',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 40),
            TextButton(
              onPressed: () => setState(() {
                // Reset state for a new mock interview
                currentStep = InterviewStep.welcome;
                answers.clear();
                startTime = null;
                endTime = null;
              }),
              child: const Text('Start New Mock Interview', style: TextStyle(fontSize: 16)),
            )
          ],
        ),
      ),
    );
  }

  // --- Main Build Method ---

  @override
  Widget build(BuildContext context) {
    // Determine the title based on the current step
    String appBarTitle = 'Technical Interview';
    if (currentStep == InterviewStep.interview) {
      appBarTitle = 'Question ${currentQuestionIndex + 1}';
    } else if (currentStep == InterviewStep.review) {
      appBarTitle = 'Review Submission';
    } else if (currentStep == InterviewStep.completed) {
      appBarTitle = 'Submission Complete';
    }

    // Calculate elapsed time for the app bar display
    Duration? elapsedTime;
    if (startTime != null && endTime == null) {
      // Use DateTime.now() to get the most recent time difference
      elapsedTime = DateTime.now().difference(startTime!);
    }
    
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        backgroundColor: Colors.indigo.shade700,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Prevents back button on main screen
        actions: [
          if (elapsedTime != null)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Text(
                  // We only display hours and minutes/seconds
                  'Time: ${_formatDuration(elapsedTime).substring(0, 7)}', 
                  style: const TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.w500),
                ),
              ),
            ),
        ],
      ),
      body: Center(
        // Constrain the size for a desktop/web view while remaining mobile-friendly
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800, maxHeight: 900),
          child: Card(
            elevation: 10,
            margin: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: _buildStepContent(),
          ),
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
}
