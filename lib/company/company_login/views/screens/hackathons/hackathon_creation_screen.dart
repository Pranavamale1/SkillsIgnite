import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../controllers/hackathons_controller.dart';
import '../../../models/hackathon.dart';
import '../../../theme/app_theme.dart';
import '../../widgets/top_app_bar.dart';
import '../../widgets/gradient_button.dart';
import '../../widgets/custom_text_field.dart';
import 'package:intl/intl.dart';

class HackathonCreationScreen extends StatefulWidget {
  final Hackathon? editingHackathon;

  const HackathonCreationScreen({super.key, this.editingHackathon});

  @override
  State<HackathonCreationScreen> createState() => _HackathonCreationScreenState();
}

class _HackathonCreationScreenState extends State<HackathonCreationScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _taglineController;
  late TextEditingController _descriptionController;
  late TextEditingController _firstPrizeController;
  late TextEditingController _secondPrizeController;
  late TextEditingController _thirdPrizeController;
  late TextEditingController _branchController;
  late TextEditingController _yearController;
  late TextEditingController _teamSizeController;
  late TextEditingController _modeController;

  HackathonStatus _status = HackathonStatus.draft;
  List<String> _skills = [];
  List<String> _rules = [];
  List<String> _judgingCriteria = [];

  final TextEditingController _skillInputController = TextEditingController();
  final TextEditingController _ruleController = TextEditingController();
  final TextEditingController _criteriaController = TextEditingController();

  DateTime _regStart = DateTime.now().add(const Duration(days: 7));
  DateTime _regEnd = DateTime.now().add(const Duration(days: 21));
  DateTime _subStart = DateTime.now().add(const Duration(days: 22));
  DateTime _subEnd = DateTime.now().add(const Duration(days: 36));
  DateTime _judgStart = DateTime.now().add(const Duration(days: 37));
  DateTime _results = DateTime.now().add(const Duration(days: 45));

  @override
  void initState() {
    super.initState();
    final editingHackathon = widget.editingHackathon;

    _titleController = TextEditingController(text: editingHackathon?.title ?? '');
    _taglineController = TextEditingController(text: editingHackathon?.tagline ?? '');
    _descriptionController = TextEditingController(text: editingHackathon?.description ?? '');
    _firstPrizeController = TextEditingController(text: editingHackathon?.prizes.first ?? '');
    _secondPrizeController = TextEditingController(text: editingHackathon?.prizes.second ?? '');
    _thirdPrizeController = TextEditingController(text: editingHackathon?.prizes.third ?? '');
    _branchController = TextEditingController(text: editingHackathon?.branch ?? '');
    _yearController = TextEditingController(text: editingHackathon?.year ?? '');
    _teamSizeController = TextEditingController(text: editingHackathon?.teamSize.toString() ?? '');
    _modeController = TextEditingController(text: editingHackathon?.mode ?? 'Offline');

    if (editingHackathon != null) {
      _status = editingHackathon.status;
      _skills = List.from(editingHackathon.skills);
      _rules = List.from(editingHackathon.rules);
      _judgingCriteria = List.from(editingHackathon.judgingCriteria);
      _regStart = editingHackathon.timeline.regStart;
      _regEnd = editingHackathon.timeline.regEnd;
      _subStart = editingHackathon.timeline.subStart;
      _subEnd = editingHackathon.timeline.subEnd;
      _judgStart = editingHackathon.timeline.judgStart;
      _results = editingHackathon.timeline.results;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _taglineController.dispose();
    _descriptionController.dispose();
    _firstPrizeController.dispose();
    _secondPrizeController.dispose();
    _thirdPrizeController.dispose();
    _branchController.dispose();
    _yearController.dispose();
    _teamSizeController.dispose();
    _modeController.dispose();
    _skillInputController.dispose();
    _ruleController.dispose();
    _criteriaController.dispose();
    super.dispose();
  }

  void _addSkillsFromInput() {
    final input = _skillInputController.text.trim();
    if (input.isEmpty) return;
    final skills = input.split(RegExp(r'[,\s]+')).map((s) => s.trim()).where((s) => s.isNotEmpty).toSet();
    setState(() {
      _skills.addAll(skills.where((s) => !_skills.contains(s)));
      _skillInputController.clear();
    });
  }

  void _removeSkill(String skill) => setState(() => _skills.remove(skill));
  void _addRule() {
    final rule = _ruleController.text.trim();
    if (rule.isNotEmpty && !_rules.contains(rule)) {
      setState(() {
        _rules.add(rule);
        _ruleController.clear();
      });
    }
  }

  void _removeRule(String rule) => setState(() => _rules.remove(rule));
  void _addCriteria() {
    final criteria = _criteriaController.text.trim();
    if (criteria.isNotEmpty && !_judgingCriteria.contains(criteria)) {
      setState(() {
        _judgingCriteria.add(criteria);
        _criteriaController.clear();
      });
    }
  }

  void _removeCriteria(String criteria) => setState(() => _judgingCriteria.remove(criteria));

  void _saveHackathon() async {
    if (!_formKey.currentState!.validate()) return;

    final controller = Provider.of<HackathonsController>(context, listen: false);
    final prizes = HackathonPrizes(
      first: _firstPrizeController.text.trim(),
      second: _secondPrizeController.text.trim(),
      third: _thirdPrizeController.text.trim(),
    );

    final hackathon = Hackathon(
      id: widget.editingHackathon?.id ?? const Uuid().v4(),
      title: _titleController.text.trim(),
      tagline: _taglineController.text.trim(),
      description: _descriptionController.text.trim(),
      prizes: prizes,
      timeline: HackathonTimeline(
        regStart: _regStart,
        regEnd: _regEnd,
        subStart: _subStart,
        subEnd: _subEnd,
        judgStart: _judgStart,
        results: _results,
      ),
      mode: _modeController.text.trim(),
      branch: _branchController.text.trim(),
      year: _yearController.text.trim(),
      skills: _skills,
      teamSize: int.tryParse(_teamSizeController.text) ?? 1,
      rules: _rules,
      judgingCriteria: _judgingCriteria,
      status: _status,
      participants: widget.editingHackathon?.participants ?? 0,
      postedDate: widget.editingHackathon?.postedDate ?? DateTime.now(),
      participantIds: widget.editingHackathon?.participantIds ?? [],
    );

    try {
      if (widget.editingHackathon != null) {
        await controller.updateHackathon(hackathon);
      } else {
        await controller.addHackathon(hackathon);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<void> _selectDate(DateTime current, Function(DateTime) onSelect) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: current,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: AppTheme.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Colors.black87,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != current) {
      setState(() => onSelect(picked));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: TopAppBar(
        centerTitle: true,
        title: widget.editingHackathon != null ? 'Edit Hackathon' : 'Create Hackathon',
        onBackPressed: () => Navigator.pop(context),
        backgroundColor: AppTheme.primaryColor,
        titleColor: Colors.white,
        iconColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === BASIC INFO ===
              _buildSection(
                icon: LucideIcons.fileText,
                title: "Basic Information",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _enhancedTextField(_titleController, "Title", "e.g. AI Innovation Challenge 2025", required: true),
                      const SizedBox(height: 16),
                      _enhancedTextField(_taglineController, "Tagline", "Short & catchy tagline", required: true),
                      const SizedBox(height: 16),
                      _enhancedTextField(_descriptionController, "Description", "Describe your hackathon in detail...", maxLines: 5, required: true),
                    ],
                  ),
                ),
              ),

              // === PRIZE POOL ===
              _buildSection(
                icon: LucideIcons.trophy,
                title: "Prize Pool",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _prizeField("1st Prize", _firstPrizeController, "₹1,00,000", required: true),
                      _prizeField("2nd Prize", _secondPrizeController, "₹50,000"),
                      _prizeField("3rd Prize", _thirdPrizeController, "₹25,000"),
                    ],
                  ),
                ),
              ),

              // === TIMELINE ===
              _buildSection(
                icon: LucideIcons.calendar,
                title: "Timeline",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _dateTile("Registration Start", _regStart, () => _selectDate(_regStart, (d) => _regStart = d)),
                      _dateTile("Registration End", _regEnd, () => _selectDate(_regEnd, (d) => _regEnd = d)),
                      _dateTile("Submission Start", _subStart, () => _selectDate(_subStart, (d) => _subStart = d)),
                      _dateTile("Submission End", _subEnd, () => _selectDate(_subEnd, (d) => _subEnd = d)),
                      _dateTile("Judging Start", _judgStart, () => _selectDate(_judgStart, (d) => _judgStart = d)),
                      _dateTile("Results Announcement", _results, () => _selectDate(_results, (d) => _results = d)),
                    ],
                  ),
                ),
              ),

              // === SKILLS ===
              _buildSection(
                icon: LucideIcons.code,
                title: "Required Skills",
                child: _buildRichCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: _skillInputController,
                              hintText: "Python, ML, AWS...",
                              labelText: "Add Skills (comma/space separated)",
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: _addSkillsFromInput,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.secondaryColor,
                              shape: const CircleBorder(),
                              padding: const EdgeInsets.all(14),
                            ),
                            child: const Icon(Icons.add, color: Colors.white, size: 20),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _skills.isEmpty
                          ? Text("No skills added yet", style: TextStyle(color: AppTheme.mutedForeground, fontStyle: FontStyle.italic))
                          : Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: _skills.map((s) => Chip(
                                label: Text(s, style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.w600)),
                                backgroundColor: AppTheme.primaryColor.withOpacity(0.12),
                                deleteIcon: Icon(Icons.close, size: 18, color: AppTheme.primaryColor),
                                onDeleted: () => _removeSkill(s),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              )).toList(),
                            ),
                    ],
                  ),
                ),
              ),

              // === RULES ===
              _buildSection(
                icon: LucideIcons.shield,
                title: "Rules",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _addItemField(_ruleController, "Add a new rule", _addRule),
                      ..._rules.map((r) => _removableItem(r, () => _removeRule(r))),
                    ],
                  ),
                ),
              ),

              // === JUDGING CRITERIA ===
              _buildSection(
                icon: LucideIcons.star,
                title: "Judging Criteria",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _addItemField(_criteriaController, "Add judging criteria", _addCriteria),
                      ..._judgingCriteria.map((c) => _removableItem(c, () => _removeCriteria(c))),
                    ],
                  ),
                ),
              ),

              // === ELIGIBILITY & MODE ===
              _buildSection(
                icon: LucideIcons.users,
                title: "Eligibility & Mode",
                child: _buildRichCard(
                  child: Column(
                    children: [
                      _enhancedTextField(_modeController, "Mode", "Online / Offline", required: true),
                      const SizedBox(height: 16),
                      _enhancedTextField(_teamSizeController, "Team Size", "e.g. 4", keyboardType: TextInputType.number, required: true),
                      const SizedBox(height: 16),
                      _enhancedTextField(_branchController, "Eligible Branches", "CSE, IT, ECE..."),
                      const SizedBox(height: 16),
                      _enhancedTextField(_yearController, "Eligible Years", "1st, 2nd, 3rd, 4th"),
                    ],
                  ),
                ),
              ),

              // === STATUS ===
              _buildSection(
                icon: LucideIcons.flag,
                title: "Status",
                child: _buildRichCard(
                  child: DropdownButtonFormField<HackathonStatus>(
                    value: _status,
                    decoration: InputDecoration(
                      labelText: "Hackathon Status",
                      filled: true,
                      fillColor: AppTheme.mutedColor.withOpacity(0.3),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: AppTheme.primaryColor.withOpacity(0.2))),
                    ),
                    items: HackathonStatus.values.map((s) => DropdownMenuItem(value: s, child: Text(s.name.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.w600)))).toList(),
                    onChanged: (v) => setState(() => _status = v!),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // === SAVE BUTTON ===
              GradientButton(
                text: widget.editingHackathon != null ? "Update Hackathon" : "Create Hackathon",
                onPressed: _saveHackathon,
                width: double.infinity,
                height: 56,
                colors: [AppTheme.primaryColor, AppTheme.primaryColor.withOpacity(0.9)],
                textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Enhanced Section with Icon
  Widget _buildSection({required IconData icon, required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 22, color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            Text(title, style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
          ],
        ),
        const SizedBox(height: 14),
        child,
        const SizedBox(height: 28),
      ],
    );
  }

  // Rich Card with Deep Shadow + Gradient Border
  Widget _buildRichCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppTheme.primaryColor.withOpacity(0.15), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: AppTheme.primaryColor.withOpacity(0.12),
            blurRadius: 20,
            offset: const Offset(0, 8),
            spreadRadius: 2,
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  // Enhanced Text Field
  Widget _enhancedTextField(TextEditingController controller, String label, String hint, {int maxLines = 1, TextInputType? keyboardType, bool required = false}) {
    return CustomTextField(
      controller: controller,
      labelText: label,
      hintText: hint,
      maxLines: maxLines,
      keyboardType: keyboardType,
      validator: required ? (v) => v!.trim().isEmpty ? "This field is required" : null : null,
    );
  }

  // Prize Field with Trophy Icon
  Widget _prizeField(String label, TextEditingController controller, String hint, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(LucideIcons.award, size: 20, color: AppTheme.primaryColor.withOpacity(0.7)),
          const SizedBox(width: 12),
          Expanded(
            child: _enhancedTextField(controller, label, hint, required: required),
          ),
        ],
      ),
    );
  }

  // Date Tile with Calendar Icon
  Widget _dateTile(String label, DateTime date, VoidCallback onTap) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(LucideIcons.calendar, size: 22, color: AppTheme.primaryColor),
      title: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
      subtitle: Text(
        DateFormat('EEEE, MMM dd, yyyy').format(date),
        style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.w600),
      ),
      onTap: onTap,
    );
  }

  // Add Item Field
  Widget _addItemField(TextEditingController controller, String hint, VoidCallback onAdd) {
    return Row(
      children: [
        Expanded(child: CustomTextField(controller: controller, hintText: hint)),
        const SizedBox(width: 10),
        ElevatedButton(
          onPressed: onAdd,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppTheme.secondaryColor,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(14),
          ),
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ],
    );
  }

  // Removable List Item
  Widget _removableItem(String text, VoidCallback onRemove) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: const Icon(Icons.circle, size: 8, color: AppTheme.primaryColor),
      title: Text(" $text", style: const TextStyle(fontSize: 15)),
      trailing: IconButton(icon: Icon(Icons.close, size: 20, color: Colors.grey[600]), onPressed: onRemove),
    );
  }
}