// import 'package:flutter/material.dart';
// import 'package:uuid/uuid.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../../controllers/freelancing_controller.dart';
// import '../../../models/freelance_opportunity.dart';
// import '../../../theme/app_theme.dart';
// import '../../widgets/top_app_bar.dart';
// import '../../widgets/gradient_button.dart';
// import '../../widgets/custom_text_field.dart';
// import 'package:lucide_icons/lucide_icons.dart';

// class FreelancingCreationScreen extends StatefulWidget {
//   final FreelanceOpportunity? editingOpportunity;

//   const FreelancingCreationScreen({super.key, this.editingOpportunity});

//   @override
//   State<FreelancingCreationScreen> createState() =>
//       _FreelancingCreationScreenState();
// }

// class _FreelancingCreationScreenState extends State<FreelancingCreationScreen> {
//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _companyNameController;
//   late TextEditingController _companyEmailController;
//   late TextEditingController _titleController;
//   late TextEditingController _descriptionController;
//   late TextEditingController _categoryController;
//   late TextEditingController _hoursPerWeekController;
//   late TextEditingController _paymentAmountController;
//   late TextEditingController _openingsController;
//   late TextEditingController _educationController;
//   late TextEditingController _locationController;
//   late TextEditingController _experienceController;

//   String _workType = 'Remote';
//   String _employmentType = 'Contract';
//   String _paymentType = 'Fixed';
//   String _paymentMode = 'Bank Transfer';
//   FreelanceStatus _status = FreelanceStatus.draft;

//   List<String> _skills = [];
//   List<String> _documents = [];
//   List<String> _screeningQuestions = [];

//   final TextEditingController _skillController = TextEditingController();
//   final TextEditingController _documentController = TextEditingController();
//   final TextEditingController _questionController = TextEditingController();

//   DateTime _startDate = DateTime.now().add(const Duration(days: 7));
//   DateTime _endDate = DateTime.now().add(const Duration(days: 90));
//   DateTime _lastDate = DateTime.now().add(const Duration(days: 14));

//   bool _isSaving = false;

//   @override
//   void initState() {
//     super.initState();
//     _initializeControllers();
//   }

//   void _initializeControllers() {
//     final opp = widget.editingOpportunity;

//     _companyNameController = TextEditingController(
//       text: opp?.companyInfo.name ?? '',
//     );
//     _companyEmailController = TextEditingController(
//       text: opp?.companyInfo.email ?? '',
//     );
//     _titleController = TextEditingController(text: opp?.title ?? '');
//     _descriptionController = TextEditingController(
//       text: opp?.description ?? '',
//     );
//     _categoryController = TextEditingController(text: opp?.category ?? '');
//     _hoursPerWeekController = TextEditingController(
//       text: opp?.timeline.hoursPerWeek.toString() ?? '',
//     );
//     _paymentAmountController = TextEditingController(
//       text: opp?.payment.amount ?? '',
//     );
//     _openingsController = TextEditingController(
//       text: opp?.applicationSettings.openings.toString() ?? '',
//     );
//     _educationController = TextEditingController(
//       text: opp?.eligibility.education ?? '',
//     );
//     _locationController = TextEditingController(
//       text: opp?.eligibility.location ?? '',
//     );
//     _experienceController = TextEditingController(
//       text: opp?.eligibility.experience ?? '',
//     );

//     if (opp != null) {
//       _workType = opp.workType;
//       _employmentType = opp.employmentType;
//       _paymentType = opp.payment.type;
//       _paymentMode = opp.payment.mode;
//       _status = opp.status;
//       _skills = List.from(opp.skills);
//       _documents = List.from(opp.applicationSettings.documents);
//       _screeningQuestions = List.from(
//         opp.applicationSettings.screeningQuestions,
//       );
//       _startDate = opp.timeline.startDate;
//       _endDate = opp.timeline.endDate;
//       _lastDate = opp.applicationSettings.lastDate;
//     }
//   }

//   @override
//   void dispose() {
//     _companyNameController.dispose();
//     _companyEmailController.dispose();
//     _titleController.dispose();
//     _descriptionController.dispose();
//     _categoryController.dispose();
//     _hoursPerWeekController.dispose();
//     _paymentAmountController.dispose();
//     _openingsController.dispose();
//     _educationController.dispose();
//     _locationController.dispose();
//     _experienceController.dispose();
//     _skillController.dispose();
//     _documentController.dispose();
//     _questionController.dispose();
//     super.dispose();
//   }

//   Future<void> _saveOpportunity() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => _isSaving = true);

//     final controller = Provider.of<FreelancingController>(
//       context,
//       listen: false,
//     );
//     final firestore = FirebaseFirestore.instance;
//     final collection = firestore.collection('freelance_opportunities');

//     final opportunity = FreelanceOpportunity(
//       id: widget.editingOpportunity?.id ?? const Uuid().v4(),
//       companyInfo: CompanyInfo(
//         logo: '',
//         name: _companyNameController.text.trim(),
//         email: _companyEmailController.text.trim(),
//       ),
//       title: _titleController.text.trim(),
//       description: _descriptionController.text.trim(),
//       skills: _skills,
//       category: _categoryController.text.trim(),
//       workType: _workType,
//       employmentType: _employmentType,
//       timeline: Timeline(
//         startDate: _startDate,
//         endDate: _endDate,
//         hoursPerWeek: int.tryParse(_hoursPerWeekController.text) ?? 0,
//       ),
//       payment: Payment(
//         type: _paymentType,
//         amount: _paymentAmountController.text.trim(),
//         mode: _paymentMode,
//       ),
//       eligibility: Eligibility(
//         education: _educationController.text.trim(),
//         location: _locationController.text.trim(),
//         experience: _experienceController.text.trim(),
//       ),
//       applicationSettings: ApplicationSettings(
//         openings: int.tryParse(_openingsController.text) ?? 1,
//         lastDate: _lastDate,
//         documents: _documents,
//         screeningQuestions: _screeningQuestions,
//       ),
//       status: _status,
//       applicants: widget.editingOpportunity?.applicants ?? 0,
//       postedDate: widget.editingOpportunity?.postedDate ?? DateTime.now(),
//     );

//     try {
//       final docRef = collection.doc(opportunity.id);

//       await docRef.set(opportunity.toJson(), SetOptions(merge: true));

//       // Update local provider
//       if (widget.editingOpportunity != null) {
//         controller.updateOpportunity(opportunity);
//       } else {
//         controller.addOpportunity(opportunity);
//       }

//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(
//               widget.editingOpportunity != null ? 'Updated!' : 'Posted!',
//             ),
//             backgroundColor: Colors.green,
//           ),
//         );
//         Navigator.pop(context);
//       }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
//         );
//       }
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }

//   Future<void> _selectDate(
//     BuildContext context,
//     DateTime current,
//     Function(DateTime) onSelect,
//   ) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: current,
//       firstDate: DateTime.now(),
//       lastDate: DateTime.now().add(const Duration(days: 365)),
//       builder:
//           (context, child) => Theme(
//             data: Theme.of(context).copyWith(
//               colorScheme: const ColorScheme.light(
//                 primary: AppTheme.primaryColor,
//               ),
//             ),
//             child: child!,
//           ),
//     );
//     if (picked != null && picked != current) {
//       setState(() => onSelect(picked));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppTheme.backgroundColor,
//       appBar: TopAppBar(
//         centerTitle: true,
//         title:
//             widget.editingOpportunity != null
//                 ? 'Edit Opportunity'
//                 : 'Post Opportunity',
//         onBackPressed: () => Navigator.pop(context),
//         backgroundColor: const Color.fromARGB(255, 21, 58, 105),
//         titleColor: Colors.white,
//         iconColor: Colors.white,
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               _buildSection(
//                 icon: LucideIcons.building,
//                 title: "Company Information",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _field(
//                         _companyNameController,
//                         "Company Name",
//                         required: true,
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _companyEmailController,
//                         "Company Email",
//                         keyboardType: TextInputType.emailAddress,
//                         required: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.briefcase,
//                 title: "Opportunity Details",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _field(
//                         _titleController,
//                         "Job Title",
//                         hint: "e.g. Full Stack Developer",
//                         required: true,
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _categoryController,
//                         "Category",
//                         hint: "e.g. Web Development",
//                         required: true,
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _descriptionController,
//                         "Description",
//                         maxLines: 5,
//                         required: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.settings,
//                 title: "Work Configuration",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _dropdown("Work Type", _workType, [
//                         'Remote',
//                         'Hybrid',
//                         'On-site',
//                       ], (v) => _workType = v!),
//                       const SizedBox(height: 16),
//                       _dropdown(
//                         "Employment Type",
//                         _employmentType,
//                         ['Contract', 'Part-time', 'Full-time', 'Freelance'],
//                         (v) => _employmentType = v!,
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _hoursPerWeekController,
//                         "Hours per Week",
//                         keyboardType: TextInputType.number,
//                         required: true,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.dollarSign,
//                 title: "Payment Details",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           Expanded(
//                             child: _dropdown("Payment Type", _paymentType, [
//                               'Fixed',
//                               'Hourly',
//                               'Monthly',
//                             ], (v) => _paymentType = v!),
//                           ),
//                           const SizedBox(width: 12),
//                           Expanded(
//                             child: _field(
//                               _paymentAmountController,
//                               "Amount",
//                               hint: "₹50,000",
//                               required: true,
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 16),
//                       _dropdown("Payment Mode", _paymentMode, [
//                         'Bank Transfer',
//                         'UPI',
//                         'PayPal',
//                         'Cryptocurrency',
//                       ], (v) => _paymentMode = v!),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.calendar,
//                 title: "Timeline",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _dateField(
//                         "Project Start Date",
//                         _startDate,
//                         () => _selectDate(
//                           context,
//                           _startDate,
//                           (d) => _startDate = d,
//                         ),
//                       ),
//                       const SizedBox(height: 12),
//                       _dateField(
//                         "Project End Date",
//                         _endDate,
//                         () =>
//                             _selectDate(context, _endDate, (d) => _endDate = d),
//                       ),
//                       const SizedBox(height: 12),
//                       _dateField(
//                         "Application Deadline",
//                         _lastDate,
//                         () => _selectDate(
//                           context,
//                           _lastDate,
//                           (d) => _lastDate = d,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.code,
//                 title: "Skills Required",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _addChipField(_skillController, "Add skill", _skills, () {
//                         if (_skillController.text.trim().isNotEmpty) {
//                           setState(() {
//                             _skills.add(_skillController.text.trim());
//                             _skillController.clear();
//                           });
//                         }
//                       }),
//                       const SizedBox(height: 12),
//                       _chipList(
//                         _skills,
//                         (i) => setState(() => _skills.removeAt(i)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.graduationCap,
//                 title: "Eligibility",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _field(
//                         _educationController,
//                         "Education",
//                         hint: "e.g. Bachelor's",
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _locationController,
//                         "Location Preference",
//                         hint: "e.g. India",
//                       ),
//                       const SizedBox(height: 16),
//                       _field(
//                         _experienceController,
//                         "Experience",
//                         hint: "e.g. 2+ years",
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.fileText,
//                 title: "Application Settings",
//                 child: _buildCard(
//                   child: Column(
//                     children: [
//                       _field(
//                         _openingsController,
//                         "Number of Openings",
//                         keyboardType: TextInputType.number,
//                         required: true,
//                       ),
//                       const SizedBox(height: 20),
//                       const Text(
//                         "Required Documents",
//                         style: TextStyle(fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 12),
//                       _addChipField(
//                         _documentController,
//                         "Add document",
//                         _documents,
//                         () {
//                           if (_documentController.text.trim().isNotEmpty) {
//                             setState(() {
//                               _documents.add(_documentController.text.trim());
//                               _documentController.clear();
//                             });
//                           }
//                         },
//                       ),
//                       const SizedBox(height: 12),
//                       _chipList(
//                         _documents,
//                         (i) => setState(() => _documents.removeAt(i)),
//                       ),
//                       const SizedBox(height: 20),
//                       const Text(
//                         "Screening Questions",
//                         style: TextStyle(fontWeight: FontWeight.w600),
//                       ),
//                       const SizedBox(height: 12),
//                       _addChipField(
//                         _questionController,
//                         "Add question",
//                         _screeningQuestions,
//                         () {
//                           if (_questionController.text.trim().isNotEmpty) {
//                             setState(() {
//                               _screeningQuestions.add(
//                                 _questionController.text.trim(),
//                               );
//                               _questionController.clear();
//                             });
//                           }
//                         },
//                       ),
//                       const SizedBox(height: 12),
//                       _removableList(
//                         _screeningQuestions,
//                         (i) => setState(() => _screeningQuestions.removeAt(i)),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),

//               _buildSection(
//                 icon: LucideIcons.flag,
//                 title: "Status",
//                 child: _buildCard(
//                   child: DropdownButtonFormField<FreelanceStatus>(
//                     value: _status,
//                     decoration: _dropdownDecoration("Opportunity Status"),
//                     items:
//                         FreelanceStatus.values
//                             .map(
//                               (s) => DropdownMenuItem(
//                                 value: s,
//                                 child: Text(s.name.toUpperCase()),
//                               ),
//                             )
//                             .toList(),
//                     onChanged: (v) => setState(() => _status = v!),
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 32),

//               // GradientButton(
//               //   text: widget.editingOpportunity != null ? "Update Opportunity" : "Post Opportunity",
//               //   //onPressed: _isSaving ? null : _saveOpportunity,
//               //   width: double.infinity,
//               //   height: 56,
//               //   colors: const [Color(0xFF163968), Color(0xFF1E4D7D)],
//               //   textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
//               //   isLoading: _isSaving,
//               // ),
//               const SizedBox(height: 30),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // UI Helpers
//   Widget _buildSection({
//     required IconData icon,
//     required String title,
//     required Widget child,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(icon, size: 22, color: AppTheme.primaryColor),
//             const SizedBox(width: 8),
//             Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 19,
//                 fontWeight: FontWeight.bold,
//                 color: AppTheme.primaryColor,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 14),
//         child,
//         const SizedBox(height: 28),
//       ],
//     );
//   }

//   Widget _buildCard({required Widget child}) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(
//           color: AppTheme.primaryColor.withOpacity(0.15),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppTheme.primaryColor.withOpacity(0.12),
//             blurRadius: 20,
//             offset: const Offset(0, 8),
//             spreadRadius: 2,
//           ),
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }

//   Widget _field(
//     TextEditingController controller,
//     String label, {
//     String? hint,
//     int maxLines = 1,
//     TextInputType? keyboardType,
//     bool required = false,
//   }) {
//     return CustomTextField(
//       controller: controller,
//       labelText: label,
//       hintText: hint,
//       maxLines: maxLines,
//       keyboardType: keyboardType,
//       validator:
//           required
//               ? (v) => v?.trim().isEmpty == true ? 'Required' : null
//               : null,
//     );
//   }

//   Widget _dropdown(
//     String label,
//     String value,
//     List<String> items,
//     Function(String?) onChanged,
//   ) {
//     return DropdownButtonFormField<String>(
//       value: value,
//       decoration: _dropdownDecoration(label),
//       items:
//           items.map((i) => DropdownMenuItem(value: i, child: Text(i))).toList(),
//       onChanged: onChanged,
//     );
//   }

//   InputDecoration _dropdownDecoration(String label) {
//     return InputDecoration(
//       labelText: label,
//       filled: true,
//       fillColor: AppTheme.mutedColor.withOpacity(0.3),
//       border: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: BorderSide.none,
//       ),
//       enabledBorder: OutlineInputBorder(
//         borderRadius: BorderRadius.circular(16),
//         borderSide: BorderSide(color: AppTheme.primaryColor.withOpacity(0.2)),
//       ),
//     );
//   }

//   Widget _dateField(String label, DateTime date, VoidCallback onTap) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           color: AppTheme.mutedColor.withOpacity(0.3),
//           borderRadius: BorderRadius.circular(16),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(label, style: const TextStyle(fontSize: 15)),
//             Row(
//               children: [
//                 Text(
//                   DateFormat('MMM dd, yyyy').format(date),
//                   style: TextStyle(
//                     color: AppTheme.primaryColor,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 const Icon(
//                   Icons.calendar_today,
//                   size: 18,
//                   color: AppTheme.primaryColor,
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _addChipField(
//     TextEditingController ctrl,
//     String hint,
//     List<String> list,
//     VoidCallback onAdd,
//   ) {
//     return Row(
//       children: [
//         Expanded(child: CustomTextField(controller: ctrl, hintText: hint)),
//         const SizedBox(width: 10),
//         ElevatedButton(
//           onPressed: onAdd,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppTheme.secondaryColor,
//             shape: const CircleBorder(),
//             padding: const EdgeInsets.all(14),
//           ),
//           child: const Icon(Icons.add, color: Colors.white),
//         ),
//       ],
//     );
//   }

//   Widget _chipList(List<String> items, Function(int) onDelete) {
//     return Wrap(
//       spacing: 8,
//       runSpacing: 8,
//       children:
//           items
//               .asMap()
//               .entries
//               .map(
//                 (e) => Chip(
//                   label: Text(e.value),
//                   backgroundColor: AppTheme.primaryColor.withOpacity(0.12),
//                   deleteIcon: const Icon(Icons.close, size: 18),
//                   onDeleted: () => onDelete(e.key),
//                 ),
//               )
//               .toList(),
//     );
//   }

//   Widget _removableList(List<String> items, Function(int) onDelete) {
//     return Column(
//       children:
//           items
//               .asMap()
//               .entries
//               .map(
//                 (e) => Dismissible(
//                   key: Key(e.value),
//                   onDismissed: (_) => onDelete(e.key),
//                   background: Container(
//                     color: Colors.red,
//                     alignment: Alignment.centerRight,
//                     padding: const EdgeInsets.only(right: 20),
//                     child: const Icon(Icons.delete, color: Colors.white),
//                   ),
//                   direction: DismissDirection.endToStart,
//                   child: Card(
//                     margin: const EdgeInsets.only(bottom: 8),
//                     // child: ListTile(leading: const Icon(Icons.questionAnswer, size: 20), title: Text(e.value)),
//                   ),
//                 ),
//               )
//               .toList(),
//     );
//   }
// }
