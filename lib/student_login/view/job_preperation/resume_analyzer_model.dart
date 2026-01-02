// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:io'; // Essential for File operations
import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:educourse/student_login/view/job_preperation/custom_cards.dart';
// import 'package:educourse/student_login/view/job_preperation/gemini_service.dart';
import 'package:flutter/material.dart';
// import 'package:pdf/pdf.dart';
// import 'package:pdf/pdf.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
// ❌ REMOVED: import 'package:pdf_text/pdf_text.dart'; // This line is now gone
import 'package:syncfusion_flutter_pdf/pdf.dart'; // ✅ ADDED: Import for Syncfusion PDF
// import 'package:syncfusion_flutter_pdf/pdf.dart';

class ResumeAnalyzerModal extends StatefulWidget {
  ResumeAnalyzerModal({super.key});

  @override
  State<ResumeAnalyzerModal> createState() => _ResumeAnalyzerModalState();
}

class _ResumeAnalyzerModalState extends State<ResumeAnalyzerModal> {
  ResumeAnalysisResult? _results;
  String? _pickedFileName;
  String _targetRole = '';
  bool _isPickingFile = false; // For file picker loading
  bool _isAnalyzing = false;
  bool _isImprovingSummary = false;

  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _resumeTextController = TextEditingController();
  String _improvedSummary = '';

  @override
  void dispose() {
    _roleController.dispose();
    _resumeTextController.dispose();
    super.dispose();
  }

  /// Step 1 - Pick the file and extract its text into the text field
  Future<void> _pickResume() async {
    setState(() {
      _isPickingFile = true;
      _results = null; // Clear old results
      _pickedFileName = null;
      _resumeTextController.clear(); // Clear text field on new pick attempt
    });

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'txt', 'md'],
      );

      if (result != null && result.files.single.path != null) {
        String path = result.files.single.path!;
        String fileName = result.files.single.name;
        String extractedText = "";

        if (fileName.endsWith('.pdf')) {
          // ✅ CORRECTED: Read from PDF using Syncfusion
          final File file = File(path);
          final PdfDocument document = PdfDocument(
            inputBytes: file.readAsBytesSync(),
          );
          extractedText = PdfTextExtractor(document).extractText();
          document.dispose(); // Always dispose of PDF document resources
        } else if (fileName.endsWith('.txt') || fileName.endsWith('.md')) {
          // Read from TXT or MD
          extractedText = await File(path).readAsString();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'File type not supported. Please use PDF, TXT, or MD.',
              ),
              backgroundColor: kErrorColor,
            ),
          );
          // Do not set file name or text if type is unsupported
          setState(() {
            _isPickingFile = false; // Stop loading state
          });
          return; // Exit the function
        }

        setState(() {
          _resumeTextController.text = extractedText; // Load text into editor
          _pickedFileName = fileName;
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to read file: $e'),
          backgroundColor: kErrorColor,
        ),
      );
    } finally {
      setState(() => _isPickingFile = false);
    }
  }

  /// Step 2 - Analyze the text from the text field
  Future<void> _analyzeResumeText() async {
    if (_targetRole.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your target role first.')),
      );
      return;
    }
    if (_resumeTextController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Resume text is empty. Please upload a file.'),
        ),
      );
      return;
    }

    setState(() {
      _isAnalyzing = true;
      _results = null; // Clear old results
    });

    final service = Provider.of<GeminiService>(context, listen: false);

    try {
      final analysisResults = await service.analyzeResume(
        _resumeTextController.text,
        _targetRole,
      );
      setState(() {
        _results = analysisResults;
        _improvedSummary = analysisResults.summary; // Set initial summary
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Resume analysis failed: $e')));
    } finally {
      setState(() => _isAnalyzing = false);
    }
  }

  /// Step 3 - Improve the summary
  Future<void> _improveSummary() async {
    final service = Provider.of<GeminiService>(context, listen: false);
    setState(() => _isImprovingSummary = true);
    try {
      // Use the original summary from results to get a new version
      final newSummary = await service.improveResumeSummary(_results!.summary);
      setState(() => _improvedSummary = newSummary);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Summary improved successfully!')),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to improve summary: $e')));
    } finally {
      setState(() => _isImprovingSummary = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      decoration: const BoxDecoration(
        // Use const for BoxDecoration
        color: kCardBackground, // Light gray background
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            title: const Text(
              "AI Resume Analyzer",
              style: TextStyle(color: kTextColor),
            ),
            backgroundColor: kPrimaryColor, // White App Bar
            floating: true,
            pinned: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
            ),
            automaticallyImplyLeading: false,
            actions: [
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          SliverList(
            delegate: SliverChildListDelegate([
              Padding(
                padding: kContentPadding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // --- Step 1: Role Input ---
                    CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "1. What is your Target Job Role?",
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 15),
                          TextField(
                            controller: _roleController,
                            onChanged:
                                (value) => setState(() {
                                  _targetRole = value;
                                }),
                            decoration: const InputDecoration(
                              hintText: "e.g., Flutter Developer, HR Manager",
                              prefixIcon: Icon(Icons.business_center_rounded),
                            ),
                          ).animate().fadeIn(),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Step 2: Upload & Edit ---
                    CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "2. Upload & Edit Resume",
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          const SizedBox(height: 15),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: _isPickingFile ? null : _pickResume,
                              icon:
                                  _isPickingFile
                                      ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: kPrimaryColor,
                                        ),
                                      ) // Use const
                                      : const Icon(
                                        Icons.upload_file_rounded,
                                        color: kPrimaryColor,
                                      ), // Use const
                              label: Text(
                                _isPickingFile
                                    ? "Reading File..."
                                    : "Upload Resume (PDF / TXT / MD)",
                              ),
                            ),
                          ),
                          if (_pickedFileName != null)
                            Padding(
                              padding: const EdgeInsets.only(top: 15.0),
                              child: Chip(
                                label: Text(_pickedFileName!),
                                onDeleted: () {
                                  setState(() {
                                    _pickedFileName = null;
                                    _resumeTextController.clear();
                                    _results = null;
                                  });
                                },
                                backgroundColor: kAccentColor.withOpacity(0.1),
                                labelStyle: TextStyle(color: kAccentColor),
                                side: BorderSide.none,
                              ),
                            ),
                          if (_resumeTextController.text.isNotEmpty) ...[
                            const SizedBox(height: 20),
                            Text(
                              "Extracted Text (You can edit this):",
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 10),
                            TextField(
                              controller: _resumeTextController,
                              maxLines: 10,
                              decoration: const InputDecoration(
                                hintText:
                                    "Your extracted resume text will appear here...",
                                filled: false,
                              ),
                            ).animate().fadeIn(),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Step 3: Analyze ---
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed:
                            (_isAnalyzing ||
                                    _resumeTextController.text.isEmpty ||
                                    _targetRole.isEmpty)
                                ? null
                                : _analyzeResumeText,
                        icon:
                            _isAnalyzing
                                ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: kPrimaryColor,
                                  ),
                                ) // Use const
                                : const Icon(
                                  Icons.auto_awesome_rounded,
                                  color: kPrimaryColor,
                                ), // Use const
                        label: Text(
                          _isAnalyzing ? "Analyzing..." : "Analyze My Resume",
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: kSuccessColor,
                          disabledBackgroundColor: kMutedTextColor,
                          foregroundColor:
                              kPrimaryColor, // Ensure text color is readable
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // --- Step 4: Analysis Results ---
                    if (_isAnalyzing)
                      Center(
                        child: LoadingAnimationWidget.staggeredDotsWave(
                          color: kAccentColor,
                          size: 50,
                        ),
                      ),
                    if (_results != null) _buildAnalysisView(),
                  ],
                ),
              ),
            ]),
          ),
        ],
      ),
    );
  }

  /// Polished Analysis View
  Widget _buildAnalysisView() {
    final score = _results!.score;
    final missing = _results!.missingSections;
    final suggestions = _results!.suggestions;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- Score Card ---
        Text(
          "4. Analysis Results",
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 15),
        CustomCard(
          child: Center(
            child: CircularProgressIndicatorWidget(
              readiness: score / 100.0,
              label: "$score/100",
            ),
          ),
        ).animate().fadeIn(),
        const SizedBox(height: 25),

        // --- Summary & Improve Button ---
        Text(
          "AI Summary & Initial Feedback",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        CustomCard(
          child: Column(
            children: [
              Text(
                _improvedSummary,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const Divider(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _isImprovingSummary ? null : _improveSummary,
                  icon:
                      _isImprovingSummary
                          ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: kPrimaryColor,
                            ),
                          ) // Use const
                          : const Icon(
                            Icons.auto_fix_high_rounded,
                            color: kPrimaryColor,
                          ), // Use const
                  label: Text(
                    _isImprovingSummary
                        ? "Improving..."
                        : "One-click Improve Summary",
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kWarningColor,
                    foregroundColor: kTextColor,
                  ),
                ),
              ),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms),
        const SizedBox(height: 25),

        // --- Missing/Weak Areas ---
        Text(
          "⚙ Missing/Weak Areas",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        ...missing.map(
          (item) => TipCard(
            title: item,
            icon: Icons.error_outline_rounded,
            color: kErrorColor,
          ).animate().fadeIn(delay: 300.ms).slideX(begin: 0.1),
        ),
        const SizedBox(height: 25),

        // --- Improvement Suggestions ---
        Text(
          "💡 AI Improvement Suggestions",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        ...suggestions.map(
          (tip) => TipCard(
            title: tip,
            icon: Icons.lightbulb_outline_rounded,
            color: kAccentColor,
          ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.1),
        ),
        const SizedBox(height: 50),
      ],
    );
  }
}
