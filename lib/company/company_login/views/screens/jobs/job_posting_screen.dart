import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../controllers/jobs_controller.dart';
import '../../../models/job.dart';
import '../../../theme/app_theme.dart'; // Used for AppTheme.mutedColor
import '../../widgets/top_app_bar.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/custom_text_field.dart'; 

// --- Theme Colors from JobsListScreen ---
const Color _newPrimaryDarkBlue = Color(0xFF163968); 
const Color _adminAccentColor = Color(0xFF6366F1); // Used for secondary button/gradient color

class JobPostingScreen extends StatefulWidget {
  final Job? editingJob;

  const JobPostingScreen({super.key, this.editingJob} );

  @override
  State<JobPostingScreen> createState() => _JobPostingScreenState();
}

class _JobPostingScreenState extends State<JobPostingScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _collegeController;
  late TextEditingController _branchController;
  late TextEditingController _yearController;
  late TextEditingController _cgpaController;
  late TextEditingController _minSalaryController;
  late TextEditingController _maxSalaryController;
  late TextEditingController _durationController;

  String _workType = 'Hybrid';
  String _experienceLevel = 'Fresher (0-1 years)';
  JobStatus _status = JobStatus.draft;
  List<String> _skills = [];

  // Controller for the Skill Autocomplete/Input Field
  final TextEditingController _skillInputController = TextEditingController();

  // Mock data for skill suggestions
  final List<String> _skillSuggestions = [
    'Python',
    'Java',
    'Flutter',
    'Dart',
    'React',
    'Node.js',
    'AWS',
    'Azure',
    'SQL',
    'MongoDB',
    'System Design',
    'Git',
    'Agile',
  ];

  @override
  void initState() {
    super.initState();
    // Initialize controllers with editing data or defaults
    _titleController = TextEditingController(
      text: widget.editingJob?.title ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.editingJob?.description ?? '',
    );
    _collegeController = TextEditingController(
      text: widget.editingJob?.college ?? '',
    );
    _branchController = TextEditingController(
      text: widget.editingJob?.branch ?? '',
    );
    _yearController = TextEditingController(
      text: widget.editingJob?.year ?? '',
    );
    _cgpaController = TextEditingController(
      text: widget.editingJob?.cgpa.toString() ?? '',
    );
    _minSalaryController = TextEditingController(
      text: widget.editingJob?.minSalary ?? '',
    );
    _maxSalaryController = TextEditingController(
      text: widget.editingJob?.maxSalary ?? '',
    );
    _durationController = TextEditingController(
      text: widget.editingJob?.duration.toString() ?? '',
    );

    // Load state from editing job
    if (widget.editingJob != null) {
      _workType = widget.editingJob!.workType;
      _experienceLevel = widget.editingJob!.experienceLevel;
      _status = widget.editingJob!.status;
      _skills = List.from(widget.editingJob!.skills);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _collegeController.dispose();
    _branchController.dispose();
    _yearController.dispose();
    _cgpaController.dispose();
    _minSalaryController.dispose();
    _maxSalaryController.dispose();
    _durationController.dispose();
    _skillInputController.dispose();
    super.dispose();
  }

  // Logic to handle multi-skill input (comma/space separated)
  void _addSkillsFromInput() {
    final rawInput = _skillInputController.text.trim();
    if (rawInput.isNotEmpty) {
      final newSkills =
          rawInput
              .split(RegExp(r'[,\s]+')) // Split by comma or space
              .map((s) => s.trim())
              .where((s) => s.isNotEmpty && !_skills.contains(s))
              .toList();

      if (newSkills.isNotEmpty) {
        setState(() {
          _skills.addAll(newSkills);
          _skillInputController.clear();
        });
      }
    }
  }

  void _removeSkill(int index) {
    setState(() {
      _skills.removeAt(index);
    });
  }

  void _saveJob() async {
    if (_formKey.currentState!.validate()) {
      final jobsController = Provider.of<JobsController>(
        context,
        listen: false,
      );

      final job = Job(
        id: widget.editingJob?.id ?? const Uuid().v4(),
        title: _titleController.text,
        workType: _workType,
        experienceLevel: _experienceLevel,
        description: _descriptionController.text,
        college: _collegeController.text,
        branch: _branchController.text,
        year: _yearController.text,
        cgpa: double.parse(_cgpaController.text),
        skills: _skills,
        minSalary: _minSalaryController.text,
        maxSalary: _maxSalaryController.text,
        duration: int.parse(_durationController.text),
        status: _status,
        applicants: widget.editingJob?.applicants ?? 0,
        postedDate: widget.editingJob?.postedDate ?? DateTime.now(),
      );

      try {
        if (widget.editingJob != null) {
          await jobsController.updateJob(job);
        } else {
          // This call must ensure notifyListeners() is called *after* Firebase update
          await jobsController.addJob(job); 
        }

        // Pop the current screen after successful save and list update
        Navigator.pop(context); 
      } catch (error) {
        // Log the error and show a user-friendly message
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to save job: $error')));
      }
    }
  }

  // Helper function to provide skill suggestions based on input
  Iterable<String> _getSkillSuggestions(String pattern) {
    if (pattern.isEmpty) return const Iterable<String>.empty();
    return _skillSuggestions.where(
      (skill) => skill.toLowerCase().startsWith(pattern.toLowerCase()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 1. AppBar Theme Change
      appBar: AppBar(
        backgroundColor: _newPrimaryDarkBlue, // Applied dark color
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), 
        title: Text(
          widget.editingJob != null ? 'Edit Job' : 'Post New Job',
          style: const TextStyle(color: Colors.white), // White title text
        ),
        automaticallyImplyLeading: true, 
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Basic Information',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Assuming CustomTextField uses AppTheme's InputDecorationTheme for styling
              CustomTextField(
                controller: _titleController,
                labelText: 'Job Title',
                hintText: 'e.g., Software Engineer',
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter job title' : null,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _descriptionController,
                labelText: 'Description',
                hintText: 'Describe the role...',
                maxLines: 4,
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter description' : null,
              ),
              const SizedBox(height: 16),

              // 2. Dropdown Field Theme Change (Work Type)
              DropdownButtonFormField<String>(
                value: _workType,
                decoration: InputDecoration(
                  labelText: 'Work Type',
                  filled: true,
                  fillColor: AppTheme.mutedColor, // Use AppTheme color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: ['Hybrid', 'Remote', 'On-site'].map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  setState(() => _workType = value!);
                },
              ),
              const SizedBox(height: 16),

              // 2. Dropdown Field Theme Change (Experience Level)
              DropdownButtonFormField<String>(
                value: _experienceLevel,
                decoration: InputDecoration(
                  labelText: 'Experience Level',
                  filled: true,
                  fillColor: AppTheme.mutedColor, // Use AppTheme color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: [
                  'Fresher (0-1 years)',
                  'Junior (1-3 years)',
                  'Mid-Level (3-5 years)',
                  'Senior (5+ years)',
                ].map((level) {
                  return DropdownMenuItem(value: level, child: Text(level));
                }).toList(),
                onChanged: (value) {
                  setState(() => _experienceLevel = value!);
                },
              ),

              const SizedBox(height: 32),
              const Text(
                'Skills Required',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              // Skill Autocomplete/Input Section
              Autocomplete<String>(
                optionsViewBuilder: (context, onSelected, options) {
                  return Align(
                    alignment: Alignment.topLeft,
                    child: Material(
                      elevation: 4.0,
                      borderRadius: BorderRadius.circular(12),
                      child: SizedBox(
                        height: 200.0,
                        child: ListView.builder(
                          padding: const EdgeInsets.all(8.0),
                          itemCount: options.length,
                          itemBuilder: (BuildContext context, int index) {
                            final String option = options.elementAt(index);
                            return GestureDetector(
                              onTap: () {
                                onSelected(option);
                              },
                              child: ListTile(title: Text(option)),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
                fieldViewBuilder: (
                  context,
                  textEditingController,
                  focusNode,
                  onFieldSubmitted,
                ) {
                  // We replace the standard Autocomplete field with a themed CustomTextField
                  return CustomTextField(
                    controller: textEditingController,
                    focusNode: focusNode,
                    labelText: 'Add Skill',
                    hintText: 'Type and press Enter or Add (e.g., Python, AWS, React)',
                    prefixIcon: const Icon(LucideIcons.zap),
                    onFieldSubmitted: (_) => _addSkillsFromInput(), // Use local add skills logic
                    onChanged: (value) {
                      // Manually check for commas to auto-add skills immediately
                      if (value.endsWith(',')) {
                        textEditingController.text = value.substring(
                          0,
                          value.length - 1,
                        );
                        _skillInputController.text = textEditingController.text;
                        _addSkillsFromInput();
                      }
                      // Ensure the main controller reflects the latest text for manual add button
                      _skillInputController.text = textEditingController.text;
                    },
                  );
                },
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty ||
                      textEditingValue.text.endsWith(',')) {
                    return const Iterable<String>.empty();
                  }
                  return _getSkillSuggestions(textEditingValue.text);
                },
                onSelected: (String selection) {
                  // When a suggestion is selected, add it to the list immediately
                  _skillInputController.text = selection;
                  _addSkillsFromInput();
                },
              ),
              const SizedBox(height: 12),

              // 3. Manual Add Button Theme Change
              Align(
                alignment: Alignment.centerLeft,
                child: ElevatedButton.icon(
                  onPressed: _addSkillsFromInput,
                  icon: const Icon(LucideIcons.plus, size: 18),
                  label: const Text('Add Skill(s)'),
                  style: ElevatedButton.styleFrom(
                    // 🔥 EDITED: Changed background to the requested solid dark blue color
                    backgroundColor: _newPrimaryDarkBlue, 
                    foregroundColor: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 4. Skill Chips Theme Change
              if (_skills.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      _skills.asMap().entries.map((entry) {
                        return Chip(
                          label: Text(entry.value),
                          onDeleted: () => _removeSkill(entry.key),
                          deleteIcon: const Icon(Icons.close, size: 18),
                          // Use theme color for chips
                          backgroundColor: _newPrimaryDarkBlue.withOpacity(
                            0.1,
                          ),
                          labelStyle: TextStyle(
                            color: _newPrimaryDarkBlue,
                            fontWeight: FontWeight.w500,
                          ),
                          deleteButtonTooltipMessage: 'Remove skill',
                        );
                      }).toList(),
                ),

              const SizedBox(height: 32),
              const Text(
                'Salary & Duration',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _minSalaryController,
                      labelText: 'Min Salary',
                      hintText: '800000',
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                          (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      controller: _maxSalaryController,
                      labelText: 'Max Salary',
                      hintText: '1200000',
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                          (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _durationController,
                labelText: 'Application Duration (days)',
                hintText: '30',
                keyboardType: TextInputType.number,
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter duration' : null,
              ),

              const SizedBox(height: 32),
              const Text(
                'Eligibility Criteria',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _collegeController,
                labelText: 'College',
                hintText: 'e.g., IIT Delhi, NIT Trichy (comma-separated)',
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter college' : null,
              ),
              const SizedBox(height: 16),

              CustomTextField(
                controller: _branchController,
                labelText: 'Branch',
                hintText: 'e.g., Computer Science, Electrical (comma-separated)',
                validator: (value) =>
                    (value == null || value.isEmpty) ? 'Please enter branch' : null,
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      controller: _yearController,
                      labelText: 'Year',
                      hintText: '2025',
                      validator: (value) =>
                          (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomTextField(
                      controller: _cgpaController,
                      labelText: 'Min CGPA',
                      hintText: '7.5',
                      keyboardType: TextInputType.number,
                      validator: (value) =>
                          (value == null || value.isEmpty) ? 'Required' : null,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),
              const Text(
                'Status',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16),

              // 5. Status Dropdown Theme Change
              DropdownButtonFormField<JobStatus>(
                value: _status,
                decoration: InputDecoration(
                  labelText: 'Job Status',
                  filled: true,
                  fillColor: AppTheme.mutedColor, // Use AppTheme color
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: JobStatus.values
                    .map(
                      (status) => DropdownMenuItem(
                        value: status,
                        child: Text(
                          status.toString().split('.').last.toUpperCase(),
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _status = value);
                  }
                },
              ),

              const SizedBox(height: 32),

              // 6. Primary Action Button Theme Change (GradientButton)
              GradientButton(
                text: widget.editingJob != null ? 'Update Job' : 'Post Job',
                onPressed: _saveJob,
                width: double.infinity,
                // Explicitly pass the new dark blue and accent color for the gradient
                colors: const [_newPrimaryDarkBlue, _adminAccentColor], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold), 
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
