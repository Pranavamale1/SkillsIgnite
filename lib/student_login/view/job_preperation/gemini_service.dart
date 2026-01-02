import 'dart:async';
import 'dart:convert';
import 'dart:math'; // Keep Random for other mock functions
import 'package:flutter/material.dart'; // Required for ChangeNotifier
import 'package:http/http.dart' as http; // For making HTTP requests

// =======================================================
// 1. DATA MODELS
// =======================================================

class AptitudeQuestion {
  final int id;
  final String q;
  final List<String> options;
  final int answerIndex;
  final String explanation;

  AptitudeQuestion({
    required this.id,
    required this.q,
    required this.options,
    required this.answerIndex,
    required this.explanation,
  });

  factory AptitudeQuestion.fromJson(Map<String, dynamic> json) {
    return AptitudeQuestion(
      id: json['id'] as int,
      q: json['q'] as String,
      options: List<String>.from(json['options'] as List),
      answerIndex: json['answerIndex'] as int,
      explanation: json['explanation'] as String,
    );
  }
}

class QuizModel {
  final String setId;
  final String topic;
  final String difficulty;
  final List<AptitudeQuestion> questions;

  QuizModel({
    required this.setId,
    required this.topic,
    required this.difficulty,
    required this.questions,
  });

  factory QuizModel.fromJson(Map<String, dynamic> json) {
    return QuizModel(
      setId: json['set_id'] as String? ?? 'N/A',
      topic: json['topic'] as String? ?? 'Mixed',
      difficulty: json['difficulty'] as String? ?? 'Medium',
      questions: List<AptitudeQuestion>.from(
        (json['questions'] as List).map((x) => AptitudeQuestion.fromJson(x as Map<String, dynamic>)),
      ),
    );
  }
}

class ResumeAnalysisResult {
  final int score;
  final String summary;
  final List<String> missingSections;
  final List<String> suggestions;

  ResumeAnalysisResult({
    required this.score,
    required this.summary,
    required this.missingSections,
    required this.suggestions,
  });

  factory ResumeAnalysisResult.fromJson(Map<String, dynamic> json) {
    return ResumeAnalysisResult(
      score: json['score'] as int,
      summary: json['summary'] as String,
      missingSections: List<String>.from(json['missing_sections'] as List),
      suggestions: List<String>.from(json['suggestions'] as List),
    );
  }
}

class ProgressTipsData {
  final int readinessPercent;
  final int aptitudeScore;
  final int interviewScore;
  final int resumeScore;
  final List<String> dynamicTips;

  ProgressTipsData({
    required this.readinessPercent,
    required this.aptitudeScore,
    required this.interviewScore,
    required this.resumeScore,
    required this.dynamicTips,
  });

  factory ProgressTipsData.fromJson(Map<String, dynamic> json) {
    return ProgressTipsData(
      readinessPercent: json['readiness_percent'] as int,
      aptitudeScore: json['aptitude_score'] as int,
      interviewScore: json['interview_score'] as int,
      resumeScore: json['resume_score'] as int,
      dynamicTips: List<String>.from(json['dynamic_tips'] as List),
    );
  }
}

class InterviewEvaluation {
  final int clarity;
  final int accuracy;
  final int confidence;
  final String feedback;
  final String? nextQuestion;

  InterviewEvaluation({
    required this.clarity,
    required this.accuracy,
    required this.confidence,
    required this.feedback,
    this.nextQuestion,
  });

  factory InterviewEvaluation.fromJson(Map<String, dynamic> json) {
    return InterviewEvaluation(
      clarity: json['clarity'] as int,
      accuracy: json['accuracy'] as int,
      confidence: json['confidence'] as int,
      feedback: json['feedback'] as String,
      nextQuestion: json['next_question'] as String?,
    );
  }
}

class QnAItem {
  final String question;
  final String suggestedAnswer;

  QnAItem({required this.question, required this.suggestedAnswer});

  factory QnAItem.fromJson(Map<String, dynamic> json) {
    return QnAItem(
      question: json['question'] as String,
      suggestedAnswer: json['suggested_answer'] as String,
    );
  }
}

// =======================================================
// 2. GEMINI SERVICE (Dynamic API Calls) - NOW A ChangeNotifier
// =======================================================

class GeminiService extends ChangeNotifier { // <--- Added ChangeNotifier
  // 🔹 ADD YOUR GEMINI API KEY HERE 🔹
  // It's recommended to store API keys securely, not directly in code for production apps.
  // For development, you can place it here.
  final String _apiKey = "GEMINI_API_KEY_REDACTED"; 

  // Using Random for other mock data generation if needed
  final Random _random = Random();

  // 🔹 Generic Gemini API Request Helper
  // This method now encapsulates the common logic for calling Gemini.
  Future<Map<String, dynamic>> _callGemini(String prompt) async {
    if (_apiKey.isEmpty || _apiKey == "YOUR_GEMINI_API_KEY_GOES_HERE") {
      throw Exception("Gemini API Key is not set. Please add your key to geminiService.dart");
    }

    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$_apiKey", // Using flash model for speed
    );

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ],
        // Optional: Add safety settings if you need to override default blocking
        "safetySettings": [
          {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_NONE"},
          {"category": "HARM_CATEGORY_HATE_SPEECH", "threshold": "BLOCK_NONE"},
          {"category": "HARM_CATEGORY_SEXUALLY_EXPLICIT", "threshold": "BLOCK_NONE"},
          {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_NONE"},
        ],
        "generationConfig": { // Ensuring JSON output
          "responseMimeType": "application/json",
        }
      }),
    );

    if (response.statusCode != 200) {
      print("Gemini API Error - Status: ${response.statusCode}, Body: ${response.body}");
      throw Exception("Gemini API Error: ${response.statusCode} - ${response.body}");
    }

    final body = jsonDecode(response.body);
    
    // The generationConfig should make this cleaner, but keep fallback
    String rawText = body["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ?? "";
    
    // Clean JSON (in case Gemini still adds markdown fences)
    final jsonStr = rawText
        .replaceAll("json", "")
        .replaceAll("", "")
        .trim();
    
    if (jsonStr.isEmpty) {
      throw Exception("Gemini returned an empty or unparseable JSON response.");
    }

    return jsonDecode(jsonStr) as Map<String, dynamic>;
  }

  // =======================================================
  // 3. Aptitude Quiz (Dynamic) - Now uses numQuestions
  // =======================================================
  Future<QuizModel> fetchAptitudeSet({
    String topic = 'Quantitative Aptitude',
    String difficulty = 'Medium',
    required int numQuestions, // <--- Correctly required
  }) async {
    final prompt = """
    You are a placement aptitude trainer. Generate exactly $numQuestions multiple-choice questions for "$topic" (difficulty: $difficulty).
    
    Each question must include:
    - id (1–$numQuestions)
    - q (question text)
    - options (array of 4 choices, ensure each option is different and plausible)
    - answerIndex (correct option index 0–3)
    - explanation (short 1-line reasoning)
    
    Ensure the questions are distinct and cover a good range within the topic.
    
    Return valid JSON only. Do not include any extra text or markdown outside the JSON block.
    The JSON should directly represent the QuizModel structure.
    
    Example Structure:
    {
      "set_id": "AP_12345",
      "topic": "$topic",
      "difficulty": "$difficulty",
      "questions": [
        {"id":1,"q":"What is 5 + 3?","options":["7","8","9","10"],"answerIndex":1,"explanation":"5 plus 3 equals 8."},
        {"id":2,"q":"What is 10 - 4?","options":["5","6","7","8"],"answerIndex":1,"explanation":"10 minus 4 equals 6."}
      ]
    }
    """;

    try {
      final data = await _callGemini(prompt);
      return QuizModel.fromJson(data);
    } catch (e) {
      print("Error in fetchAptitudeSet: $e");
      // Return a dummy quiz model on error to prevent crashing, or rethrow
      return QuizModel(
        setId: "error_${DateTime.now().millisecondsSinceEpoch}",
        topic: topic,
        difficulty: difficulty,
        questions: [], // No questions on error
      );
    }
  }

  // =======================================================
  // 4. Resume Analysis (Still uses _callGemini)
  // =======================================================
  Future<ResumeAnalysisResult> analyzeResume(
      String resumeText, String targetRole) async {
    final prompt = """
    Analyze this resume for a "$targetRole" position and return this JSON.
    Ensure 'score' is a number, 'summary' is a string, and 'missing_sections' and 'suggestions' are arrays of strings.
    
    {
      "score": number (0–100),
      "summary": "short summary paragraph",
      "missing_sections": ["...","..."],
      "suggestions": ["...","..."]
    }
    Resume:
    $resumeText
    """;
    try {
      final data = await _callGemini(prompt);
      return ResumeAnalysisResult.fromJson(data);
    } catch (e) {
      print("Error in analyzeResume: $e");
      return ResumeAnalysisResult(
        score: 0,
        summary: "Failed to analyze resume due to an error: $e",
        missingSections: ["API Error"],
        suggestions: ["Check API key and network connection."],
      );
    }
  }

  // =======================================================
  // 5. Interview Evaluation (Still uses _callGemini)
  // =======================================================
  Future<InterviewEvaluation> evaluateInterviewAnswer({
    required String userAnswer,
    required String lastQuestion,
    required String targetRole,
  }) async {
    final prompt = """
    You are a professional interviewer for a $targetRole position.
    Evaluate the candidate's answer and return this JSON.
    Ensure 'clarity', 'accuracy', 'confidence' are numbers 1-5, 'feedback' is a string, and 'next_question' is a string or null.
    
    {
      "clarity": 1–5,
      "accuracy": 1–5,
      "confidence": 1–5,
      "feedback": "1–2 lines feedback",
      "next_question": "next relevant interview question or null if interview is over"
    }
    Question: $lastQuestion
    Candidate's Answer: $userAnswer
    """;
    try {
      final data = await _callGemini(prompt);
      return InterviewEvaluation.fromJson(data);
    } catch (e) {
      print("Error in evaluateInterviewAnswer: $e");
      return InterviewEvaluation(
        clarity: 1,
        accuracy: 1,
        confidence: 1,
        feedback: "Failed to evaluate answer due to an error: $e",
        nextQuestion: "Can you rephrase your answer?",
      );
    }
  }

  // =======================================================
  // 6. Progress & Readiness Tips (Now using a mock as the primary focus is quiz)
  // =======================================================
  Future<ProgressTipsData> fetchProgressTips() async {
    // For simplicity, this remains a local mock as the primary focus was quiz generation.
    // To make this real, you would create a prompt and call _callGemini.
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    return _generateMockProgressTips();
  }

  // Mock generator for ProgressTipsData
  ProgressTipsData _generateMockProgressTips() {
    return ProgressTipsData(
      readinessPercent: 60 + _random.nextInt(30),
      aptitudeScore: 70 + _random.nextInt(25),
      interviewScore: 60 + _random.nextInt(30),
      resumeScore: 70 + _random.nextInt(20),
      dynamicTips: [
        "Review all topics under Quantitative Aptitude; focus on advanced problems like Permutations & Combinations.",
        "Practice your 'tell me about yourself' elevator pitch for exactly 60 seconds.",
        "Network with professionals in your target industry (e.g., on LinkedIn).",
        "Tailor your resume keywords to match specific job descriptions.",
        "Solve at least 5 coding problems daily on LeetCode/HackerRank.",
        "Research the company's recent projects and values before any interview."
      ],
    );
  }

  // =======================================================
  // 7. QnA Library (Now using a mock as the primary focus is quiz)
  // =======================================================
  Future<List<QnAItem>> fetchQnALibrary(String type) async {
    // For simplicity, this remains a local mock.
    await Future.delayed(const Duration(seconds: 1)); // Simulate delay
    return _generateMockQnALibrary(type);
  }

  // Mock generator for QnA Library
  List<QnAItem> _generateMockQnALibrary(String type) {
    List<QnAItem> qnaList = [];
    if (type == 'HR') {
      qnaList = [
        QnAItem(question: "Tell me about yourself.", suggestedAnswer: "Start with your name, educational background, highlight 2-3 key skills, a relevant project, and briefly mention your career goal. Keep it under 60 seconds."),
        QnAItem(question: "Why do you want to join our company?", suggestedAnswer: "Research the company's mission, recent projects, or culture. Align your personal goals with their values. Mention specific technologies or roles that excite you."),
        QnAItem(question: "Where do you see yourself in five years?", suggestedAnswer: "Express a desire for growth, increased responsibility, and continuous learning within the company. Focus on professional development in your target field."),
        QnAItem(question: "What are your greatest strengths and weaknesses?", suggestedAnswer: "Strengths should be relevant to the job. For the weakness, mention a true but minor flaw, and immediately follow with an action plan to overcome it."),
      ];
    } else if (type == 'Technical') {
      qnaList = [
        QnAItem(question: "Explain OOP concepts.", suggestedAnswer: "Describe Encapsulation, Inheritance, Polymorphism, and Abstraction with simple examples."),
        QnAItem(question: "Array vs LinkedList?", suggestedAnswer: "Arrays: fixed size, fast random access, slow insertion/deletion. LinkedLists: dynamic size, slow random access, fast insertion/deletion."),
        QnAItem(question: "Describe a common design pattern.", suggestedAnswer: "Explain Singleton, Factory, or Observer pattern and a scenario where it's used."),
      ];
    } else if (type == 'Behavioral') {
      qnaList = [
        QnAItem(question: "Describe a time you had a conflict with a teammate.", suggestedAnswer: "Use the STAR method. Focus on the resolution and the lesson learned."),
        QnAItem(question: "Tell me about a project that failed or went off track.", suggestedAnswer: "Use STAR. Discuss the corrective actions you took and the positive outcome of your intervention."),
        QnAItem(question: "How do you handle working under tight deadlines?", suggestedAnswer: "Discuss prioritization, breaking down tasks, and communicating potential delays to stakeholders early."),
      ];
    }
    return qnaList;
  }

  // =======================================================
  // 8. Improve Resume Summary (Still uses _callGemini directly)
  // =======================================================
  Future<String> improveResumeSummary(String currentSummary) async {
    final prompt = """
    You are an expert HR Resume Reviewer.
    Improve the following resume summary to make it more impactful, concise, and role-focused.
    Return only the improved summary text, without any additional dialogue or markdown.

    Summary:
    $currentSummary
    """;

    final url = Uri.parse(
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-1.5-flash:generateContent?key=$_apiKey",
    );

    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt}
              ]
            }
          ],
          "safetySettings": [
            {"category": "HARM_CATEGORY_HARASSMENT", "threshold": "BLOCK_NONE"},
            {"category": "HARM_CATEGORY_HATE_SPEECH", "threshold": "BLOCK_NONE"},
            {"category": "HARM_CATEGORY_SEXUALLY_EXPLICIT", "threshold": "BLOCK_NONE"},
            {"category": "HARM_CATEGORY_DANGEROUS_CONTENT", "threshold": "BLOCK_NONE"},
          ],
        }),
      );

      if (response.statusCode != 200) {
        print("Gemini API Error for summary improvement - Status: ${response.statusCode}, Body: ${response.body}");
        throw Exception("Gemini API Error: ${response.statusCode} - ${response.body}");
      }

      final body = jsonDecode(response.body);
      final improvedText =
          body["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ?? "";

      return improvedText.trim();
    } catch (e) {
      print("Error in improveResumeSummary: $e");
      return "Could not improve summary due to an error: $e. Original: $currentSummary";
    }
  }
}