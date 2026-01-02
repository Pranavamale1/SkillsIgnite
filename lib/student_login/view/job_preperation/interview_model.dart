// import 'dart:async';
// import 'package:educourse/student_login/view/job_preperation/constants.dart';
// import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_tts/flutter_tts.dart';
// import 'package:loading_animation_widget/loading_animation_widget.dart';
// import 'package:provider/provider.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;

// class MockInterviewModal extends StatefulWidget {
//   MockInterviewModal({super.key});

//   @override
//   State<MockInterviewModal> createState() => _MockInterviewModalState();
// }

// class _MockInterviewModalState extends State<MockInterviewModal> {
//   final FlutterTts tts = FlutterTts();
//   final stt.SpeechToText speech = stt.SpeechToText();

//   bool _isSpeaking = false;
//   bool _isListening = false;
//   String _currentSpeechText = ''; // Stores speech-to-text results
//   bool _isGeminiThinking = false;

//   String _targetRole = "";
//   TextEditingController _roleController = TextEditingController();

//   // --- State for Interviewer UI ---
//   String _currentQuestion = "Initializing Interview...";
//   String _currentFeedbackText = "";
//   bool _showFeedback = false;
//   Timer? _feedbackTimer;
//   ScrollController _scrollController = ScrollController(); // For feedback

//   @override
//   void initState() {
//     super.initState();
//     tts.setCompletionHandler(() {
//       setState(() => _isSpeaking = false); // When TTS finishes, set speaking to false
//     });
//     _initializeSpeechAndTTS();
//   }

//   Future<void> _initializeSpeechAndTTS() async {
//     await tts.setLanguage("en-US");
//     await tts.setPitch(1.0);
//     await tts.setSpeechRate(0.5);

//     bool speechInitialized = await speech.initialize(
//       onStatus: (status) {
//         if (status == 'listening') {
//           setState(() => _isListening = true);
//         } else if (status == 'done' || status == 'notListening') {
//           _stopListening(manual: false);
//         }
//       },
//       onError: (errorNotification) {
//         print("Speech recognition error: ${errorNotification.errorMsg}");
//         _showTemporaryFeedback("Speech error: ${errorNotification.errorMsg}", isError: true);
//         _stopListening(manual: false);
//       },
//     );

//     if (!speechInitialized) {
//       _showTemporaryFeedback("Speech recognition not available. Please check permissions.", isError: true);
//     }
//   }

//   @override
//   void dispose() {
//     tts.stop();
//     speech.stop();
//     _roleController.dispose();
//     _feedbackTimer?.cancel();
//     _scrollController.dispose();
//     super.dispose();
//   }

//   // --- UI Helpers ---

//   void _showTemporaryFeedback(String message, {bool isError = false}) {
//     _feedbackTimer?.cancel();
//     setState(() {
//       _currentFeedbackText = message;
//       _showFeedback = true;
//     });

//     _feedbackTimer = Timer(const Duration(seconds: 7), () {
//       setState(() {
//         _showFeedback = false;
//       });
//     });

//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }

//   // --- Core Logic ---

//   Future<void> _speak(String text) async {
//     if (text.isEmpty) return;
//     setState(() {
//       _isSpeaking = true; // This will trigger UI animations
//       _currentQuestion = text;
//     });
//     await tts.speak(text);
//   }

//   void _processInitialRole(String roleInput) async {
//     if (roleInput.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter a role to begin.")));
//       return;
//     }

//     setState(() {
//       _targetRole = roleInput;
//       _isGeminiThinking = true;
//     });

//     await Future.delayed(const Duration(seconds: 1));
//     setState(() {
//       _isGeminiThinking = false;
//     });
//     await _speak("Alright! Let's begin the mock interview for a $_targetRole role. To start, tell me a little bit about yourself.");
//   }

//   void _startListening() async {
//     if (_isSpeaking || _isGeminiThinking || _targetRole.isEmpty || _isListening) return;

//     if (!speech.isAvailable) {
//       _showTemporaryFeedback("Speech recognition not initialized. Check permissions.", isError: true);
//       return;
//     }

//     setState(() {
//       _currentSpeechText = '';
//     });

//     speech.listen(
//       onResult: (result) {
//         setState(() {
//           _currentSpeechText = result.recognizedWords;
//         });
//       },
//       listenFor: const Duration(seconds: 20),
//       pauseFor: const Duration(seconds: 3),
//       partialResults: true,
//       onDevice: true,
//     );
//   }

//   void _stopListening({bool manual = true}) async {
//     if (manual && speech.isListening) {
//       await speech.stop();
//     }
//     setState(() => _isListening = false);

//     if (_currentSpeechText.isNotEmpty) {
//       _processUserResponse(_currentSpeechText);
//     }
//   }

//   Future<void> _processUserResponse(String text) async {
//     final service = Provider.of<GeminiService>(context, listen: false);

//     setState(() {
//       _isGeminiThinking = true;
//       _showFeedback = false; // Hide old feedback
//       _currentSpeechText = ''; // Clear transcription
//     });

//     try {
//       final evaluation = await service.evaluateInterviewAnswer(
//         userAnswer: text,
//         lastQuestion: _currentQuestion,
//         targetRole: _targetRole,
//       );

//       _showTemporaryFeedback(_buildFeedbackSummary(evaluation));

//       String nextQ = evaluation.nextQuestion ?? "Thank you for your responses. This concludes our mock interview. I wish you the best of luck!";

//       await Future.delayed(const Duration(seconds: 2));
//       setState(() => _isGeminiThinking = false);

//       await _speak(nextQ);

//     } catch (e) {
//       setState(() => _isGeminiThinking = false);
//       _showTemporaryFeedback("Interview evaluation failed: $e. Please check your network connection and API key.", isError: true);
//       await _speak("I'm sorry, I couldn't process that. Could you please repeat your answer?");
//     }
//   }

//   String _buildFeedbackSummary(InterviewEvaluation eval) {
//     return "Feedback: ${eval.feedback}\n\nClarity: ${eval.clarity}/5 | Accuracy: ${eval.accuracy}/5 | Confidence: ${eval.confidence}/5";
//   }

//   // --- Main Build Method ---
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: MediaQuery.of(context).size.height * 0.9,
//       child: ClipRRect(
//         borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//         child: Scaffold(
//           backgroundColor: kCardBackground, // Light gray background
//           body: _targetRole.isEmpty
//               ? _buildRoleInput(context) // Show role input first
//               : _buildInterviewerScreen(), // Then show the main interviewer UI
//         ),
//       ),
//     );
//   }

//   // --- UI WIDGETS ---

//   // 1. ROLE INPUT SCREEN
//   Widget _buildRoleInput(BuildContext context) {
//     return Container(
//       color: kPrimaryColor, // White background for the input
//       padding: kContentPadding.copyWith(top: 30),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text("Mock Interview Session", style: Theme.of(context).textTheme.titleLarge),
//               IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
//             ],
//           ),
//           const Divider(height: 20),
//           Text("Welcome! Which role are you preparing for?", style: Theme.of(context).textTheme.headlineSmall),
//           const SizedBox(height: 10),
//           Text(
//             "Please enter your target role (e.g., 'Flutter Developer', 'Data Analyst') so the AI can tailor the questions.",
//              style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: kMutedTextColor),
//           ),
//           const SizedBox(height: 30),
//           TextField(
//             controller: _roleController,
//             decoration: InputDecoration(
//               hintText: "e.g., Software Engineer",
//               prefixIcon: Icon(Icons.work_outline_rounded, color: kAccentColor),
//             ),
//             onSubmitted: _processInitialRole,
//           ),
//           const SizedBox(height: 20),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               icon: Icon(Icons.mic_external_on_rounded), // More interview-like icon
//               style: ElevatedButton.styleFrom(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//               ),
//               onPressed: () => _processInitialRole(_roleController.text),
//               label: const Text("Start Interview"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // 2. MAIN INTERVIEWER SCREEN (NO IMAGES)
//   Widget _buildInterviewerScreen() {
//     return Stack(
//       children: [
//         // Layer 1: Animated Background for Interviewer Presence
//         _buildInterviewerPresenceBackground(),

//         // Layer 2: Interviewer's Question Bubble
//         _buildQuestionBubble(),

//         // Layer 3: User's transcribed speech
//         _buildUserSpeechDisplay(),

//         // Layer 4: AI Feedback Overlay (Animated)
//         _buildFeedbackOverlay(),

//         // Layer 5: Microphone Input & End Button
//         _buildInputControls(),

//         // Layer 6: Loading Spinner
//         if (_isGeminiThinking)
//           Container(
//             color: kCardBackground.withOpacity(0.8),
//             child: Center(
//               child: LoadingAnimationWidget.staggeredDotsWave(color: kAccentColor, size: 50),
//             ),
//           ),
//       ],
//     );
//   }

//   // --- INTERVIEWER SCREEN COMPONENTS (NO IMAGES) ---

//   Widget _buildInterviewerPresenceBackground() {
//     return Center(
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 500),
//         curve: Curves.easeInOut,
//         width: _isSpeaking || _isGeminiThinking ? 300 : 250,
//         height: _isSpeaking || _isGeminiThinking ? 300 : 250,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           gradient: LinearGradient(
//             colors: _isSpeaking || _isGeminiThinking
//                 ? [kAccentColor.withOpacity(0.8), kAccentColor.withOpacity(0.3)]
//                 : [kMutedTextColor.withOpacity(0.5), kMutedTextColor.withOpacity(0.2)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: (_isSpeaking || _isGeminiThinking) ? kAccentColor.withOpacity(0.4) : Colors.black.withOpacity(0.1),
//               blurRadius: (_isSpeaking || _isGeminiThinking) ? 30 : 10,
//               spreadRadius: (_isSpeaking || _isGeminiThinking) ? 10 : 0,
//             )
//           ]
//         ),
//         child: Center(
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Icon(
//                 Icons.psychology_alt_rounded, // Generic AI icon
//                 size: 80,
//                 color: kPrimaryColor,
//               ).animate(target: _isSpeaking ? 1 : 0, onPlay: (controller) => controller.repeat(reverse: true))
//                .scale(duration: 800.ms, begin: const Offset(1.0, 1.0), end: const Offset(1.1, 1.1))
//                .fade(duration: 800.ms, begin: 1.0, end: 0.7),
//               const SizedBox(height: 10),
//               Text(
//                 "AI Interviewer",
//                 style: Theme.of(context).textTheme.titleLarge!.copyWith(color: kPrimaryColor),
//               ),
//               if (_isSpeaking)
//                 Text(
//                   "Speaking...",
//                   style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: kPrimaryColor),
//                 ).animate(onPlay: (controller) => controller.repeat(reverse: true)).fadeOut(duration: 800.ms),
//             ],
//           ),
//         ),
//       ),
//     ).animate().fadeIn(duration: 300.ms);
//   }

//   Widget _buildQuestionBubble() {
//     return Positioned(
//       top: 50,
//       left: 20,
//       right: 20,
//       child: AnimatedOpacity(
//         opacity: _isSpeaking || _isGeminiThinking || _currentQuestion.isNotEmpty ? 1.0 : 0.0,
//         duration: const Duration(milliseconds: 300),
//         child: Container(
//           padding: const EdgeInsets.all(20),
//           decoration: BoxDecoration(
//             color: kPrimaryColor, // White bubble
//             borderRadius: BorderRadius.circular(20),
//             boxShadow: [
//               BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))
//             ],
//           ),
//           child: Text(
//             _currentQuestion,
//             textAlign: TextAlign.center,
//             style: Theme.of(context).textTheme.titleMedium!.copyWith(color: kTextColor),
//           ),
//         ),
//       ),
//     ).animate().slideY(begin: 0.2, duration: 300.ms);
//   }

//   Widget _buildUserSpeechDisplay() {
//     return Positioned(
//       bottom: 120, // Above the input controls
//       left: 20,
//       right: 20,
//       child: AnimatedOpacity(
//         opacity: _isListening && _currentSpeechText.isNotEmpty ? 1.0 : 0.0,
//         duration: const Duration(milliseconds: 200),
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
//           decoration: BoxDecoration(
//             color: kAccentColor.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(15),
//             border: Border.all(color: kAccentColor.withOpacity(0.3)),
//           ),
//           child: Text(
//             _currentSpeechText.isEmpty ? "Listening..." : _currentSpeechText,
//             style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: kAccentColor),
//             textAlign: TextAlign.center,
//             maxLines: 3,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildFeedbackOverlay() {
//     return AnimatedPositioned(
//       duration: const Duration(milliseconds: 400),
//       curve: Curves.easeInOutQuad,
//       bottom: _showFeedback ? 200 : -200, // Slides up from bottom
//       left: 20,
//       right: 20,
//       child: Container(
//         height: 150, // Give it a max height
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: kTextColor, // Dark feedback card
//           borderRadius: BorderRadius.circular(15),
//           border: Border.all(color: kWarningColor.withOpacity(0.5)),
//           boxShadow: [
//             BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15)
//           ],
//         ),
//         child: SingleChildScrollView(
//           controller: _scrollController,
//           child: Text(
//             _currentFeedbackText,
//             style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: kPrimaryColor, fontWeight: FontWeight.w500),
//             textAlign: TextAlign.center,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildInputControls() {
//     return Positioned(
//       bottom: 0,
//       left: 0,
//       right: 0,
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20).copyWith(bottom: 30),
//         decoration: BoxDecoration(
//           color: kPrimaryColor, // White bottom bar
//           border: Border(top: BorderSide(color: kMutedTextColor.withOpacity(0.1))),
//           boxShadow: [
//             BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 10, offset: Offset(0, -5))
//           ],
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             // End Call Button
//             FloatingActionButton(
//               onPressed: () => Navigator.pop(context),
//               backgroundColor: kErrorColor,
//               elevation: 2,
//               heroTag: "endCallBtn",
//               child: const Icon(Icons.call_end, color: kPrimaryColor),
//             ),

//             // Microphone Button
//             GestureDetector(
//               onTap: _isListening ? _stopListening : _startListening,
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 300),
//                 width: _isListening ? 80 : 70,
//                 height: _isListening ? 80 : 70,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   color: _isListening ? kSuccessColor : kAccentColor,
//                   boxShadow: [
//                     if (_isListening)
//                       BoxShadow(
//                         color: kSuccessColor.withOpacity(0.5),
//                         blurRadius: 15,
//                         spreadRadius: 5,
//                       )
//                     else
//                       BoxShadow(
//                         color: kAccentColor.withOpacity(0.3),
//                         blurRadius: 10,
//                         offset: Offset(0, 4),
//                       )
//                   ]
//                 ),
//                 child: Center(
//                   child: _isListening
//                       ? LoadingAnimationWidget.waveDots(color: kPrimaryColor, size: 40)
//                       : Icon(Icons.mic_rounded, color: kPrimaryColor, size: 40),
//                 ),
//               ),
//             ).animate().scale(delay: 300.ms, duration: 400.ms, curve: Curves.elasticOut),

//             // Placeholder for equal spacing
//             SizedBox(width: 56), // Same width as a FAB
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart'; // For runtime permission

class MockInterviewModal extends StatefulWidget {
  MockInterviewModal({super.key});

  @override
  State<MockInterviewModal> createState() => _MockInterviewModalState();
}

class _MockInterviewModalState extends State<MockInterviewModal> {
  final FlutterTts tts = FlutterTts();
  final stt.SpeechToText speech = stt.SpeechToText();

  bool _isSpeaking = false;
  bool _isListening = false;
  String _currentSpeechText = ''; // Stores speech-to-text results
  bool _isGeminiThinking = false;

  String _targetRole = "";
  TextEditingController _roleController = TextEditingController();

  // --- State for Interviewer UI ---
  String _currentQuestion = "Initializing Interview...";
  String _currentFeedbackText = "";
  bool _showFeedback = false;
  Timer? _feedbackTimer;
  ScrollController _scrollController = ScrollController(); // For feedback

  @override
  void initState() {
    super.initState();
    tts.setCompletionHandler(() {
      setState(
        () => _isSpeaking = false,
      ); // When TTS finishes, set speaking to false
    });
    _initializeSpeechAndTTS();
  }

  Future<void> _initializeSpeechAndTTS() async {
    await tts.setLanguage("en-US");
    await tts.setPitch(1.0);
    await tts.setSpeechRate(0.5);

    bool speechInitialized = await speech.initialize(
      onStatus: (status) {
        if (status == 'listening') {
          setState(() => _isListening = true);
        } else if (status == 'done' || status == 'notListening') {
          _stopListening(manual: false);
        }
      },
      onError: (errorNotification) {
        print("Speech recognition error: ${errorNotification.errorMsg}");
        _showTemporaryFeedback(
          "Speech error: ${errorNotification.errorMsg}",
          isError: true,
        );
        _stopListening(manual: false);
      },
    );

    if (!speechInitialized) {
      _showTemporaryFeedback(
        "Speech recognition not available. Please check permissions.",
        isError: true,
      );
    }
  }

  @override
  void dispose() {
    tts.stop();
    speech.stop();
    _roleController.dispose();
    _feedbackTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  // --- UI Helpers ---
  void _showTemporaryFeedback(String message, {bool isError = false}) {
    _feedbackTimer?.cancel();
    setState(() {
      _currentFeedbackText = message;
      _showFeedback = true;
    });

    _feedbackTimer = Timer(const Duration(seconds: 7), () {
      setState(() {
        _showFeedback = false;
      });
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // --- Core Logic ---
  Future<void> _speak(String text) async {
    if (text.isEmpty) return;
    setState(() {
      _isSpeaking = true; // This will trigger UI animations
      _currentQuestion = text;
    });
    await tts.speak(text);
  }

  void _processInitialRole(String roleInput) async {
    if (roleInput.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a role to begin.")),
      );
      return;
    }

    setState(() {
      _targetRole = roleInput;
      _isGeminiThinking = true;
    });

    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _isGeminiThinking = false;
    });
    await _speak(
      "Alright! Let's begin the mock interview for a $_targetRole role. To start, tell me a little bit about yourself.",
    );
  }

  Future<bool> requestMicrophonePermission() async {
    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }
    return status.isGranted;
  }

  void _startListening() async {
    if (_isSpeaking || _isGeminiThinking || _targetRole.isEmpty || _isListening)
      return;

    bool hasPermission = await requestMicrophonePermission();
    if (!hasPermission) {
      _showTemporaryFeedback(
        "Microphone permission is required to start listening.",
        isError: true,
      );
      return;
    }

    if (!speech.isAvailable) {
      _showTemporaryFeedback(
        "Speech recognition not initialized. Check permissions.",
        isError: true,
      );
      return;
    }

    setState(() {
      _currentSpeechText = '';
    });

    speech.listen(
      onResult: (result) {
        setState(() {
          _currentSpeechText = result.recognizedWords;
        });
      },
      listenFor: const Duration(seconds: 20),
      pauseFor: const Duration(seconds: 3),
      partialResults: true,
      onDevice: true,
    );
  }

  void _stopListening({bool manual = true}) async {
    if (manual && speech.isListening) {
      await speech.stop();
    }
    setState(() => _isListening = false);

    if (_currentSpeechText.isNotEmpty) {
      _processUserResponse(_currentSpeechText);
    }
  }

  Future<void> _processUserResponse(String text) async {
    final service = Provider.of<GeminiService>(context, listen: false);

    setState(() {
      _isGeminiThinking = true;
      _showFeedback = false; // Hide old feedback
      _currentSpeechText = ''; // Clear transcription
    });

    try {
      final evaluation = await service.evaluateInterviewAnswer(
        userAnswer: text,
        lastQuestion: _currentQuestion,
        targetRole: _targetRole,
      );

      _showTemporaryFeedback(_buildFeedbackSummary(evaluation));

      String nextQ =
          evaluation.nextQuestion ??
          "Thank you for your responses. This concludes our mock interview. I wish you the best of luck!";

      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isGeminiThinking = false);

      await _speak(nextQ);
    } catch (e) {
      setState(() => _isGeminiThinking = false);
      _showTemporaryFeedback(
        "Interview evaluation failed: $e. Please check your network connection and API key.",
        isError: true,
      );
      await _speak(
        "I'm sorry, I couldn't process that. Could you please repeat your answer?",
      );
    }
  }

  String _buildFeedbackSummary(InterviewEvaluation eval) {
    return "Feedback: ${eval.feedback}\n\nClarity: ${eval.clarity}/5 | Accuracy: ${eval.accuracy}/5 | Confidence: ${eval.confidence}/5";
  }

  // --- Main Build Method ---
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        child: Scaffold(
          backgroundColor: kCardBackground, // Light gray background
          body:
              _targetRole.isEmpty
                  ? _buildRoleInput(context) // Show role input first
                  : _buildInterviewerScreen(), // Then show the main interviewer UI
        ),
      ),
    );
  }

  // --- UI WIDGETS ---

  // 1. ROLE INPUT SCREEN
  Widget _buildRoleInput(BuildContext context) {
    return Container(
      color: kPrimaryColor, // White background for the input
      padding: kContentPadding.copyWith(top: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Mock Interview Session",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const Divider(height: 20),
          Text(
            "Welcome! Which role are you preparing for?",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          Text(
            "Please enter your target role (e.g., 'Flutter Developer', 'Data Analyst') so the AI can tailor the questions.",
            style: Theme.of(
              context,
            ).textTheme.bodyMedium!.copyWith(color: kMutedTextColor),
          ),
          const SizedBox(height: 30),
          TextField(
            controller: _roleController,
            decoration: InputDecoration(
              hintText: "e.g., Software Engineer",
              prefixIcon: Icon(Icons.work_outline_rounded, color: kAccentColor),
            ),
            onSubmitted: _processInitialRole,
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: Icon(
                Icons.mic_external_on_rounded,
              ), // More interview-like icon
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              onPressed: () => _processInitialRole(_roleController.text),
              label: const Text("Start Interview"),
            ),
          ),
        ],
      ),
    );
  }

  // 2. MAIN INTERVIEWER SCREEN (NO IMAGES)
  Widget _buildInterviewerScreen() {
    return Stack(
      children: [
        // Layer 1: Animated Background for Interviewer Presence
        _buildInterviewerPresenceBackground(),

        // Layer 2: Interviewer's Question Bubble
        _buildQuestionBubble(),

        // Layer 3: User's transcribed speech
        _buildUserSpeechDisplay(),

        // Layer 4: AI Feedback Overlay (Animated)
        _buildFeedbackOverlay(),

        // Layer 5: Microphone Input & End Button
        _buildInputControls(),

        // Layer 6: Loading Spinner
        if (_isGeminiThinking)
          Container(
            color: kCardBackground.withOpacity(0.8),
            child: Center(
              child: LoadingAnimationWidget.staggeredDotsWave(
                color: kAccentColor,
                size: 50,
              ),
            ),
          ),
      ],
    );
  }

  // --- INTERVIEWER SCREEN COMPONENTS (NO IMAGES) ---

  Widget _buildInterviewerPresenceBackground() {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
        width: _isSpeaking || _isGeminiThinking ? 300 : 250,
        height: _isSpeaking || _isGeminiThinking ? 300 : 250,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors:
                _isSpeaking || _isGeminiThinking
                    ? [
                      kAccentColor.withOpacity(0.8),
                      kAccentColor.withOpacity(0.3),
                    ]
                    : [
                      kMutedTextColor.withOpacity(0.5),
                      kMutedTextColor.withOpacity(0.2),
                    ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color:
                  (_isSpeaking || _isGeminiThinking)
                      ? kAccentColor.withOpacity(0.4)
                      : Colors.black.withOpacity(0.1),
              blurRadius: (_isSpeaking || _isGeminiThinking) ? 30 : 10,
              spreadRadius: (_isSpeaking || _isGeminiThinking) ? 10 : 0,
            ),
          ],
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                    Icons.psychology_alt_rounded, // Generic AI icon
                    size: 80,
                    color: kPrimaryColor,
                  )
                  .animate(
                    target: _isSpeaking ? 1 : 0,
                    onPlay: (controller) => controller.repeat(reverse: true),
                  )
                  .scale(
                    duration: 800.ms,
                    begin: const Offset(1.0, 1.0),
                    end: const Offset(1.1, 1.1),
                  )
                  .fade(duration: 800.ms, begin: 1.0, end: 0.7),
              const SizedBox(height: 10),
              Text(
                "AI Interviewer",
                style: Theme.of(
                  context,
                ).textTheme.titleLarge!.copyWith(color: kPrimaryColor),
              ),
              if (_isSpeaking)
                Text(
                      "Speaking...",
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium!.copyWith(color: kPrimaryColor),
                    )
                    .animate(
                      onPlay: (controller) => controller.repeat(reverse: true),
                    )
                    .fadeOut(duration: 800.ms),
            ],
          ),
        ),
      ),
    ).animate().fadeIn(duration: 300.ms);
  }

  Widget _buildQuestionBubble() {
    return Positioned(
      top: 50,
      left: 20,
      right: 20,
      child: AnimatedOpacity(
        opacity:
            _isSpeaking || _isGeminiThinking || _currentQuestion.isNotEmpty
                ? 1.0
                : 0.0,
        duration: const Duration(milliseconds: 300),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: kPrimaryColor, // White bubble
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Text(
            _currentQuestion,
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.titleMedium!.copyWith(color: kTextColor),
          ),
        ),
      ),
    ).animate().slideY(begin: 0.2, duration: 300.ms);
  }

  Widget _buildUserSpeechDisplay() {
    return Positioned(
      bottom: 120, // Above the input controls
      left: 20,
      right: 20,
      child: AnimatedOpacity(
        opacity: _isListening && _currentSpeechText.isNotEmpty ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 200),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          decoration: BoxDecoration(
            color: kAccentColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: kAccentColor.withOpacity(0.3)),
          ),
          child: Text(
            _currentSpeechText.isEmpty ? "Listening..." : _currentSpeechText,
            style: Theme.of(
              context,
            ).textTheme.bodyLarge!.copyWith(color: kAccentColor),
            textAlign: TextAlign.center,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }

  Widget _buildFeedbackOverlay() {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOutQuad,
      bottom: _showFeedback ? 200 : -200, // Slides up from bottom
      left: 20,
      right: 20,
      child: Container(
        height: 150, // Give it a max height
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: kTextColor, // Dark feedback card
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: kWarningColor.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 15),
          ],
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Text(
            _currentFeedbackText,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
              color: kPrimaryColor,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildInputControls() {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 20,
        ).copyWith(bottom: 30),
        decoration: BoxDecoration(
          color: kPrimaryColor, // White bottom bar
          border: Border(
            top: BorderSide(color: kMutedTextColor.withOpacity(0.1)),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, -5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // End Call Button
            FloatingActionButton(
              onPressed: () => Navigator.pop(context),
              backgroundColor: kErrorColor,
              elevation: 2,
              heroTag: "endCallBtn",
              child: const Icon(Icons.call_end, color: kPrimaryColor),
            ),

            // Microphone Button
            GestureDetector(
              onTap: _isListening ? _stopListening : _startListening,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _isListening ? 80 : 70,
                height: _isListening ? 80 : 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _isListening ? kSuccessColor : kAccentColor,
                  boxShadow: [
                    if (_isListening)
                      BoxShadow(
                        color: kSuccessColor.withOpacity(0.5),
                        blurRadius: 15,
                        spreadRadius: 5,
                      )
                    else
                      BoxShadow(
                        color: kAccentColor.withOpacity(0.3),
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                  ],
                ),
                child: Center(
                  child:
                      _isListening
                          ? LoadingAnimationWidget.waveDots(
                            color: kPrimaryColor,
                            size: 40,
                          )
                          : Icon(
                            Icons.mic_rounded,
                            color: kPrimaryColor,
                            size: 40,
                          ),
                ),
              ),
            ).animate().scale(
              delay: 300.ms,
              duration: 400.ms,
              curve: Curves.elasticOut,
            ),

            // Placeholder for equal spacing
            SizedBox(width: 56), // Same width as a FAB
          ],
        ),
      ),
    );
  }
}
