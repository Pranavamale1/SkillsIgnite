// lib/views/screens/tests/test_creation_screen.dart

import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../../controllers/tests_controller.dart';
import '../../../models/test.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../../utils/constants.dart'; // Used for dropdown options

class TestCreationScreen extends StatefulWidget {
  final Test? editingTest;

  const TestCreationScreen({super.key, this.editingTest});

  @override
  State<TestCreationScreen> createState() => _TestCreationScreenState();
}

class _TestCreationScreenState extends State<TestCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _durationController;
  late TextEditingController _questionCountController;

  String _difficulty = AppConstants.difficultyLevels.first;
  String _testType = AppConstants.testTypes.first;
  bool _isProctored = false;

  TestStatus _status = TestStatus.draft;

  // Timeline fields
  DateTime _regStart = DateTime.now().add(const Duration(days: 7));
  DateTime _regEnd = DateTime.now().add(const Duration(days: 21));
  DateTime _testStart = DateTime.now().add(const Duration(days: 22));
  DateTime _testEnd = DateTime.now().add(const Duration(days: 22, hours: 2));
  DateTime _results = DateTime.now().add(const Duration(days: 30));

  @override
  void initState() {
    super.initState();
    // Initialize controllers with editing data or defaults
    _titleController = TextEditingController(
      text: widget.editingTest?.title ?? 'DSA Assessment',
    );
    _durationController = TextEditingController(
      text: widget.editingTest?.duration.toString() ?? '60',
    );
    _questionCountController = TextEditingController(
      text: widget.editingTest?.questions.toString() ?? '15',
    );

    // Load state from editing test
    if (widget.editingTest != null) {
      _difficulty = widget.editingTest!.difficulty;
      _testType = widget.editingTest!.testType;
      _isProctored = widget.editingTest!.isProctored;
      _status = widget.editingTest!.status;
      _regStart = widget.editingTest!.timeline.regStart;
      _regEnd = widget.editingTest!.timeline.regEnd;
      _testStart = widget.editingTest!.timeline.testStart;
      _testEnd = widget.editingTest!.timeline.testEnd;
      _results = widget.editingTest!.timeline.results;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    _questionCountController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(
    BuildContext context,
    DateTime currentDate,
    Function(DateTime) onDateSelected,
  ) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: currentDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != currentDate) {
      setState(() {
        onDateSelected(picked);
      });
    }
  }

  void _saveTest() {
    if (_formKey.currentState!.validate()) {
      final testsController = Provider.of<TestsController>(
        context,
        listen: false,
      );

      final test = Test(
        id: widget.editingTest?.id ?? const Uuid().v4(),
        title: _titleController.text,
        difficulty: _difficulty,
        testType: _testType,
        duration: int.parse(_durationController.text),
        questions: int.parse(_questionCountController.text),
        isProctored: _isProctored,
        timeline: TestTimeline(
          regStart: _regStart,
          regEnd: _regEnd,
          testStart: _testStart,
          testEnd: _testEnd,
          results: _results,
        ),
        environment: 'Online IDE', // Placeholder detail
        languages: ['C++', 'Python'], // Placeholder detail
        hasRestrictions: true, // Placeholder detail
        instructions: [
          'Ensure stable internet',
          'No external resources',
        ], // Placeholder detail
        status: _status,
        candidates: widget.editingTest?.candidates ?? 0,
        postedDate: widget.editingTest?.postedDate ?? DateTime.now(),
      );

      if (widget.editingTest != null) {
        testsController.updateTest(test);
      } else {
        testsController.addTest(test);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: widget.editingTest != null
            ? 'Edit Assessment'
            : 'Create New Assessment',
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- 1. BASIC TEST CONFIGURATION (DSA/APTITUDE) ---
              const Text(
                'Test Configuration',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _titleController,
                labelText: 'Assessment Title',
                hintText: 'e.g., Final Coding Round',
                validator: (v) => v!.isEmpty ? 'Title is required' : null,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  // Test Type (DSA / APTITUDE)
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _testType,
                      decoration: const InputDecoration(labelText: 'Test Type'),
                      items: AppConstants.testTypes
                          .map(
                            (type) => DropdownMenuItem(
                              value: type,
                              child: Text(type),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(() => _testType = value!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Difficulty
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _difficulty,
                      decoration: const InputDecoration(
                        labelText: 'Difficulty',
                      ),
                      items: AppConstants.difficultyLevels
                          .map(
                            (level) => DropdownMenuItem(
                              value: level,
                              child: Text(level),
                            ),
                          )
                          .toList(),
                      onChanged: (value) =>
                          setState(() => _difficulty = value!),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Duration and Questions
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _durationController,
                      labelText: 'Duration (min)',
                      keyboardType: TextInputType.number,
                      validator: (v) => v!.isEmpty ? 'Req' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      controller: _questionCountController,
                      labelText: 'Questions',
                      keyboardType: TextInputType.number,
                      validator: (v) => v!.isEmpty ? 'Req' : null,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Proctored Mode Toggle
              SwitchListTile(
                title: const Text('Proctored Mode'),
                subtitle: Text(
                  _isProctored
                      ? 'Webcam monitoring enabled'
                      : 'Standard online mode',
                ),
                value: _isProctored,
                onChanged: (bool value) => setState(() => _isProctored = value),
                activeColor: AppTheme.secondaryColor,
                tileColor: Theme.of(context).cardColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),

              const SizedBox(height: 32),

              // --- 2. TIMELINE MANAGEMENT ---
              const Text(
                'Timeline Management',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              _DateField(
                label: 'Registration Start',
                date: _regStart,
                onTap: () =>
                    _selectDate(context, _regStart, (date) => _regStart = date),
              ),
              const SizedBox(height: 12),
              _DateField(
                label: 'Registration End',
                date: _regEnd,
                onTap: () =>
                    _selectDate(context, _regEnd, (date) => _regEnd = date),
              ),
              const SizedBox(height: 12),
              _DateField(
                label: 'Test Start',
                date: _testStart,
                onTap: () => _selectDate(
                  context,
                  _testStart,
                  (date) => _testStart = date,
                ),
              ),
              const SizedBox(height: 12),
              _DateField(
                label: 'Test End',
                date: _testEnd,
                onTap: () =>
                    _selectDate(context, _testEnd, (date) => _testEnd = date),
              ),
              const SizedBox(height: 12),
              _DateField(
                label: 'Result Announcement',
                date: _results,
                onTap: () =>
                    _selectDate(context, _results, (date) => _results = date),
              ),

              const SizedBox(height: 40),

              // --- 3. ACTIONS ---
              GradientButton(
                text: widget.editingTest != null
                    ? 'Update Assessment'
                    : 'Publish Assessment',
                onPressed: _saveTest,
                width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  final String label;
  final DateTime date;
  final VoidCallback onTap;

  const _DateField({
    required this.label,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(
            context,
          ).inputDecorationTheme.fillColor, // Theme-aware color
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            Row(
              children: [
                Text(
                  DateFormat('MMM dd, yyyy').format(date),
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.primaryColor,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.calendar_today,
                  size: 18,
                  color: AppTheme.primaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
