// lib/test_screen.dart
import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dio/dio.dart';

// Hum Solution dikhane ke liye isi screen ko reuse karenge
enum TestMode { exam, solution }

class TestScreen extends StatefulWidget {
  final String paperUrl;
  final String solutionUrl;
  final int durationInMinutes;

  const TestScreen({
    Key? key,
    required this.paperUrl,
    required this.solutionUrl,
    required this.durationInMinutes,
  }) : super(key: key);

  @override
  _TestScreenState createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  TestMode _currentMode = TestMode.exam;
  Timer? _timer;
  int _remainingSeconds = 0;
  String? _localPdfPath;
  bool _isLoading = true;
  String _loadingText = 'Loading Paper...';

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.durationInMinutes * 60;
    _loadPdf(widget.paperUrl, "Loading Paper...");
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // PDF ko URL se download karke local path lena
  Future<void> _loadPdf(String url, String loadingMessage) async {
    setState(() {
      _isLoading = true;
      _loadingText = loadingMessage;
    });

    try {
      final dir = await getApplicationDocumentsDirectory();
      // File ka naam unique rakhein taaki cache na ho
      final fileName = url.hashCode.toString() + '.pdf';
      final file = File('${dir.path}/$fileName');

      // Agar file pehle se download nahi hai, tabhi download karein
      if (!await file.exists()) {
        await Dio().download(url, file.path);
      }

      if (mounted) {
        setState(() {
          _localPdfPath = file.path;
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error loading PDF: $e");
      if (mounted) {
        setState(() {
          _isLoading = false;
          _localPdfPath = null;
        });
      }
    }
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        if (mounted) {
          setState(() {
            _remainingSeconds--;
          });
        }
      } else {
        _timer?.cancel();
        // Time's up! Automatically show solutions
        _showSolutions();
      }
    });
  }

  String _formatDuration(int totalSeconds) {
    final duration = Duration(seconds: totalSeconds);
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return "$hours:$minutes:$seconds";
  }

  // Solution dikhane ka function
  void _showSolutions() {
    _timer?.cancel();
    if (mounted) {
      setState(() {
        _currentMode = TestMode.solution;
        _localPdfPath = null; // Purana PDF path clear karein
      });
    }
    // Solution PDF load karein
    _loadPdf(widget.solutionUrl, "Loading Solution...");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _currentMode == TestMode.exam ? 'Practice Test' : 'Solution',
        ),
        backgroundColor: const Color(0xFF001f3f),
        foregroundColor: Colors.white,
        actions: [
          if (_currentMode == TestMode.exam)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: Text(
                  _formatDuration(_remainingSeconds),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
        ],
      ),
      body:
          _isLoading
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(_loadingText),
                  ],
                ),
              )
              : _localPdfPath == null
              ? const Center(child: Text('Error: PDF load nahi ho saka.'))
              : PDFView(filePath: _localPdfPath),

      floatingActionButton:
          _currentMode == TestMode.exam
              ? FloatingActionButton.extended(
                onPressed: () {
                  // Pehle confirm karein
                  showDialog(
                    context: context,
                    builder:
                        (ctx) => AlertDialog(
                          title: const Text('Complete Paper?'),
                          content: const Text(
                            'Kya aap paper complete karke solutions dekhna chahte hain?',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(ctx).pop(),
                              child: const Text('Cancel'),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(ctx).pop();
                                _showSolutions();
                              },
                              child: const Text('Yes, Show Solutions'),
                            ),
                          ],
                        ),
                  );
                },
                icon: const Icon(Icons.check_circle),
                label: const Text('Paper Completed'),
                backgroundColor: Colors.green,
              )
              : null, // Solution mode mein button nahi dikhega
    );
  }
}
