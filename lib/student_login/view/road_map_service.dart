import 'dart:async';
import 'dart:convert';
import 'dart:math';
import 'dart:ui';
import 'dart:typed_data'; // For saving images
import 'dart:io'; // 🔹 ADDED for temp file
import 'package:flutter/material.dart';
// import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:confetti/confetti.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
// 🔹 ADDED: Imports for NEW Save to Gallery
import 'package:screenshot/screenshot.dart';
// import 'package:gallery_saver/gallery_saver.dart'; // 🔹 REPLACED image_gallery_saver
import 'package:permission_handler/permission_handler.dart';
import 'package:path_provider/path_provider.dart'; // 🔹 ADDED for temp file

// --- Constants (Colors & Styles) ---

const Color kBgColor = Color(0xFFF8F9FB);
const Color kHeaderBgColor = Color(0xFFF0F4F8);
const Color kPrimaryText = Color(0xFF263238);
const Color kSecondaryText = Color(0xFF607D8B);
const Color kAccentColor = Color(0xFF4FC3F7);
const Color kShadowColor = Color(0x11000000);

const Color kPastelBlue = Color(0xFFE3F2FD);
const Color kPastelGreen = Color(0xFFE8F5E9);
const Color kPastelOrange = Color(0xFFFFF3E0);
const Color kPastelLavender = Color(0xFFF3E5F5);

// 🔹 NEW: Gradient for buttons
const LinearGradient kPrimaryGradient = LinearGradient(
  colors: [Color(0xFF64B5F6), Color(0xFF4FC3F7)], // Light Blue Gradient
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
const LinearGradient kGreenGradient = LinearGradient(
  colors: [Color(0xFF81C784), Color(0xFF66BB6A)], // Green Gradient
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

const List<Color> kPastelColors = [
  kPastelBlue,
  kPastelGreen,
  kPastelOrange,
  kPastelLavender,
];
const List<Color> kConfettiColors = [
  Color(0xFFB3E5FC),
  Color(0xFFC8E6C9),
  Color(0xFFFFF9C4),
  Color(0xFFF8BBD0),
];

final TextStyle kHeadlineLarge = GoogleFonts.inter(
  fontSize: 26,
  fontWeight: FontWeight.w700,
  color: kPrimaryText,
);
final TextStyle kTitleMedium = GoogleFonts.inter(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: kPrimaryText,
);
final TextStyle kBodyMedium = GoogleFonts.inter(
  fontSize: 14,
  color: kSecondaryText,
);
final TextStyle kBodyMediumBold = GoogleFonts.inter(
  fontSize: 14,
  fontWeight: FontWeight.w600,
  color: kPrimaryText,
);

final BorderRadius kBorderRadius20 = BorderRadius.circular(20);
final BorderRadius kBorderRadius12 = BorderRadius.circular(12);

// --- Application Entry Point ---

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => RoadmapService(),
//       child: const AiRoadmapApp(),
//     ),
//   );
// }

class AiRoadmapApp extends StatelessWidget {
  const AiRoadmapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Career Roadmap',
      theme: ThemeData(
        scaffoldBackgroundColor: kBgColor,
        primaryColor: kAccentColor,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: kHeadlineLarge.copyWith(fontSize: 22),
          iconTheme: const IconThemeData(color: kPrimaryText),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kAccentColor,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: kBorderRadius12),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
          ),
        ),
      ),
      home: const RoadmapPage(),
    );
  }
}

// --- State Management (REAL Gemini API) ---

class RoadmapService extends ChangeNotifier {
  // 🔹 1. ADD YOUR API KEY HERE
  static const String _apiKey = "GEMINI_API_KEY_REDACTED";

  // 🔹 2. Initialize the Gemini Models
  final GenerativeModel _model;
  final GenerativeModel _chatModel;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  RoadmapModel? _roadmapModel;
  RoadmapModel? get roadmapModel => _roadmapModel;

  String? _error;
  String? get error => _error;

  // 🔹 3. Constructor to set up the models
  RoadmapService()
    : _model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: _apiKey,
        generationConfig: GenerationConfig(
          responseMimeType: "application/json",
        ),
        safetySettings: [
          SafetySetting(HarmCategory.harassment, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.high),
        ],
      ),
      _chatModel = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: _apiKey,
        safetySettings: [
          SafetySetting(HarmCategory.harassment, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.high),
          SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.high),
        ],
      );

  // 🔹 4. Replaced fetchRoadmap with REAL API call
  Future<void> fetchRoadmap(String goal) async {
    _isLoading = true;
    _roadmapModel = null;
    _error = null;
    notifyListeners();

    if (_apiKey.startsWith("YOUR_GEMINI_API_KEY")) {
      _error = "Please add your Gemini API key (Line 131)";
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      final prompt = _buildGeminiPrompt(goal);
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      final responseText = response.text;

      if (responseText == null || responseText.isEmpty) {
        throw Exception("Received an empty response from the API.");
      }

      final jsonData = jsonDecode(responseText) as Map<String, dynamic>;
      _roadmapModel = RoadmapModel.fromJson(jsonData);
    } catch (e) {
      print("Error fetching roadmap: $e");
      if (e.toString().contains("API key not valid")) {
        _error = "API key not valid. Please check your key.";
      } else {
        _error =
            "Could not generate roadmap. The model may have blocked the request or the goal was too vague. Try being more specific.\n\nDetails: $e";
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // 🔹 8. Dynamic Prompt Builder
  String _buildGeminiPrompt(String goal) {
    return """
    You are an expert career counselor. A user wants a career roadmap for the goal: "$goal".
    Generate a concise, 4-phase roadmap. Each phase must be a logical step.
    Respond ONLY with a valid JSON object matching this exact structure. Do not include markdown tags like ```json or any text outside the JSON block.
    {
      "goal": "$goal",
      "phases": [
        {"id": 1, "title": "Phase 1: [Phase 1 Title]", "duration": "[Estimated Duration, e.g., '2-3 Months']", "description": "[Short 1-sentence description of this phase's goal]", "topics": ["Topic A", "Topic B", "Topic C", "Topic D"]},
        {"id": 2, "title": "Phase 2: [Phase 2 Title]", "duration": "[Estimated Duration]", "description": "[Short 1-sentence description]", "topics": ["Topic E", "Topic F", "Topic G"]},
        {"id": 3, "title": "Phase 3: [Phase 3 Title]", "duration": "[Estimated Duration]", "description": "[Short 1-sentence description]", "topics": ["Topic H", "Topic I", "Topic J", "Topic K"]},
        {"id": 4, "title": "Phase 4: [Phase 4 Title]", "duration": "[Estimated Duration]", "description": "[Short 1-sentence description]", "topics": ["Topic L", "Topic M", "Topic N"]}
      ]
    }
    """;
  }

  // 🔹 9. NEW: Dynamic Chat Function for AI Mentor
  Future<String> getMentorResponse(String prompt) async {
    if (_apiKey.startsWith("YOUR_GEMINI_API_KEY")) {
      return "Please add your Gemini API key to use the AI Mentor.";
    }

    try {
      final content = [Content.text(prompt)];
      final response = await _chatModel.generateContent(content);
      return response.text ?? "I'm not sure how to respond to that.";
    } catch (e) {
      print("Error in chat: $e");
      return "Sorry, I'm having trouble connecting. Please try again.";
    }
  }
}

// --- Data Models ---
// (These are unchanged)
class RoadmapModel {
  final String goal;
  final List<RoadmapPhase> phases;

  RoadmapModel({required this.goal, required this.phases});

  factory RoadmapModel.fromJson(Map<String, dynamic> json) {
    var phaseList = json['phases'] as List;
    List<RoadmapPhase> phases =
        phaseList.map((p) => RoadmapPhase.fromJson(p)).toList();
    return RoadmapModel(goal: json['goal'], phases: phases);
  }
}

class RoadmapPhase {
  final int id;
  final String title;
  final String duration;
  final String description;
  final List<String> topics;

  RoadmapPhase({
    required this.id,
    required this.title,
    required this.duration,
    required this.description,
    required this.topics,
  });

  factory RoadmapPhase.fromJson(Map<String, dynamic> json) {
    return RoadmapPhase(
      id: json['id'],
      title: json['title'],
      duration: json['duration'],
      description: json['description'] ?? "No description provided.",
      topics: List<String>.from(json['topics']),
    );
  }
}

// --- Main Page UI ---

class RoadmapPage extends StatefulWidget {
  const RoadmapPage({super.key});

  @override
  State<RoadmapPage> createState() => _RoadmapPageState();
}

class _RoadmapPageState extends State<RoadmapPage> {
  final TextEditingController _goalController = TextEditingController();
  final ConfettiController _confettiController = ConfettiController(
    duration: const Duration(seconds: 1),
  );
  // 🔹 UPDATED: Screenshot controller
  final ScreenshotController _screenshotController = ScreenshotController();

  @override
  void dispose() {
    _goalController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  void _onGeneratePressed() {
    if (_goalController.text.isNotEmpty) {
      FocusManager.instance.primaryFocus?.unfocus();
      Provider.of<RoadmapService>(
        context,
        listen: false,
      ).fetchRoadmap(_goalController.text);
    }
  }

  void _onRegeneratePressed() {
    if (_goalController.text.isNotEmpty) {
      Provider.of<RoadmapService>(
        context,
        listen: false,
      ).fetchRoadmap(_goalController.text);
    }
  }

  // 🔹 UPDATED: Save to Gallery Function (using gallery_saver)
  Future<void> _saveRoadmapToGallery() async {
    // 1. Check permissions (storage is handled differently on new Android/iOS)
    // Permission.storage is often not needed for saving to gallery on modern OS
    // but let's check for photos permission
    var status = await Permission.photos.request();
    if (!status.isGranted) {
      // On Android 13+, this might be all you need.
      // For older Android, WRITE_EXTERNAL_STORAGE is needed, but let's try this first.
      var storageStatus = await Permission.storage.request();
      if (!storageStatus.isGranted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Photo/Storage permission is required to save."),
          ),
        );
        return;
      }
    }

    //     try {
    //   // 2. Capture the widget
    //   final Uint8List? imageBytes = await _screenshotController.capture(
    //     delay: const Duration(milliseconds: 10),
    //     pixelRatio: 2.0, // Higher resolution
    //   );

    //   if (imageBytes == null) throw Exception("Failed to capture image.");

    //   // 3. Save to a temporary file (optional, just to keep a copy)
    //   final directory = await getTemporaryDirectory();
    //   final imagePath = '${directory.path}/ai_roadmap_${DateTime.now().millisecondsSinceEpoch}.png';
    //   final File imageFile = File(imagePath);
    //   await imageFile.writeAsBytes(imageBytes);

    //   // 4. Save to gallery (correct way)
    //   final result = await ImageGallerySaver.saveImage(
    //     imageBytes,
    //     quality: 100,
    //     name: "ai_roadmap_${DateTime.now().millisecondsSinceEpoch}",
    //   );

    //   if (result['isSuccess'] == true) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(
    //         content: Text("Roadmap saved to Gallery!"),
    //         backgroundColor: Colors.greenAccent,
    //       ),
    //     );
    //   } else {
    //     throw Exception("Failed to save image.");
    //   }
    // } catch (e) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text("Error saving roadmap: $e"),
    //       backgroundColor: Colors.red.shade300,
    //     ),
    //   );
    // }
  }

  // 🔹 NEW: Generate and Share PDF Function (from previous)
  Future<void> _shareRoadmapAsPdf() async {
    final roadmap =
        Provider.of<RoadmapService>(context, listen: false).roadmapModel;
    if (roadmap == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please generate a roadmap first.")),
      );
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => const Center(
            child: CircularProgressIndicator(color: kAccentColor),
          ),
    );

    try {
      final pdf = pw.Document();

      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Center(
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Text(
                    'Your AI Career Roadmap',
                    style: pw.TextStyle(
                      fontSize: 32,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.blueGrey800,
                    ),
                  ),
                  pw.SizedBox(height: 20),
                  pw.Text(
                    roadmap.goal,
                    style: pw.TextStyle(
                      fontSize: 24,
                      color: PdfColors.blueGrey500,
                    ),
                  ),
                  pw.SizedBox(height: 50),
                  pw.Text(
                    'Generated by AI Mentor',
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontStyle: pw.FontStyle.italic,
                      color: PdfColors.grey,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      );

      for (int i = 0; i < roadmap.phases.length; i++) {
        final phase = roadmap.phases[i];
        final color = kPastelColors[i % kPastelColors.length];
        final pdfColor = PdfColor.fromInt(color.value);

        pdf.addPage(
          pw.Page(
            pageFormat: PdfPageFormat.a4,
            build: (pw.Context context) {
              return pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: [
                  pw.Container(
                    padding: const pw.EdgeInsets.all(16),
                    decoration: pw.BoxDecoration(
                      //color: pdfColor.withAlpha(50),
                      borderRadius: pw.BorderRadius.circular(12),
                    ),
                    child: pw.Text(
                      phase.title,
                      style: pw.TextStyle(
                        fontSize: 22,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blueGrey900,
                      ),
                    ),
                  ),
                  pw.SizedBox(height: 15),
                  pw.Row(
                    children: [
                      pw.Text(
                        'Estimated Duration: ',
                        style: pw.TextStyle(
                          fontWeight: pw.FontWeight.bold,
                          color: PdfColors.blueGrey700,
                        ),
                      ),
                      pw.Text(
                        phase.duration,
                        style: const pw.TextStyle(color: PdfColors.blueGrey700),
                      ),
                    ],
                  ),
                  pw.SizedBox(height: 15),
                  pw.Text(
                    'Description:',
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  pw.Text(
                    phase.description,
                    style: const pw.TextStyle(fontSize: 14, lineSpacing: 2),
                  ),
                  pw.SizedBox(height: 20),
                  pw.Text(
                    'Key Topics:',
                    style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  pw.SizedBox(height: 10),
                  pw.Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        phase.topics.map((topic) {
                          return pw.Container(
                            padding: const pw.EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: pw.BoxDecoration(
                              //color: pdfColor.withAlpha(70),
                              borderRadius: pw.BorderRadius.circular(8),
                            ),
                            child: pw.Text(topic),
                          );
                        }).toList(),
                  ),
                ],
              );
            },
          ),
        );
      }

      Navigator.pop(context); // Hide loading dialog

      await Printing.sharePdf(
        bytes: await pdf.save(),
        filename: 'ai_roadmap_${roadmap.goal.replaceAll(' ', '_')}.pdf',
      );
    } catch (e) {
      Navigator.pop(context); // Hide loading dialog
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Error creating PDF: $e"),
          backgroundColor: Colors.red.shade300,
        ),
      );
    }
  }

  void _showAiMentorChat(String initialPrompt) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _DynamicAiMentorModal(initialPrompt: initialPrompt),
    );
  }

  void _quickStart(String goal) {
    _goalController.text = goal;
    _onGeneratePressed();
  }

  @override
  Widget build(BuildContext context) {
    final roadmapService = context.watch<RoadmapService>();

    return Scaffold(
      floatingActionButton: _AiMentorBubble(
        onPressed: () => _showAiMentorChat("Hello! Can you help me?"),
      ),
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          // Main Scrollable Content
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [kHeaderBgColor, kBgColor],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.4],
              ),
            ),
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverAppBar(
                  floating: true,
                  pinned: false,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  centerTitle: false,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text("Your AI Roadmap", style: kHeadlineLarge),
                      Text(
                        "Generated dynamically for your career goal",
                        style: kBodyMedium,
                      ),
                    ],
                  ),
                ),

                // 1. Goal Input Section
                SliverToBoxAdapter(
                  child: _HeaderInputSection(
                    controller: _goalController,
                    onGenerate: _onGeneratePressed,
                    isLoading: roadmapService.isLoading,
                  ),
                ),

                // 2. Loading, Error, or Roadmap List
                // 🔹 WRAPPED in Screenshot widget
                SliverToBoxAdapter(
                  child: Screenshot(
                    controller: _screenshotController,
                    child: Container(
                      // Needs a background color for capture
                      color: kBgColor,
                      child: _buildSliverContent(roadmapService),
                    ),
                  ),
                ),

                // 3. Action Buttons (Regenerate, etc.)
                if (roadmapService.roadmapModel != null &&
                    !roadmapService.isLoading)
                  SliverToBoxAdapter(
                    child: _ActionButtons(
                      onRegenerate: _onRegeneratePressed,
                      onShare: _shareRoadmapAsPdf, // 🔹 Hooked up PDF share
                      onSave:
                          _saveRoadmapToGallery, // 🔹 Hooked up gallery save
                    ),
                  ),
              ],
            ),
          ),

          // Confetti Overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              particleDrag: 0.05,
              emissionFrequency: 0.05,
              numberOfParticles: 15,
              gravity: 0.05,
              colors: kConfettiColors,
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 MODIFIED: This now returns a Widget, not a Sliver
  Widget _buildSliverContent(RoadmapService service) {
    if (service.isLoading) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(50.0),
          child: LoadingAnimationWidget.staggeredDotsWave(
            color: kAccentColor,
            size: 50,
          ),
        ),
      );
    }

    if (service.error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade300, size: 50),
              const SizedBox(height: 10),
              Text(
                "Error Generating Roadmap",
                style: kTitleMedium.copyWith(color: Colors.red.shade300),
              ),
              const SizedBox(height: 10),
              Text(
                service.error!,
                style: kBodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _onGeneratePressed,
                child: const Text("Try Again"),
              ),
            ],
          ),
        ),
      );
    }

    if (service.roadmapModel == null) {
      // 🔹 NEW: Replaced the boring white screen
      return _WelcomeSection(
        onQuickStart: (goal) {
          _quickStart(goal);
        },
      );
    }

    // --- The Roadmap List ---
    return ListView.builder(
      itemCount: service.roadmapModel!.phases.length,
      shrinkWrap: true, // Important for nested scrolling
      physics: const NeverScrollableScrollPhysics(), // Parent handles scrolling
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      itemBuilder: (context, index) {
        final phase = service.roadmapModel!.phases[index];
        final color = kPastelColors[index % kPastelColors.length];
        final isFirst = index == 0;

        return _RoadmapTimelineCard(
              phase: phase,
              color: color,
              isFirst: isFirst,
              onPhaseComplete: () {
                _confettiController.play();
              },
              onLearnMore: () {
                _showAiMentorChat(
                  "Explain the topics in '${phase.title}' in more detail.",
                );
              },
            )
            .animate()
            .fadeIn(duration: 500.ms, delay: (150 * index).ms)
            .slideX(begin: -0.2, curve: Curves.easeOutCubic);
      },
    );
  }
}

// --- UI Widgets ---

// 🔹 NEW: Welcome screen widget
class _WelcomeSection extends StatelessWidget {
  final Function(String) onQuickStart;
  const _WelcomeSection({required this.onQuickStart});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0).copyWith(top: 40),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          borderRadius: kBorderRadius20,
          gradient: LinearGradient(
            colors: [kHeaderBgColor, kBgColor.withOpacity(0.5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: kShadowColor.withOpacity(0.5),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.5)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated Icon
            Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: kPrimaryGradient,
                    boxShadow: [
                      BoxShadow(
                        color: kAccentColor.withOpacity(0.3),
                        blurRadius: 15,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Colors.white,
                    size: 40,
                  ),
                )
                .animate(onPlay: (c) => c.repeat(reverse: true))
                .scale(
                  duration: 1500.ms,
                  curve: Curves.easeInOut,
                  begin: const Offset(1, 1),
                  end: const Offset(1.1, 1.1),
                ),

            const SizedBox(height: 20),
            Text(
              "Welcome to your Career Co-Pilot",
              style: kHeadlineLarge.copyWith(fontSize: 22),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              "Enter a career goal like 'Data Scientist' or 'Game Developer' and the AI will generate a complete learning roadmap for you.",
              style: kBodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            Text(
              "QUICK START EXAMPLES",
              style: kBodyMediumBold.copyWith(color: kSecondaryText),
            ),
            const SizedBox(height: 15),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                _QuickStartChip(
                  label: "AI Engineer",
                  icon: Icons.auto_awesome,
                  onTap: () => onQuickStart("AI Engineer"),
                ),
                _QuickStartChip(
                  label: "Full Stack Developer",
                  icon: Icons.layers_rounded,
                  onTap: () => onQuickStart("Full Stack Developer"),
                ),
                _QuickStartChip(
                  label: "Cybersecurity Expert",
                  icon: Icons.security_rounded,
                  onTap: () => onQuickStart("Cybersecurity Expert"),
                ),
              ],
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }
}

class _QuickStartChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  const _QuickStartChip({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ActionChip(
      onPressed: onTap,
      avatar: Icon(icon, size: 18, color: kAccentColor),
      label: Text(label),
      labelStyle: kBodyMediumBold.copyWith(color: kAccentColor),
      backgroundColor: kPastelBlue.withOpacity(0.5),
      side: BorderSide(color: kPastelBlue),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}

class _HeaderInputSection extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onGenerate;
  final bool isLoading;

  const _HeaderInputSection({
    required this.controller,
    required this.onGenerate,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              style: kBodyMediumBold,
              decoration: InputDecoration(
                hintText: "e.g., AI Engineer",
                hintStyle: kBodyMedium,
                filled: true,
                fillColor: Colors.white,
                prefixIcon: const Icon(Icons.search, color: kSecondaryText),
                border: OutlineInputBorder(
                  borderRadius: kBorderRadius12,
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
                enabledBorder: OutlineInputBorder(
                  borderRadius: kBorderRadius12,
                  borderSide: BorderSide(color: Colors.white),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: kBorderRadius12,
                  borderSide: BorderSide(color: kAccentColor, width: 2),
                ),
              ),
              onSubmitted: (_) => onGenerate(),
            ),
          ),
          const SizedBox(width: 10),
          // 🔹 REDESIGNED Generate Button
          ElevatedButton(
            onPressed: isLoading ? null : onGenerate,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.all(
                0,
              ), // No padding, let the container handle it
              shape: RoundedRectangleBorder(borderRadius: kBorderRadius12),
              elevation: 5,
              shadowColor: kAccentColor.withOpacity(0.4),
            ),
            child: Ink(
              // Use Ink for gradient
              decoration: BoxDecoration(
                gradient: kPrimaryGradient,
                borderRadius: kBorderRadius12,
              ),
              child: Container(
                padding: const EdgeInsets.all(16),
                child:
                    isLoading
                        ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                        : const Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                        ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// 🔹 NEW: Replaced FlipCard with AnimatedSwitcher
class _RoadmapTimelineCard extends StatefulWidget {
  final RoadmapPhase phase;
  final Color color;
  final bool isFirst;
  final VoidCallback onPhaseComplete;
  final VoidCallback onLearnMore;

  const _RoadmapTimelineCard({
    required this.phase,
    required this.color,
    this.isFirst = false,
    required this.onPhaseComplete,
    required this.onLearnMore,
  });

  @override
  State<_RoadmapTimelineCard> createState() => _RoadmapTimelineCardState();
}

class _RoadmapTimelineCardState extends State<_RoadmapTimelineCard> {
  bool _isFlipped = false;

  void _flipCard() {
    setState(() {
      _isFlipped = !_isFlipped;
    });
  }

  // Custom 3D flip transition
  Widget _buildFlipTransition(Widget child, Animation<double> animation) {
    final rotate = Tween(begin: pi, end: 0.0).animate(animation);
    return AnimatedBuilder(
      animation: rotate,
      child: child,
      builder: (context, child) {
        final isFront = (child?.key == const ValueKey('front'));
        final rotationY = isFront ? rotate.value : min(rotate.value, pi / 2.0);
        return Transform(
          transform: Matrix4.rotationY(rotationY)..setEntry(3, 2, 0.001),
          alignment: Alignment.center,
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Timeline Connector
          _TimelineConnector(
            color: widget.color.withOpacity(0.6),
            isFirst: widget.isFirst,
          ),
          const SizedBox(width: 15),

          // 2. 🔹 NEW Flip Animation
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 25.0),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                transitionBuilder: _buildFlipTransition,
                layoutBuilder:
                    (widget, list) => Stack(children: [widget!, ...list]),
                child:
                    _isFlipped
                        ? _buildCardBack(
                          context,
                          widget.color,
                          key: const ValueKey('back'),
                        )
                        : _buildCardFront(
                          context,
                          widget.color,
                          key: const ValueKey('front'),
                        ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardFront(
    BuildContext context,
    Color color, {
    required Key key,
  }) {
    return GestureDetector(
      key: key,
      onTap: _flipCard,
      child: Container(
        height: 180, // Give card a fixed height for consistency
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: kBorderRadius20,
          boxShadow: [
            BoxShadow(
              color: kShadowColor,
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.phase.title,
              style: kTitleMedium.copyWith(fontSize: 18),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(
                  Icons.timelapse_rounded,
                  color: kSecondaryText,
                  size: 18,
                ),
                const SizedBox(width: 5),
                Text(widget.phase.duration, style: kBodyMedium),
              ],
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text("Tap to flip", style: kBodyMedium.copyWith(fontSize: 12)),
                const Icon(
                  Icons.touch_app_rounded,
                  color: kSecondaryText,
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardBack(BuildContext context, Color color, {required Key key}) {
    return GestureDetector(
      key: key,
      onTap: _flipCard,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: kBorderRadius20,
          border: Border.all(color: color, width: 2),
          boxShadow: [
            BoxShadow(
              color: kShadowColor,
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.phase.title,
              style: kTitleMedium.copyWith(fontSize: 18),
            ),
            const Divider(height: 20),
            Text("Description:", style: kBodyMediumBold),
            Text(widget.phase.description, style: kBodyMedium),
            const SizedBox(height: 15),
            Text("Key Topics:", style: kBodyMediumBold),
            const SizedBox(height: 5),
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children:
                  widget.phase.topics
                      .map(
                        (topic) => Chip(
                          label: Text(
                            topic,
                            style: kBodyMedium.copyWith(fontSize: 12),
                          ),
                          backgroundColor: color.withOpacity(0.5),
                          side: BorderSide.none,
                        ),
                      )
                      .toList(),
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: widget.onPhaseComplete,
                  style: TextButton.styleFrom(padding: EdgeInsets.zero),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: kPastelGreen),
                      const SizedBox(width: 5),
                      Text(
                        "Complete Phase",
                        style: kBodyMedium.copyWith(color: kPastelGreen),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: widget.onLearnMore, // Use the callback
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryText,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Learn More"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// 🔹 MODIFIED: Redesigned Action Buttons
class _ActionButtons extends StatelessWidget {
  final VoidCallback onRegenerate;
  final VoidCallback onShare; // Changed from onSave to onShare
  final VoidCallback onSave; // 🔹 NEW: Added onSave for gallery

  const _ActionButtons({
    required this.onRegenerate,
    required this.onShare,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: Column(
        children: [
          Row(
            children: [
              // 🔹 NEW: Share as PDF Button (Gradient)
              Expanded(
                child: ElevatedButton(
                  onPressed: onShare,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(0),
                    shape: RoundedRectangleBorder(
                      borderRadius: kBorderRadius12,
                    ),
                    elevation: 5,
                    shadowColor: kAccentColor.withOpacity(0.3),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: kPrimaryGradient,
                      borderRadius: kBorderRadius12,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      alignment: Alignment.center,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.share_rounded,
                            size: 18,
                            color: Colors.white,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Share as PDF",
                            style: TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // 🔹 NEW: Save to Gallery Button
              ElevatedButton(
                onPressed: onSave,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(14), // Make it square
                  shape: RoundedRectangleBorder(borderRadius: kBorderRadius12),
                  elevation: 5,
                  backgroundColor: Colors.white,
                  foregroundColor: kPrimaryText,
                  shadowColor: kPrimaryText.withOpacity(0.2),
                ),
                child: const Icon(
                  Icons.save_alt_rounded,
                  size: 18,
                  color: kPrimaryText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // 🔹 NEW: Regenerate Button (Full width)
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onRegenerate,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(0),
                shape: RoundedRectangleBorder(borderRadius: kBorderRadius12),
                elevation: 5,
                shadowColor: kPastelGreen.withOpacity(0.3),
              ),
              child: Ink(
                decoration: BoxDecoration(
                  gradient: kGreenGradient,
                  borderRadius: kBorderRadius12,
                ),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(
                        Icons.refresh_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "Regenerate Roadmap",
                        style: TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 50), // Padding at the bottom
        ],
      ),
    ).animate().fadeIn(delay: 500.ms);
  }
}

class _TimelineConnector extends StatelessWidget {
  final Color color;
  final bool isFirst;

  const _TimelineConnector({required this.color, this.isFirst = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          width: 2,
          height: 30,
          color: isFirst ? Colors.transparent : color,
        ),
        // 🔹 NEW: Animated glowing dot
        Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color,
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.7),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
            )
            .animate(onPlay: (c) => c.repeat(reverse: true))
            .scale(
              duration: 1500.ms,
              begin: const Offset(1, 1),
              end: const Offset(0.8, 0.8),
              curve: Curves.easeInOut,
            ),
        Expanded(child: Container(width: 2, color: color)),
      ],
    );
  }
}

// 🔹 NEW: Redesigned AI Mentor Bubble
class _AiMentorBubble extends StatelessWidget {
  final VoidCallback onPressed;
  const _AiMentorBubble({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
          onPressed: onPressed,
          backgroundColor: kPastelLavender,
          elevation: 8,
          child: Icon(
            Icons.chat_bubble_rounded,
            color: kPrimaryText.withOpacity(0.7),
          ),
        )
        .animate(
          onPlay: (c) => c.repeat(reverse: true),
        ) // 🔹 NEW: Pulse animation
        .scale(
          duration: 1500.ms,
          begin: const Offset(1, 1),
          end: const Offset(1.1, 1.1),
          curve: Curves.easeInOut,
        )
        .then(delay: 1300.ms); // Add a slight pause
  }
}

// 🔹 NEW: Redesigned and Dynamic AiMentorChatModal
class _DynamicAiMentorModal extends StatefulWidget {
  final String initialPrompt;
  const _DynamicAiMentorModal({required this.initialPrompt});

  @override
  State<_DynamicAiMentorModal> createState() => _DynamicAiMentorModalState();
}

class _DynamicAiMentorModalState extends State<_DynamicAiMentorModal> {
  final TextEditingController _chatController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatBubble> _chatHistory = [];
  bool _isMentorLoading = false;

  @override
  void initState() {
    super.initState();
    // Start the conversation with the initial prompt
    _sendMessage(widget.initialPrompt, isUserMessage: false);
  }

  @override
  void dispose() {
    _chatController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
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

  Future<void> _sendMessage(String message, {bool isUserMessage = true}) async {
    if (message.isEmpty) return;

    final roadmapService = Provider.of<RoadmapService>(context, listen: false);

    // Add user message
    if (isUserMessage) {
      setState(() {
        _chatHistory.add(_ChatBubble(text: message, isMe: true));
        _isMentorLoading = true;
      });
      _chatController.clear();
      _scrollToBottom();
    } else {
      // Add initial AI prompt
      setState(() {
        _chatHistory.add(_ChatBubble(text: message, isMe: false));
        _isMentorLoading = true;
      });
    }

    // Get AI response
    try {
      String aiResponse = await roadmapService.getMentorResponse(message);
      setState(() {
        _chatHistory.add(_ChatBubble(text: aiResponse, isMe: false));
      });
    } catch (e) {
      setState(() {
        _chatHistory.add(
          _ChatBubble(text: "Sorry, I ran into an error. $e", isMe: false),
        );
      });
    } finally {
      setState(() {
        _isMentorLoading = false;
      });
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
      child: BackdropFilter(
        filter: ImageFilter.blur(
          sigmaX: 15.0,
          sigmaY: 15.0,
        ), // 🔹 Stronger blur
        child: Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85), // 🔹 Stronger glass effect
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
            border: Border(
              top: BorderSide(color: Colors.white.withOpacity(0.3)),
            ),
          ),
          child: Column(
            children: [
              // Modal Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: kAccentColor),
                    const SizedBox(width: 8),
                    Text("AI Mentor", style: kTitleMedium),
                  ],
                ),
              ),
              // Dynamic Chat List
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _chatHistory.length,
                  itemBuilder: (context, index) => _chatHistory[index],
                ),
              ),
              if (_isMentorLoading)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: LoadingAnimationWidget.staggeredDotsWave(
                    color: kAccentColor,
                    size: 30,
                  ),
                ),
              // Input Field
              Container(
                // 🔹 Make sure input field moves up with keyboard
                padding: EdgeInsets.fromLTRB(
                  20,
                  20,
                  20,
                  MediaQuery.of(context).viewInsets.bottom + 20,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.5),
                  border: Border(
                    top: BorderSide(color: Colors.white.withOpacity(0.3)),
                  ),
                ),
                child: TextField(
                  controller: _chatController,
                  decoration: InputDecoration(
                    hintText: "Ask about a topic...",
                    hintStyle: kBodyMedium,
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: kBorderRadius12,
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.send, color: kAccentColor),
                      onPressed:
                          _isMentorLoading
                              ? null
                              : () => _sendMessage(_chatController.text),
                    ),
                  ),
                  onSubmitted:
                      _isMentorLoading ? null : (val) => _sendMessage(val),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final String text;
  final bool isMe;

  const _ChatBubble({required this.text, required this.isMe});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 NEW: AI Avatar
          if (!isMe)
            Padding(
              padding: const EdgeInsets.only(right: 8.0, top: 4.0),
              child: CircleAvatar(
                radius: 12,
                backgroundColor: kPastelLavender,
                child: Icon(
                  Icons.auto_awesome_rounded,
                  size: 14,
                  color: kPrimaryText,
                ),
              ),
            ),
          Flexible(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 5),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isMe ? kAccentColor : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15),
                  topRight: Radius.circular(15),
                  bottomLeft: isMe ? Radius.circular(15) : Radius.circular(0),
                  bottomRight: isMe ? Radius.circular(0) : Radius.circular(15),
                ),
                boxShadow: [
                  BoxShadow(
                    color: kShadowColor,
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Text(
                text,
                style:
                    isMe
                        ? kBodyMedium.copyWith(color: Colors.white)
                        : kBodyMedium.copyWith(color: kPrimaryText),
              ),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(duration: 300.ms);
  }
}
