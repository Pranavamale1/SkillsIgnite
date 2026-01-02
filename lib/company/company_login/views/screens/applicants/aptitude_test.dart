// aptitude_test.dart

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'dart:async'; // Required for Timer

// FIX: Define the required constant so the file is self-sufficient
const String _currentStudentId = "current_student_uid_12345"; 


// Helper function assumed to be defined in your main file, duplicated here for screen integrity
String toTitleCase(String text) {
  if (text.isEmpty) return text;
  return text
      .split('_')
      .map((word) => word.isEmpty
          ? ''
          : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}')
      .join(' ');
}

// ====================================================================
// APTITUDE TEST DATA (15 Questions)
// ====================================================================
const List<Map<String, dynamic>> aptitudeTestQuestions = [
  // --- Quantitative Aptitude (5 Questions) ---
  {
    'question': 'If 6 men can complete a work in 10 days, how many days will 15 men take to complete the same work?',
    'options': ['4 days', '5 days', '3 days', '6 days'],
    'correct_index': 0, 
  },
  {
    'question': 'What is the sum of the first 20 odd natural numbers?',
    'options': ['400', '210', '420', '390'],
    'correct_index': 0, 
  },
  {
    'question': 'A train 150m long is running at a speed of 60 km/hr. How long does it take to pass a pole?',
    'options': ['8 seconds', '9 seconds', '10 seconds', '12 seconds'],
    'correct_index': 1, 
  },
  {
    'question': 'Find the odd one out: 3, 5, 7, 9, 11, 13.',
    'options': ['5', '7', '9', '13'],
    'correct_index': 2, 
  },
  {
    'question': 'A product is sold for ₹1200 at a profit of 20%. What was the cost price?',
    'options': ['₹1000', '₹960', '₹1100', '₹1080'],
    'correct_index': 0, 
  },

  // --- Logical Reasoning (5 Questions) ---
  {
    'question': 'Which word does NOT belong with the others: Index, Glossary, Chapter, Book',
    'options': ['Index', 'Glossary', 'Chapter', 'Book'],
    'correct_index': 3, 
  },
  {
    'question': 'Look at this series: 2, 6, 18, 54, ... What number should come next?',
    'options': ['108', '162', '175', '216'],
    'correct_index': 1, 
  },
  {
    'question': 'If "APPLE" is coded as 255125 (A=1, B=2...), what is the code for "GRAPE"?',
    'options': ['718165', '718165', '7181165', '718165'],
    'correct_index': 0, 
  },
  {
    'question': 'SCD, TEF, UGH, ___, WKL. What comes next?',
    'options': ['CMN', 'VIJ', 'IJT', 'XYZ'],
    'correct_index': 1, 
  },
  {
    'question': 'Pointing to a woman, a man said, "She is the only daughter of the mother of my mother." Who is the woman to the man?',
    'options': ['Sister', 'Mother', 'Aunt', 'Cousin'],
    'correct_index': 2, 
  },
  
  // --- Verbal Ability (5 Questions) ---
  {
    'question': 'Choose the word most nearly **opposite** in meaning to **PERILOUS**.',
    'options': ['Hazardous', 'Safe', 'Risky', 'Difficult'],
    'correct_index': 1, 
  },
  {
    'question': 'Select the pair that expresses a similar relationship: **PETAL : FLOWER**',
    'options': ['Salt : Pepper', 'Engine : Car', 'Tire : Bicycle', 'Base : Ball'],
    'correct_index': 1, 
  },
  {
    'question': 'Fill in the blank: The committee’s decision was _______ by the board.',
    'options': ['ratified', 'denied', 'delayed', 'intervened'],
    'correct_index': 0, 
  },
  {
    'question': 'Identify the correctly spelled word.',
    'options': ['Maintanence', 'Maintinance', 'Maintenance', 'Maintenence'],
    'correct_index': 2, 
  },
  {
    'question': 'Choose the part of the sentence that has an error: Despite of (A) / working hard (B) / he failed (C) / in the exam (D).',
    'options': ['(A)', '(B)', '(C)', '(D)'],
    'correct_index': 0, 
  },
];
// ====================================================================

class AptitudeTestScreen extends StatefulWidget {
  final String applicantName;
  final String docId;
  
  const AptitudeTestScreen({
    super.key, 
    required this.applicantName, 
    required this.docId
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
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(isTimeUp ? "Time expired. Submitting test..." : "Submitting test..."),
        duration: const Duration(seconds: 5),
        backgroundColor: Colors.blueGrey,
        behavior: SnackBarBehavior.floating,
      ));

    final score = _calculateScore();
    final totalQuestions = aptitudeTestQuestions.length;
    final passThreshold = totalQuestions * 0.7; // Example: 70% required
    final passed = score >= passThreshold;
    
    // Determine the next status based on results
    final newStatus = passed ? 'interview' : 'rejected'; 

    try {
      // 1. Find the specific application document using the Job ID and Student ID
      // This is crucial to avoid creating a new document.
      await FirebaseFirestore.instance
          .collection('job_applications')
          .where('jobId', isEqualTo: widget.docId)
          .where('studentId', isEqualTo: _currentStudentId) 
          .limit(1)
          .get()
          .then((snapshot) async {
            if (snapshot.docs.isNotEmpty) {
               await snapshot.docs.first.reference.update({
                  'status': newStatus, 
                  'aptitudeTestScore': score,
                  'aptitudeTestTotal': totalQuestions,
                  'aptitudeTestPassed': passed,
                  'testSubmittedAt': FieldValue.serverTimestamp(),
                  'submissionType': isTimeUp ? 'time_up' : 'manual', 
                });
            } else {
                 // Log if application document wasn't found
                 debugPrint('ERROR: Application document not found for job ID ${widget.docId}');
            }
          });
          
      if (!mounted) return;

      setState(() {
        _testCompleted = true;
      });

    } catch (e) {
      debugPrint('Error submitting test results: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Failed to record test results.'),
        backgroundColor: Colors.red,
      ));
      setState(() {
        _isSubmitting = false; 
      });
    }
  }


  @override
  Widget build(BuildContext context) {
    final bool isLastMinute = _secondsRemaining <= 60;
    // Timer display color scheme
    final Color timerBgColor = isLastMinute ? Colors.red.shade900 : Theme.of(context).primaryColor;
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
                Icon(passed ? Icons.check_circle_outline : Icons.cancel_outlined, 
                     size: 100, color: passed ? Colors.green : Colors.red),
                const SizedBox(height: 20),
                Text(
                  passed ? 'Test Passed Successfully!' : 'Test Failed - Below Threshold',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: passed ? Colors.green.shade800 : Colors.red.shade800),
                ),
                const SizedBox(height: 10),
                Text('Your Score: $score / $total', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 5),
                Text('Next Status: ${toTitleCase(passed ? 'interview' : 'rejected')}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.list),
                  label: const Text('Return to Applicant List'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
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
      onWillPop: () async => false, // Prevent physical back button use during test
      child: Scaffold(
        appBar: AppBar(
          title: Text('${widget.applicantName} Aptitude Test'),
          automaticallyImplyLeading: false, // Prevent navigation away
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                value: (_currentQuestionIndex + 1) / aptitudeTestQuestions.length,
                backgroundColor: Colors.grey[300],
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Question ${_currentQuestionIndex + 1} of ${aptitudeTestQuestions.length}',
                    style: TextStyle(fontSize: 16, color: Colors.grey[700], fontWeight: FontWeight.w600),
                  ),
                  // REMOVED: Score display during test
                  /* Text(
                    'Score: ${_calculateScore()}',
                    style: TextStyle(fontSize: 16, color: Colors.green.shade700, fontWeight: FontWeight.w600),
                  ),
                  */
                ],
              ),
              const Divider(height: 20),
    
              // Question Text
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    currentQuestion['question'],
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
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
                        tileColor: isSelected ? Theme.of(context).primaryColor.withOpacity(0.1) : Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(
                            color: isSelected ? Theme.of(context).primaryColor : Colors.grey.shade300,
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
                      onPressed: _currentQuestionIndex > 0 && !_isSubmitting ? _previousQuestion : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    ),
                    
                    if (_currentQuestionIndex < aptitudeTestQuestions.length - 1)
                      // Next button logic
                      ElevatedButton.icon(
                        onPressed: selectedOption != -1 && !_isSubmitting ? _nextQuestion : null,
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text('Next'),
                      )
                    else
                      // Submit button logic (Visible only on the last question)
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        ),
                        // Submit logic runs only if an option is selected and not already submitting
                        onPressed: selectedOption != -1 && !_isSubmitting ? _submitTest : null,
                        icon: _isSubmitting ? 
                              const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)) 
                              : const Icon(Icons.done_all),
                        label: Text(_isSubmitting ? 'Submitting...' : 'Submit Test'),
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