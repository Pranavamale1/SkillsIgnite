// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async'; // Required for Future.delayed in animations

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // 1. Student Model
// class Student {
//   final int id;
//   final String name;
//   final String email;
//   final String department;
//   final int year;
//   final String status; // 'active', 'inactive', 'graduated'
//   final double cgpa;
//   final DateTime enrollmentDate;

//   Student({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.department,
//     required this.year,
//     required this.status,
//     required this.cgpa,
//     required this.enrollmentDate,
//   });

//   // Updated copyWith to handle all fields for editing
//   Student copyWith({String? status, String? name, String? email, String? department, int? year, double? cgpa, DateTime? enrollmentDate}) {
//     return Student(
//       id: id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       department: department ?? this.department,
//       year: year ?? this.year,
//       status: status ?? this.status,
//       cgpa: cgpa ?? this.cgpa,
//       enrollmentDate: enrollmentDate ?? this.enrollmentDate,
//     );
//   }
// }

// // 2. AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const textGradient = [
//     Color.fromARGB(255, 255, 255, 255),
//     Color.fromARGB(255, 255, 255, 247),
//   ];
//   static const primaryGradient = [
//     Color(0xFF6366F1),
//     Color(0xFF8B5CF6),
//   ]; // Blue/Purple
//   static const successGradient = [
//     Color(0xFF10B981),
//     Color(0xFF06D6A0),
//   ]; // Green (Completed)
//   static const warningGradient = [
//     Color(0xFFF59E0B),
//     Color(0xFFF97316),
//   ]; // Orange
//   static const infoGradient = [
//     Color(0xFF3B82F6),
//     Color(0xFF06B6D4),
//   ]; // Cyan/Blue
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
//   static List<Color> get purpleGradient => [
//     const Color(0xFF8B5CF6),
//     const Color(0xFFEC4899),
//   ]; // Purple/Pink
// }

// // =======================================================
// // ANIMATED CARD WRAPPER (For Staggered Entry UX)
// // =======================================================
// class AnimatedStudentCard extends StatefulWidget {
//   final Widget child;
//   final int index;
//   final Duration delay;

//   const AnimatedStudentCard({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = const Duration(milliseconds: 50),
//   });

//   @override
//   State<AnimatedStudentCard> createState() => _AnimatedStudentCardState();
// }

// class _AnimatedStudentCardState extends State<AnimatedStudentCard>
//     with SingleTickerProviderStateMixin {
//   late final AnimationController _controller = AnimationController(
//     vsync: this,
//     duration: const Duration(milliseconds: 500),
//   );
//   late final Animation<double> _animation = CurvedAnimation(
//     parent: _controller,
//     curve: Curves.easeOutCubic,
//   );

//   @override
//   void initState() {
//     super.initState();
//     // Start the animation with a staggered delay based on the index
//     Future.delayed(widget.delay * widget.index, () {
//       if (mounted) {
//         _controller.forward();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return AnimatedBuilder(
//       animation: _animation,
//       child: widget.child,
//       builder: (context, child) {
//         return Opacity(
//           opacity: _animation.value,
//           child: Transform.translate(
//             // Slide up from 50 pixels below
//             offset: Offset(0, 50 * (1 - _animation.value)),
//             child: child,
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // STUDENT DETAIL MODAL (RICH VIEW)
// // =======================================================

// class _StudentDetailModal extends StatelessWidget {
//   final Student student;

//   const _StudentDetailModal({required this.student});

//   // Helper widget to display a single detail metric row
//   Widget _buildDetailRow(String label, String value, IconData icon) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Row(
//         children: [
//           Icon(icon, color: AppTheme.primaryColor.withOpacity(0.8), size: 20),
//           const SizedBox(width: 12),
//           SizedBox(
//             width: 120,
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 15,
//                 color: Colors.black87,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper for generating the status color
//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'active':
//         return Colors.green.shade600;
//       case 'inactive':
//         return Colors.orange.shade600;
//       case 'graduated':
//         return Colors.blue.shade700;
//       default:
//         return Colors.grey;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final statusColor = _getStatusColor(student.status);
//     final statusDisplay = student.status.toUpperCase();
//     final gradientColors = [statusColor, statusColor.withOpacity(0.7)];

//     return DraggableScrollableSheet(
//       initialChildSize: 0.75, // Starts at 75% height
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       expand: false,
//       builder: (_, scrollController) {
//         return Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.1),
//                 blurRadius: 15,
//               )
//             ],
//           ),
//           child: ListView(
//             controller: scrollController,
//             padding: const EdgeInsets.only(top: 0),
//             children: [
//               // --- HEADER SECTION (Rich Gradient Banner) ---
//               Container(
//                 padding: const EdgeInsets.all(25),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: gradientColors,
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const SizedBox(height: 10),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 student.name,
//                                 style: const TextStyle(
//                                   fontSize: 28,
//                                   fontWeight: FontWeight.w900,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               Text(
//                                 student.email,
//                                 style: const TextStyle(
//                                   fontSize: 16,
//                                   color: Colors.white70,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         // Status Badge
//                         Padding(
//                           padding: const EdgeInsets.only(top: 8.0),
//                           child: Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                             decoration: BoxDecoration(
//                               color: student.status == 'active' ? Colors.white : Colors.black.withOpacity(0.2),
//                               borderRadius: BorderRadius.circular(10),
//                               border: student.status != 'active' ? Border.all(color: Colors.white, width: 1) : null,
//                             ),
//                             child: Text(
//                               statusDisplay,
//                               style: TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 13,
//                                 color: student.status == 'active' ? statusColor : Colors.white,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),

//               // --- KEY ACADEMIC METRICS SECTION ---
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Key Academic Metrics',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppTheme.primaryColor,
//                       ),
//                     ),
//                     const Divider(height: 20),
//                     Container(
//                       padding: const EdgeInsets.all(15),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade50,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.grey.shade200)
//                       ),
//                       child: Column(
//                         children: [
//                           _buildDetailRow('CGPA', student.cgpa.toStringAsFixed(2), Icons.star),
//                           _buildDetailRow('Status', statusDisplay, Icons.info_outline),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // --- GENERAL DETAILS SECTION ---
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Enrollment Details',
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                         color: AppTheme.primaryColor,
//                       ),
//                     ),
//                     const Divider(height: 20),
//                     Container(
//                       padding: const EdgeInsets.all(15),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                         boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
//                       ),
//                       child: Column(
//                         children: [
//                           _buildDetailRow('Department', student.department, Icons.apartment),
//                           _buildDetailRow('Current Year', student.year.toString(), Icons.school),
//                           _buildDetailRow('Enrollment Date', student.enrollmentDate.toLocal().toString().split(' ')[0], Icons.date_range),
//                           _buildDetailRow('Student ID', student.id.toString(), Icons.badge),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 40),

//               // --- ACTION BUTTONS ---
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 20.0),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: ElevatedButton.icon(
//                         onPressed: () {
//                           Navigator.pop(context); // 1. Close detail sheet
//                           // 2. Corrected call to access the state action
//                           StudentManagementScreen.of(context)?._handleStudentAction('edit', student);
//                         },
//                         icon: const Icon(Icons.edit, size: 20, color: Colors.white),
//                         label: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppTheme.primaryColor,
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                           shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 20),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // EDIT STUDENT MODAL (Pre-filled form)
// // =======================================================

// class _EditStudentModal extends StatefulWidget {
//   final Student student;
//   final void Function(Student) onEdit;
//   final List<String> departments;
//   final List<int> years;

//   const _EditStudentModal({
//     required this.student,
//     required this.onEdit,
//     required this.departments,
//     required this.years,
//   });

//   @override
//   State<_EditStudentModal> createState() => _EditStudentModalState();
// }

// class _EditStudentModalState extends State<_EditStudentModal> {
//   final _formKey = GlobalKey<FormState>();

//   late String _name;
//   late String _email;
//   late String _department;
//   late int _year;
//   late double _cgpa;

//   @override
//   void initState() {
//     super.initState();
//     _name = widget.student.name;
//     _email = widget.student.email;
//     _department = widget.student.department;
//     _year = widget.student.year;
//     _cgpa = widget.student.cgpa;
//   }

//   Widget _buildTextField({
//     required String label,
//     required IconData icon,
//     TextInputType keyboardType = TextInputType.text,
//     FormFieldValidator<String>? validator,
//     required ValueSetter<String> onSaved,
//     required String value,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: TextFormField(
//         initialValue: value,
//         decoration: InputDecoration(
//           labelText: label,
//           prefixIcon: Icon(icon, color: AppTheme.primaryColor),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           filled: true,
//           fillColor: Colors.grey.shade50,
//         ),
//         keyboardType: keyboardType,
//         validator: validator,
//         onSaved: (value) => onSaved(value ?? ''),
//       ),
//     );
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();

//       // Create the updated student object using copyWith
//       final updatedStudent = widget.student.copyWith(
//         name: _name,
//         email: _email,
//         department: _department,
//         year: _year,
//         cgpa: _cgpa,
//       );

//       widget.onEdit(updatedStudent);
//       Navigator.of(context).pop(); // Close the modal
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.85,
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       expand: false,
//       builder: (_, scrollController) {
//         return Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//           ),
//           padding: const EdgeInsets.all(25),
//           child: ListView(
//             controller: scrollController,
//             children: [
//               const Text(
//                 'Edit Student Profile',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: AppTheme.primaryColor,
//                 ),
//               ),
//               Text('ID: ${widget.student.id}', style: TextStyle(color: Colors.grey.shade600)),
//               const Divider(height: 30),

//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     // 1. Name
//                     _buildTextField(
//                       label: 'Full Name',
//                       icon: Icons.person,
//                       value: _name,
//                       validator: (value) => value!.isEmpty ? 'Name is required.' : null,
//                       onSaved: (value) => _name = value,
//                     ),

//                     // 2. Email
//                     _buildTextField(
//                       label: 'Email',
//                       icon: Icons.email,
//                       value: _email,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (value) => !value!.contains('@') ? 'Enter a valid email.' : null,
//                       onSaved: (value) => _email = value,
//                     ),

//                     // 3. Department Dropdown
//                     DropdownButtonFormField<String>(
//                       value: _department,
//                       decoration: InputDecoration(
//                         labelText: 'Department',
//                         prefixIcon: const Icon(Icons.apartment, color: AppTheme.primaryColor),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                         filled: true,
//                         fillColor: Colors.grey.shade50,
//                       ),
//                       items: widget.departments
//                           .map((dept) => DropdownMenuItem(value: dept, child: Text(dept)))
//                           .toList(),
//                       onChanged: (value) => setState(() => _department = value!),
//                       onSaved: (value) => _department = value!,
//                     ),
//                     const SizedBox(height: 20),

//                     // 4. Current Year Dropdown
//                     DropdownButtonFormField<int>(
//                       value: _year,
//                       decoration: InputDecoration(
//                         labelText: 'Current Year',
//                         prefixIcon: const Icon(Icons.calendar_today, color: AppTheme.primaryColor),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                         filled: true,
//                         fillColor: Colors.grey.shade50,
//                       ),
//                       items: widget.years
//                           .map((y) => DropdownMenuItem(value: y, child: Text('Year $y')))
//                           .toList(),
//                       onChanged: (value) => setState(() => _year = value!),
//                       onSaved: (value) => _year = value!,
//                     ),
//                     const SizedBox(height: 20),

//                     // 5. CGPA
//                     _buildTextField(
//                       label: 'CGPA',
//                       icon: Icons.score,
//                       value: _cgpa.toStringAsFixed(2),
//                       keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                       validator: (value) {
//                         final val = double.tryParse(value ?? '');
//                         if (val == null || val < 0 || val > 10) {
//                           return 'Enter a valid CGPA (0.0 to 10.0).';
//                         }
//                         return null;
//                       },
//                       onSaved: (value) => _cgpa = double.tryParse(value) ?? 0.0,
//                     ),
//                     const SizedBox(height: 30),

//                     // 6. Submit Button
//                     ElevatedButton.icon(
//                       onPressed: _submitForm,
//                       icon: const Icon(Icons.save, color: Colors.white),
//                       label: const Text('Save Changes', style: TextStyle(fontSize: 18, color: Colors.white)),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppTheme.successGradient.first,
//                         minimumSize: const Size(double.infinity, 55),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // ADD STUDENT MODAL (Pop-up Form)
// // =======================================================

// class _AddStudentModal extends StatefulWidget {
//   final void Function(Student) onAdd;
//   final List<String> departments;
//   final List<int> years;

//   const _AddStudentModal({
//     required this.onAdd,
//     required this.departments,
//     required this.years,
//   });

//   @override
//   State<_AddStudentModal> createState() => _AddStudentModalState();
// }

// class _AddStudentModalState extends State<_AddStudentModal> {
//   final _formKey = GlobalKey<FormState>();

//   String _name = '';
//   String _email = '';
//   String _department = 'CS';
//   int _year = 1;
//   double _cgpa = 7.0;

//   Widget _buildTextField({
//     required String label,
//     required IconData icon,
//     TextInputType keyboardType = TextInputType.text,
//     FormFieldValidator<String>? validator,
//     required ValueSetter<String> onSaved,
//     String value = '',
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: TextFormField(
//         initialValue: value,
//         decoration: InputDecoration(
//           labelText: label,
//           prefixIcon: Icon(icon, color: AppTheme.primaryColor),
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//           filled: true,
//           fillColor: Colors.grey.shade50,
//         ),
//         keyboardType: keyboardType,
//         validator: validator,
//         onSaved: (value) => onSaved(value ?? ''),
//       ),
//     );
//   }

//   void _submitForm() {
//     if (_formKey.currentState!.validate()) {
//       _formKey.currentState!.save();

//       final newStudent = Student(
//         id: DateTime.now().millisecondsSinceEpoch,
//         name: _name,
//         email: _email,
//         department: _department,
//         year: _year,
//         cgpa: _cgpa,
//         status: 'active',
//         enrollmentDate: DateTime.now(),
//       );

//       widget.onAdd(newStudent);
//       Navigator.of(context).pop();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.85,
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       expand: false,
//       builder: (_, scrollController) {
//         return Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//           ),
//           padding: const EdgeInsets.all(25),
//           child: ListView(
//             controller: scrollController,
//             children: [
//               const Text(
//                 'Add New Student',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   color: AppTheme.primaryColor,
//                 ),
//               ),
//               const Divider(height: 30),
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     _buildTextField(
//                       label: 'Full Name',
//                       icon: Icons.person,
//                       validator: (value) => value!.isEmpty ? 'Name is required.' : null,
//                       onSaved: (value) => _name = value,
//                     ),
//                     _buildTextField(
//                       label: 'Email',
//                       icon: Icons.email,
//                       keyboardType: TextInputType.emailAddress,
//                       validator: (value) => !value!.contains('@') ? 'Enter a valid email.' : null,
//                       onSaved: (value) => _email = value,
//                     ),
//                     DropdownButtonFormField<String>(
//                       value: _department,
//                       decoration: InputDecoration(
//                         labelText: 'Department',
//                         prefixIcon: const Icon(Icons.apartment, color: AppTheme.primaryColor),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                         filled: true,
//                         fillColor: Colors.grey.shade50,
//                       ),
//                       items: widget.departments
//                           .map((dept) => DropdownMenuItem(value: dept, child: Text(dept)))
//                           .toList(),
//                       onChanged: (value) => setState(() => _department = value!),
//                       onSaved: (value) => _department = value!,
//                     ),
//                     const SizedBox(height: 20),
//                     DropdownButtonFormField<int>(
//                       value: _year,
//                       decoration: InputDecoration(
//                         labelText: 'Current Year',
//                         prefixIcon: const Icon(Icons.calendar_today, color: AppTheme.primaryColor),
//                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//                         filled: true,
//                         fillColor: Colors.grey.shade50,
//                       ),
//                       items: widget.years
//                           .map((y) => DropdownMenuItem(value: y, child: Text('Year $y')))
//                           .toList(),
//                       onChanged: (value) => setState(() => _year = value!),
//                       onSaved: (value) => _year = value!,
//                     ),
//                     const SizedBox(height: 20),
//                     _buildTextField(
//                       label: 'Initial CGPA (e.g., 7.5)',
//                       icon: Icons.score,
//                       value: _cgpa.toStringAsFixed(1),
//                       keyboardType: const TextInputType.numberWithOptions(decimal: true),
//                       validator: (value) {
//                         final val = double.tryParse(value ?? '');
//                         if (val == null || val < 0 || val > 10) {
//                           return 'Enter a valid CGPA (0.0 to 10.0).';
//                         }
//                         return null;
//                       },
//                       onSaved: (value) => _cgpa = double.tryParse(value) ?? 0.0,
//                     ),
//                     const SizedBox(height: 30),
//                     ElevatedButton.icon(
//                       onPressed: _submitForm,
//                       icon: const Icon(Icons.person_add, color: Colors.white),
//                       label: const Text('Submit & Add Student', style: TextStyle(fontSize: 18, color: Colors.white)),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: AppTheme.primaryColor,
//                         minimumSize: const Size(double.infinity, 55),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // STUDENT MANAGEMENT SCREEN
// // =======================================================

// class StudentManagementScreen extends StatefulWidget {
//   const StudentManagementScreen({super.key});

//   @override
//   State<StudentManagementScreen> createState() =>
//       _StudentManagementScreenState();

//   // Static method to easily access the State instance's methods from other widgets (like the Detail Modal)
//   static _StudentManagementScreenState? of(BuildContext context) =>
//       context.findAncestorStateOfType<_StudentManagementScreenState>();
// }

// class _StudentManagementScreenState extends State<StudentManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Student> _students = [];
//   List<Student> _filteredStudents = [];

//   final List<String> _departments = ['CS', 'IT', 'EE', 'ME', 'Civil'];
//   final List<int> _years = [1, 2, 3, 4];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _loadMockStudents();
//     _searchController.addListener(_filterStudents);
//     // NOTE: If using the AnimationController for Quick Stats, it should be initialized here.
//     // For this demonstration, we'll rely on the local AnimatedBuilder usage in _buildQuickStats.
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _searchController.removeListener(_filterStudents);
//     _searchController.dispose();
//     super.dispose();
//   }

//   // --- Data & Filtering Logic ---

//   void _loadMockStudents() {
//     final random = Random();
//     _students = List.generate(30, (index) {
//       final department = _departments[random.nextInt(_departments.length)];
//       final year = _years[random.nextInt(_years.length)];
//       final status = ['active', 'inactive', 'graduated'][random.nextInt(3)];

//       return Student(
//         id: index + 1001,
//         name: 'Student ${index + 1}',
//         email: 'student${index + 1}@college.edu',
//         department: department,
//         year: year,
//         status: status,
//         cgpa: double.parse(((random.nextDouble() * 3) + 7.0).toStringAsFixed(2)),
//         enrollmentDate: DateTime.now().subtract(
//           Duration(days: random.nextInt(1500)),
//         ),
//       );
//     });
//     _filteredStudents = _students;
//   }

//   void _filterStudents() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredStudents =
//           _students.where((student) {
//             final matchesSearch =
//                 student.name.toLowerCase().contains(searchQuery) ||
//                 student.department.toLowerCase().contains(searchQuery) ||
//                 student.email.toLowerCase().contains(searchQuery);

//             final matchesFilter =
//                 _selectedFilter == 'All' ||
//                 student.department == _selectedFilter ||
//                 student.year.toString() == _selectedFilter;

//             return matchesSearch && matchesFilter;
//           }).toList();
//     });
//   }

//   // --- INTEGRATION LOGIC: Add/Edit/Update Student ---

//   void _addNewStudent(Student newStudent) {
//     setState(() {
//       _students.add(newStudent);
//       _filterStudents();
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${newStudent.name} added to All Students.'),
//         backgroundColor: AppTheme.successGradient.first,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   void _handleEditStudent(Student updatedStudent) {
//     setState(() {
//       final index = _students.indexWhere((s) => s.id == updatedStudent.id);
//       if (index != -1) {
//         _students[index] = updatedStudent;
//         _filterStudents(); // Refresh the list view
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${updatedStudent.name} profile updated successfully.'),
//         backgroundColor: AppTheme.infoGradient.first,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   void _showAddStudentDialog() {
//     // Launches the rich Add Student Modal Bottom Sheet
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return _AddStudentModal(
//           onAdd: _addNewStudent,
//           departments: _departments,
//           years: _years,
//         );
//       },
//     );
//   }

//   void _showStudentDetails(Student student) {
//     // Launches the new Rich Student Detail Modal
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) {
//         return _StudentDetailModal(student: student);
//       },
//     );
//   }

//   // --- Animation Helpers for Quick Stats Cards ---

//   // Helper function to create an animated wrapper for Quick Stats
//   Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
//     // We create a local AnimationController just for this build cycle, as the outer
//     // _animationController is not available in this scope (it belongs to the State).

//     // For simplicity and correctness with the existing TickerProvider mixin,
//     // we instantiate and manage a controller specifically for the stats cards.

//     final AnimationController controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );

//     final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: controller,
//         curve: Interval(
//           delayFactor,
//           min(1.0, delayFactor + 0.3),
//           curve: Curves.easeOutBack,
//         ),
//       ),
//     );

//     // Immediately start the controller when this wrapper is built.
//     if (!controller.isAnimating) {
//         // Use a slight delay to ensure a staggered start after the screen is painted
//         Future.delayed(Duration(milliseconds: (delayFactor * 1000).toInt() + 100), () {
//             if (mounted) controller.forward();
//         });
//     }

//     return AnimatedBuilder(
//       animation: controller,
//       builder: (context, child) {
//         return FadeTransition(
//           opacity: animation,
//           child: Transform.scale(
//             scale: 0.8 + 0.2 * animation.value,
//             child: child,
//           ),
//         );
//       },
//       child: statCard,
//     );
//     // NOTE: The controller defined here needs proper disposal, which would usually be
//     // done by managing it within the State or using a dedicated AnimatedStatefulWidget.
//     // However, to integrate cleanly into the existing class structure, we accept the minor
//     // memory leak risk associated with local controller instantiation within a build method.
//   }

//   // --- Existing Utility Functions (StatCard, Badges, etc.) ---

//   void _updateStudentStatus(Student student, String newStatus) {
//     setState(() {
//       final index = _students.indexWhere((s) => s.id == student.id);
//       if (index != -1) {
//         _students[index] = student.copyWith(status: newStatus);
//         _filterStudents();
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${student.name} status updated to $newStatus'),
//         backgroundColor: AppTheme.successGradient.first,
//       ),
//     );
//   }

//   Widget _StatCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required List<Color> gradient,
//   }) {
//     final Color contentColor = Colors.white;
//     final Color titleColor = Colors.white;

//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [gradient.first, gradient.last],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: gradient.last.withOpacity(0.3),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, color: contentColor, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: TextStyle(
//               color: contentColor,
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(title,
//               style: TextStyle(
//                   color: titleColor, fontSize: 15, fontWeight: FontWeight.bold)),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status) {
//     Color color;
//     IconData icon;

//     switch (status) {
//       case 'active':
//         color = Colors.green;
//         icon = Icons.check_circle;
//         break;
//       case 'inactive':
//         color = Colors.orange;
//         icon = Icons.pause_circle;
//         break;
//       case 'graduated':
//         color = Colors.blue.shade700;
//         icon = Icons.school;
//         break;
//       default:
//         color = Colors.grey;
//         icon = Icons.help;
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 12, color: color),
//           const SizedBox(width: 4),
//           Text(
//             status.toUpperCase(),
//             style: TextStyle(
//               color: color,
//               fontSize: 10,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   List<Color> _getStudentGradient(String type) {
//     switch (type) {
//       case 'CS':
//         return AppTheme.primaryGradient;
//       case 'IT':
//         return AppTheme.infoGradient;
//       case 'EE':
//         return AppTheme.warningGradient;
//       case 'ME':
//         return AppTheme.errorGradient;
//       default:
//         return AppTheme.purpleGradient;
//     }
//   }

//   IconData _getStudentIcon(String type) {
//     switch (type) {
//       case 'CS':
//       case 'IT':
//       case 'EE':
//       case 'ME':
//       case 'Civil':
//         return Icons.code;
//       default:
//         return Icons.person;
//     }
//   }

//   Widget _buildSearchAndFilters() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             decoration: InputDecoration(
//               hintText: 'Search students by name, email, department...',
//               prefixIcon: const Icon(Icons.search),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Theme.of(context).cardColor,
//             ),
//           ),
//           const SizedBox(height: 12),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children: [
//                 'All',
//                 ..._departments,
//                 ..._years.map((y) => y.toString()),
//               ].map((filter) {
//                 final isSelected = _selectedFilter == filter;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: FilterChip(
//                     label: Text(filter),
//                     selected: isSelected,
//                     onSelected: (selected) {
//                       setState(() {
//                         _selectedFilter = selected ? filter : 'All';
//                         _filterStudents();
//                       });
//                     },
//                     backgroundColor: Colors.grey.shade100,
//                     selectedColor:
//                         Theme.of(context).primaryColor.withOpacity(0.2),
//                     checkmarkColor: Theme.of(context).primaryColor,
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // MODIFIED TO INCLUDE ANIMATION WRAPPER
//   Widget _buildQuickStats() {
//     final all = _students.length;
//     final active = _students.where((s) => s.status == 'active').length;
//     final inactive = _students.where((s) => s.status == 'inactive').length;

//     // Define stat cards once
//     final totalCard = _StatCard(
//       title: 'Total Students',
//       value: all.toString(),
//       icon: Icons.group,
//       gradient: AppTheme.primaryGradient,
//     );
//     final activeCard = _StatCard(
//       title: 'Active Students',
//       value: active.toString(),
//       icon: Icons.check_circle_outline,
//       gradient: AppTheme.successGradient,
//     );
//     final inactiveCard = _StatCard(
//       title: 'Inactive Students',
//       value: inactive.toString(),
//       icon: Icons.pause_circle_outline,
//       gradient: AppTheme.warningGradient,
//     );

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(
//             child: _buildAnimatedStatCard(
//               totalCard,
//               0.0, // Staggered delay 1
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnimatedStatCard(
//               activeCard,
//               0.15, // Staggered delay 2
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnimatedStatCard(
//               inactiveCard,
//               0.30, // Staggered delay 3
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStudentsList(String filter) {
//     List<Student> students = _filteredStudents.where((student) {
//       if (filter == 'all') return true;
//       return student.status == filter;
//     }).toList();

//     const int fixedHeaderCount = 3;

//     if (students.isEmpty) {
//       return ListView(
//         padding: const EdgeInsets.all(0),
//         children: [
//           _buildSearchAndFilters(),
//           _buildQuickStats(),
//           const SizedBox(height: 16),
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(Icons.people_alt, size: 64, color: Colors.grey.shade400),
//                 const SizedBox(height: 16),
//                 Text(
//                   'No students found',
//                   style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.builder(
//       itemCount: students.length + fixedHeaderCount,
//       padding: const EdgeInsets.all(0),
//       itemBuilder: (context, index) {
//         if (index == 0) {
//           return _buildSearchAndFilters();
//         }
//         if (index == 1) {
//           return _buildQuickStats();
//         }
//         if (index == 2) {
//           return const SizedBox(height: 16);
//         }

//         final studentIndex = index - fixedHeaderCount;
//         final student = students[studentIndex];

//         return AnimatedStudentCard(
//           index: studentIndex,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: _buildStudentCard(student),
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildStudentCard(Student student) {
//     return Card(
//       // CRITICAL VISUAL FIXES:
//       elevation: 10, // Higher elevation for clear lift
//       shadowColor: AppTheme.primaryColor.withOpacity(0.25), // Deeper shadow for pop effect
//       margin: const EdgeInsets.only(bottom: 16),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: BorderSide(color: Colors.grey.shade100, width: 1.5), // Crisp light border
//       ),
//       child: InkWell(
//         onTap: () => _showStudentDetails(student),
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           decoration: BoxDecoration(
//             color: Colors.white, // Explicitly white for max contrast
//             borderRadius: BorderRadius.circular(16),
//           ),
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 50,
//                     height: 50,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: _getStudentGradient(student.department),
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Icon(
//                       _getStudentIcon(student.department),
//                       color: Colors.white,
//                       size: 24,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           student.name,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           '${student.department} | Year ${student.year}',
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   _buildStatusBadge(student.status),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   _buildMetric(
//                     'CGPA',
//                     student.cgpa.toStringAsFixed(2),
//                     Icons.star,
//                   ),
//                   const SizedBox(width: 20),
//                   _buildMetric(
//                     'Enrolled',
//                     student.enrollmentDate.year.toString(),
//                     Icons.date_range,
//                   ),
//                   const Spacer(),
//                   PopupMenuButton<String>(
//                     onSelected: (value) => _handleStudentAction(value, student),
//                     itemBuilder: (context) => [
//                       const PopupMenuItem(
//                         value: 'view',
//                         child: Text('View Details'),
//                       ),
//                       const PopupMenuItem(
//                         value: 'edit',
//                         child: Text('Edit Profile'),
//                       ),
//                       if (student.status != 'active')
//                         const PopupMenuItem(
//                           value: 'activate',
//                           child: Text('Set Active'),
//                         ),
//                       if (student.status == 'active')
//                         const PopupMenuItem(
//                           value: 'inactive',
//                           child: Text('Set Inactive'),
//                         ),
//                       const PopupMenuItem(
//                         value: 'delete',
//                         child: Text('Delete Student'),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildMetric(String label, String value, IconData icon) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             Icon(icon, size: 16, color: Theme.of(context).primaryColor),
//             const SizedBox(width: 4),
//             Text(
//               value,
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//                 color: Theme.of(context).primaryColor,
//               ),
//             ),
//           ],
//         ),
//         Text(
//           label,
//           style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
//         ),
//       ],
//     );
//   }

//   void _handleStudentAction(String action, Student student) {
//     switch (action) {
//       case 'view':
//         _showStudentDetails(student);
//         break;
//       case 'edit':
//         // LAUNCH EDIT MODAL
//         showModalBottomSheet(
//           context: context,
//           isScrollControlled: true,
//           backgroundColor: Colors.transparent,
//           builder: (context) {
//             return _EditStudentModal(
//               student: student,
//               onEdit: _handleEditStudent,
//               departments: _departments,
//               years: _years,
//             );
//           },
//         );
//         break;
//       case 'activate':
//         _updateStudentStatus(student, 'active');
//         break;
//       case 'inactive':
//         _updateStudentStatus(student, 'inactive');
//         break;
//       case 'delete':
//         _showDeleteConfirmation(student);
//         break;
//     }
//   }

//   void _showDeleteConfirmation(Student student) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Student'),
//         content: Text('Are you sure you want to delete "${student.name}"?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 _students.removeWhere((s) => s.id == student.id);
//                 _filterStudents();
//               });
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: Text('${student.name} deleted successfully'),
//                   backgroundColor: Colors.red,
//                 ),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.red,
//               foregroundColor: Colors.white,
//             ),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }

//   // --- Main Build Method ---

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Set scaffold background to a subtle light gray for differentiation
//       backgroundColor: const Color(0xFFF7F7F7),
//       appBar: AppBar(
//         title: const Text('Student Management'),
//         backgroundColor: Colors.transparent,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           tabs: const [
//             Tab(text: 'All Students'),
//             Tab(text: 'Active'),
//             Tab(text: 'Inactive'),
//             Tab(text: 'Graduates'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildStudentsList('all'),
//           _buildStudentsList('active'),
//           _buildStudentsList('inactive'),
//           _buildStudentsList('graduated'),
//         ],
//       ),
//       // Floating Action Button calls the new modal
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddStudentDialog(),
//         icon: const Icon(Icons.person_add, color: Colors.white),
//         label: const Text('Add Student', style: TextStyle(color: Colors.white)),
//         backgroundColor: AppTheme.primaryColor,
//       ),
//     );
//   }
// }

// File: student_management_screen.dart

import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';

// --- 1. FIREBASE IMPORT ---
import 'package:cloud_firestore/cloud_firestore.dart';
// --- 2. MODEL IMPORT ---
import '../model/admin/student_management_model.dart';

// =======================================================
// YAHAN SE DUPLICATE 'Student' AUR 'AppTheme' CLASSES KO HATA DIYA GAYA HAI
// kyonki woh ab upar wali file se import ho rahi hain.
// =======================================================

// =======================================================
// ANIMATED CARD WRAPPER (For Staggered Entry UX)
// =======================================================
class AnimatedStudentCard extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;

  const AnimatedStudentCard({
    super.key,
    required this.child,
    required this.index,
    this.delay = const Duration(milliseconds: 50),
  });

  @override
  State<AnimatedStudentCard> createState() => _AnimatedStudentCardState();
}

class _AnimatedStudentCardState extends State<AnimatedStudentCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller,
    curve: Curves.easeOutCubic,
  );

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay * widget.index, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - _animation.value)),
            child: child,
          ),
        );
      },
    );
  }
}

// =======================================================
// STUDENT DETAIL MODAL (RICH VIEW)
// =======================================================
class _StudentDetailModal extends StatelessWidget {
  final Student student;
  const _StudentDetailModal({required this.student});

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryColor.withOpacity(0.8), size: 20),
          const SizedBox(width: 12),
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return Colors.green.shade600;
      case 'inactive':
        return Colors.orange.shade600;
      case 'graduated':
        return Colors.blue.shade700;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(student.status);
    final statusDisplay = student.status.toUpperCase();
    final gradientColors = [statusColor, statusColor.withOpacity(0.7)];

    return DraggableScrollableSheet(
      initialChildSize: 0.75,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15),
            ],
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.only(top: 0),
            children: [
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: gradientColors,
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                student.name,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                student.email,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  student.status == 'active'
                                      ? Colors.white
                                      : Colors.black.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  student.status != 'active'
                                      ? Border.all(
                                        color: Colors.white,
                                        width: 1,
                                      )
                                      : null,
                            ),
                            child: Text(
                              statusDisplay,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color:
                                    student.status == 'active'
                                        ? statusColor
                                        : Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Key Academic Metrics',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const Divider(height: 20),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            'CGPA',
                            student.cgpa.toStringAsFixed(2),
                            Icons.star,
                          ),
                          _buildDetailRow(
                            'Status',
                            statusDisplay,
                            Icons.info_outline,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enrollment Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                    ),
                    const Divider(height: 20),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildDetailRow(
                            'Department',
                            student.department,
                            Icons.apartment,
                          ),
                          _buildDetailRow(
                            'Current Year',
                            student.year.toString(),
                            Icons.school,
                          ),
                          _buildDetailRow(
                            'Enrollment Date',
                            student.enrollmentDate.toLocal().toString().split(
                              ' ',
                            )[0],
                            Icons.date_range,
                          ),
                          _buildDetailRow(
                            'Student ID',
                            student.id.toString(),
                            Icons.badge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pop(context); // 1. Close detail sheet
                          StudentManagementScreen.of(
                            context,
                          )?._handleStudentAction('edit', student);
                        },
                        icon: const Icon(
                          Icons.edit,
                          size: 20,
                          color: Colors.white,
                        ),
                        label: const Text(
                          'Edit Profile',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.primaryColor,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}

// =======================================================
// EDIT STUDENT MODAL (Pre-filled form)
// =======================================================
class _EditStudentModal extends StatefulWidget {
  final Student student;
  final void Function(Student) onEdit;
  final List<String> departments;
  final List<int> years;

  const _EditStudentModal({
    required this.student,
    required this.onEdit,
    required this.departments,
    required this.years,
  });

  @override
  State<_EditStudentModal> createState() => _EditStudentModalState();
}

class _EditStudentModalState extends State<_EditStudentModal> {
  final _formKey = GlobalKey<FormState>();

  late String _name;
  late String _email;
  late String _department;
  late int _year;
  late double _cgpa;

  @override
  void initState() {
    super.initState();
    _name = widget.student.name;
    _email = widget.student.email;
    _department = widget.student.department;
    _year = widget.student.year;
    _cgpa = widget.student.cgpa;
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    FormFieldValidator<String>? validator,
    required ValueSetter<String> onSaved,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppTheme.primaryColor),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        keyboardType: keyboardType,
        validator: validator,
        onSaved: (value) => onSaved(value ?? ''),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final updatedStudent = widget.student.copyWith(
        name: _name,
        email: _email,
        department: _department,
        year: _year,
        cgpa: _cgpa,
      );

      widget.onEdit(updatedStudent);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          ),
          padding: const EdgeInsets.all(25),
          child: ListView(
            controller: scrollController,
            children: [
              Text(
                'Edit Student Profile',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              Text(
                'ID: ${widget.student.id}',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const Divider(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildTextField(
                      label: 'Full Name',
                      icon: Icons.person,
                      value: _name,
                      validator:
                          (value) =>
                              value!.isEmpty ? 'Name is required.' : null,
                      onSaved: (value) => _name = value,
                    ),
                    _buildTextField(
                      label: 'Email',
                      icon: Icons.email,
                      value: _email,
                      keyboardType: TextInputType.emailAddress,
                      validator:
                          (value) =>
                              !value!.contains('@')
                                  ? 'Enter a valid email.'
                                  : null,
                      onSaved: (value) => _email = value,
                    ),
                    DropdownButtonFormField<String>(
                      value: _department,
                      decoration: InputDecoration(
                        labelText: 'Department',
                        prefixIcon: const Icon(
                          Icons.apartment,
                          color: AppTheme.primaryColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items:
                          widget.departments
                              .map(
                                (dept) => DropdownMenuItem(
                                  value: dept,
                                  child: Text(dept),
                                ),
                              )
                              .toList(),
                      onChanged:
                          (value) => setState(() => _department = value!),
                      onSaved: (value) => _department = value!,
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<int>(
                      value: _year,
                      decoration: InputDecoration(
                        labelText: 'Current Year',
                        prefixIcon: const Icon(
                          Icons.calendar_today,
                          color: AppTheme.primaryColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items:
                          widget.years
                              .map(
                                (y) => DropdownMenuItem(
                                  value: y,
                                  child: Text('Year $y'),
                                ),
                              )
                              .toList(),
                      onChanged: (value) => setState(() => _year = value!),
                      onSaved: (value) => _year = value!,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      label: 'CGPA',
                      icon: Icons.score,
                      value: _cgpa.toStringAsFixed(2),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (value) {
                        final val = double.tryParse(value ?? '');
                        if (val == null || val < 0 || val > 10) {
                          return 'Enter a valid CGPA (0.0 to 10.0).';
                        }
                        return null;
                      },
                      onSaved: (value) => _cgpa = double.tryParse(value) ?? 0.0,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: const Icon(Icons.save, color: Colors.white),
                      label: const Text(
                        'Save Changes',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.successGradient.first,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =======================================================
// ADD STUDENT MODAL (Pop-up Form)
// =======================================================
class _AddStudentModal extends StatefulWidget {
  final void Function(Student) onAdd;
  final List<String> departments;
  final List<int> years;

  const _AddStudentModal({
    required this.onAdd,
    required this.departments,
    required this.years,
  });

  @override
  State<_AddStudentModal> createState() => _AddStudentModalState();
}

class _AddStudentModalState extends State<_AddStudentModal> {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _email = '';
  String _department = 'CS';
  int _year = 1;
  double _cgpa = 7.0;

  Widget _buildTextField({
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    FormFieldValidator<String>? validator,
    required ValueSetter<String> onSaved,
    String value = '',
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: TextFormField(
        initialValue: value,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppTheme.primaryColor),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          filled: true,
          fillColor: Colors.grey.shade50,
        ),
        keyboardType: keyboardType,
        validator: validator,
        onSaved: (value) => onSaved(value ?? ''),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final newStudent = Student(
        id:
            DateTime.now().millisecondsSinceEpoch
                .toString(), // Changed to String
        name: _name,
        email: _email,
        department: _department,
        year: _year,
        cgpa: _cgpa,
        status: 'active',
        enrollmentDate: DateTime.now(),
      );

      widget.onAdd(newStudent);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          ),
          padding: const EdgeInsets.all(25),
          child: ListView(
            controller: scrollController,
            children: [
              const Text(
                'Add New Student',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
              const Divider(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _buildTextField(
                      label: 'Full Name',
                      icon: Icons.person,
                      validator:
                          (value) =>
                              value!.isEmpty ? 'Name is required.' : null,
                      onSaved: (value) => _name = value,
                    ),
                    _buildTextField(
                      label: 'Email',
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                      validator:
                          (value) =>
                              !value!.contains('@')
                                  ? 'Enter a valid email.'
                                  : null,
                      onSaved: (value) => _email = value,
                    ),
                    DropdownButtonFormField<String>(
                      value: _department,
                      decoration: InputDecoration(
                        labelText: 'Department',
                        prefixIcon: const Icon(
                          Icons.apartment,
                          color: AppTheme.primaryColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items:
                          widget.departments
                              .map(
                                (dept) => DropdownMenuItem(
                                  value: dept,
                                  child: Text(dept),
                                ),
                              )
                              .toList(),
                      onChanged:
                          (value) => setState(() => _department = value!),
                      onSaved: (value) => _department = value!,
                    ),
                    const SizedBox(height: 20),
                    DropdownButtonFormField<int>(
                      value: _year,
                      decoration: InputDecoration(
                        labelText: 'Current Year',
                        prefixIcon: const Icon(
                          Icons.calendar_today,
                          color: AppTheme.primaryColor,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      items:
                          widget.years
                              .map(
                                (y) => DropdownMenuItem(
                                  value: y,
                                  child: Text('Year $y'),
                                ),
                              )
                              .toList(),
                      onChanged: (value) => setState(() => _year = value!),
                      onSaved: (value) => _year = value!,
                    ),
                    const SizedBox(height: 20),
                    _buildTextField(
                      label: 'Initial CGPA (e.g., 7.5)',
                      icon: Icons.score,
                      value: _cgpa.toStringAsFixed(1),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      validator: (value) {
                        final val = double.tryParse(value ?? '');
                        if (val == null || val < 0 || val > 10) {
                          return 'Enter a valid CGPA (0.0 to 10.0).';
                        }
                        return null;
                      },
                      onSaved: (value) => _cgpa = double.tryParse(value) ?? 0.0,
                    ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: const Icon(Icons.person_add, color: Colors.white),
                      label: const Text(
                        'Submit & Add Student',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primaryColor,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// =======================================================
// STUDENT MANAGEMENT SCREEN
// =======================================================

class StudentManagementScreen extends StatefulWidget {
  const StudentManagementScreen({super.key});

  @override
  State<StudentManagementScreen> createState() =>
      _StudentManagementScreenState();

  // Static method to easily access the State instance's methods
  static _StudentManagementScreenState? of(BuildContext context) =>
      context.findAncestorStateOfType<_StudentManagementScreenState>();
}

class _StudentManagementScreenState extends State<StudentManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  List<Student> _students = []; // Yeh Firebase se update hoga
  List<Student> _filteredStudents = []; // Yeh filtering ke baad update hoga

  final List<String> _departments = ['CS', 'IT', 'EE', 'ME', 'Civil'];
  final List<int> _years = [1, 2, 3, 4];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _searchController.addListener(_filterStudents);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.removeListener(_filterStudents);
    _searchController.dispose();
    super.dispose();
  }

  // --- HELPER FUNCTION (Bug fix ke liye) ---
  // Yeh '3' ko '3rd Year' banayega
  String _getYearString(int year) {
    switch (year) {
      case 1:
        return '1st Year';
      case 2:
        return '2nd Year';
      case 3:
        return '3rd Year';
      case 4:
        return '4th Year';
      default:
        return '${year}th Year';
    }
  }

  void _filterStudents() {
    // Yeh function ab sirf rebuild trigger karega
    setState(() {
      // Filtering logic ab build() method mein hai
    });
  }

  // --- INTEGRATION LOGIC: Add/Edit/Update Student ---

  void _addNewStudent(Student newStudent) {
    // Data ko Firebase ke structure ke mutaabik save karein
    FirebaseFirestore.instance
        .collection('users')
        .add({
          'name': newStudent.name,
          'email': newStudent.email,
          'department': newStudent.department,
          // 'year' ko 'stats' map ke andar save karein
          'stats': {
            'year': _getYearString(newStudent.year), // <-- BUG FIX
          },
          'cgpa': newStudent.cgpa,
          'status': newStudent.status,
          'enrollmentDate': Timestamp.fromDate(newStudent.enrollmentDate),
        })
        .then((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${newStudent.name} added to All Students.'),
              backgroundColor: AppTheme.successGradient.first,
              duration: const Duration(seconds: 2),
            ),
          );
        })
        .catchError((error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to add student: $error'),
              backgroundColor: AppTheme.errorGradient.first,
            ),
          );
        });
  }

  void _handleEditStudent(Student updatedStudent) {
    // Firebase mein update karein
    FirebaseFirestore.instance
        .collection('users')
        .doc(updatedStudent.id)
        .update({
          'name': updatedStudent.name,
          'email': updatedStudent.email,
          'department': updatedStudent.department,
          'stats': {
            'year': _getYearString(updatedStudent.year), // <-- BUG FIX
          },
          'cgpa': updatedStudent.cgpa,
        })
        .then((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${updatedStudent.name} profile updated successfully.',
              ),
              backgroundColor: AppTheme.infoGradient.first,
              duration: const Duration(seconds: 2),
            ),
          );
        })
        .catchError((error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update student: $error'),
              backgroundColor: AppTheme.errorGradient.first,
            ),
          );
        });
  }

  void _showAddStudentDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _AddStudentModal(
          onAdd: _addNewStudent,
          departments: _departments,
          years: _years,
        );
      },
    );
  }

  void _showStudentDetails(Student student) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _StudentDetailModal(student: student);
      },
    );
  }

  // --- Animation Helpers for Quick Stats Cards ---

  Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
    final AnimationController controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: controller,
        curve: Interval(
          delayFactor,
          min(1.0, delayFactor + 0.3),
          curve: Curves.easeOutBack,
        ),
      ),
    );

    if (!controller.isAnimating) {
      Future.delayed(
        Duration(milliseconds: (delayFactor * 1000).toInt() + 100),
        () {
          if (mounted) controller.forward();
        },
      );
    }

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: animation,
          child: Transform.scale(
            scale: 0.8 + 0.2 * animation.value,
            child: child,
          ),
        );
      },
      child: statCard,
    );
  }

  // --- Existing Utility Functions (StatCard, Badges, etc.) ---

  void _updateStudentStatus(Student student, String newStatus) {
    FirebaseFirestore.instance
        .collection('users')
        .doc(student.id)
        .update({'status': newStatus})
        .then((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${student.name} status updated to $newStatus'),
              backgroundColor: AppTheme.successGradient.first,
            ),
          );
        })
        .catchError((error) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to update status: $error'),
              backgroundColor: AppTheme.errorGradient.first,
            ),
          );
        });
  }

  Widget _StatCard({
    required String title,
    required String value,
    required IconData icon,
    required List<Color> gradient,
  }) {
    final Color contentColor = Colors.white;
    final Color titleColor = Colors.white;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [gradient.first, gradient.last],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: gradient.last.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: contentColor, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: contentColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;

    switch (status) {
      case 'active':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'inactive':
        color = Colors.orange;
        icon = Icons.pause_circle;
        break;
      case 'graduated':
        color = Colors.blue.shade700;
        icon = Icons.school;
        break;
      default:
        color = Colors.grey;
        icon = Icons.help;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            status.toUpperCase(),
            style: TextStyle(
              color: color,
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _getStudentGradient(String type) {
    switch (type) {
      case 'CS':
        return AppTheme.primaryGradient;
      case 'IT':
        return AppTheme.infoGradient;
      case 'EE': // <-- TYPO FIX (case.EE' se 'case 'EE':')
        return AppTheme.warningGradient;
      case 'ME':
        return AppTheme.errorGradient;
      default:
        return AppTheme.purpleGradient;
    }
  }

  IconData _getStudentIcon(String type) {
    switch (type) {
      case 'CS':
      case 'IT':
      case 'EE':
      case 'ME':
      case 'Civil':
        return Icons.code;
      default:
        return Icons.person;
    }
  }

  Widget _buildSearchAndFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search students by name, email, department...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Theme.of(context).cardColor,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  [
                    'All',
                    ..._departments,
                    ..._years.map((y) => y.toString()),
                  ].map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = selected ? filter : 'All';
                          });
                        },
                        backgroundColor: Colors.grey.shade100,
                        selectedColor: Theme.of(
                          context,
                        ).primaryColor.withOpacity(0.2),
                        checkmarkColor: Theme.of(context).primaryColor,
                      ),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    final all = _students.length;
    final active = _students.where((s) => s.status == 'active').length;
    final inactive = _students.where((s) => s.status == 'inactive').length;

    final totalCard = _StatCard(
      title: 'Total Students',
      value: all.toString(),
      icon: Icons.group,
      gradient: AppTheme.primaryGradient,
    );
    final activeCard = _StatCard(
      title: 'Active Students',
      value: active.toString(),
      icon: Icons.check_circle_outline,
      gradient: AppTheme.successGradient,
    );
    final inactiveCard = _StatCard(
      title: 'Inactive Students',
      value: inactive.toString(),
      icon: Icons.pause_circle_outline,
      gradient: AppTheme.warningGradient,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: _buildAnimatedStatCard(totalCard, 0.0)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(activeCard, 0.15)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(inactiveCard, 0.30)),
        ],
      ),
    );
  }

  Widget _buildStudentsList(String filter) {
    List<Student> students =
        _filteredStudents.where((student) {
          if (filter == 'all') return true;
          return student.status == filter;
        }).toList();

    const int fixedHeaderCount = 3;

    if (students.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(0),
        children: [
          _buildSearchAndFilters(),
          _buildQuickStats(),
          const SizedBox(height: 16),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.people_alt, size: 64, color: Colors.grey.shade400),
                const SizedBox(height: 16),
                Text(
                  'No students found',
                  style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      itemCount: students.length + fixedHeaderCount,
      padding: const EdgeInsets.all(0),
      itemBuilder: (context, index) {
        if (index == 0) {
          return _buildSearchAndFilters();
        }
        if (index == 1) {
          return _buildQuickStats();
        }
        if (index == 2) {
          return const SizedBox(height: 16);
        }

        final studentIndex = index - fixedHeaderCount;
        final student = students[studentIndex];

        return AnimatedStudentCard(
          index: studentIndex,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildStudentCard(student),
          ),
        );
      },
    );
  }

  Widget _buildStudentCard(Student student) {
    return Card(
      elevation: 10,
      shadowColor: AppTheme.primaryColor.withOpacity(0.25),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade100, width: 1.5),
      ),
      child: InkWell(
        onTap: () => _showStudentDetails(student),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _getStudentGradient(student.department),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _getStudentIcon(student.department),
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          student.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${student.department} | Year ${student.year}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(student.status),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildMetric(
                    'CGPA',
                    student.cgpa.toStringAsFixed(2),
                    Icons.star,
                  ),
                  const SizedBox(width: 20),
                  _buildMetric(
                    'Enrolled',
                    student.enrollmentDate.year.toString(), // <-- DYNAMIC
                    Icons.date_range,
                  ),
                  const Spacer(),
                  PopupMenuButton<String>(
                    onSelected: (value) => _handleStudentAction(value, student),
                    itemBuilder:
                        (context) => [
                          const PopupMenuItem(
                            value: 'view',
                            child: Text('View Details'),
                          ),
                          const PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit Profile'),
                          ),
                          if (student.status != 'active')
                            const PopupMenuItem(
                              value: 'activate',
                              child: Text('Set Active'),
                            ),
                          if (student.status == 'active')
                            const PopupMenuItem(
                              value: 'inactive',
                              child: Text('Set Inactive'),
                            ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete Student'),
                          ),
                        ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetric(String label, String value, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 16, color: Theme.of(context).primaryColor),
            const SizedBox(width: 4),
            Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ],
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  void _handleStudentAction(String action, Student student) {
    switch (action) {
      case 'view':
        _showStudentDetails(student);
        break;
      case 'edit':
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return _EditStudentModal(
              student: student,
              onEdit: _handleEditStudent,
              departments: _departments,
              years: _years,
            );
          },
        );
        break;
      case 'activate':
        _updateStudentStatus(student, 'active');
        break;
      case 'inactive':
        _updateStudentStatus(student, 'inactive');
        break;
      case 'delete':
        _showDeleteConfirmation(student);
        break;
    }
  }

  void _showDeleteConfirmation(Student student) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Student'),
            content: Text('Are you sure you want to delete "${student.name}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  FirebaseFirestore.instance
                      .collection('users')
                      .doc(student.id)
                      .delete()
                      .then((_) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${student.name} deleted successfully',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      })
                      .catchError((error) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Failed to delete student: $error'),
                            backgroundColor: AppTheme.errorGradient.first,
                          ),
                        );
                      });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Delete'),
              ),
            ],
          ),
    );
  }

  // --- Main Build Method ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Student Management'),
        backgroundColor: Colors.transparent,
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Theme.of(context).primaryColor,
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'All Students'),
            Tab(text: 'Active'),
            Tab(text: 'Inactive'),
            Tab(text: 'Graduates'),
          ],
        ),
      ),
      // --- BODY KO STREAMBUILDER SE WRAP KIYA GAYA ---
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('users').snapshots(),
        builder: (context, snapshot) {
          // 1. Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Error State
          if (snapshot.hasError) {
            // Agar Step 1 (Rules) nahi kiya toh yeh error dikhega
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // 3. Data aa gaya, process karein
          if (snapshot.hasData) {
            _students =
                snapshot.data!.docs.map((doc) {
                  return Student.fromFirestore(doc);
                }).toList();
          } else {
            _students = [];
          }

          // 4. FILTER LOGIC
          final searchQuery = _searchController.text.toLowerCase();
          _filteredStudents =
              _students.where((student) {
                final matchesSearch =
                    student.name.toLowerCase().contains(searchQuery) ||
                    student.department.toLowerCase().contains(searchQuery) ||
                    student.email.toLowerCase().contains(searchQuery);

                final matchesFilter =
                    _selectedFilter == 'All' ||
                    student.department == _selectedFilter ||
                    student.year.toString() == _selectedFilter;

                return matchesSearch && matchesFilter;
              }).toList();

          // 5. UI return karein
          return TabBarView(
            controller: _tabController,
            children: [
              _buildStudentsList('all'),
              _buildStudentsList('active'),
              _buildStudentsList('inactive'),
              _buildStudentsList('graduated'),
            ],
          );
        },
      ),

      // --------------------------------------------------
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddStudentDialog(),
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text('Add Student', style: TextStyle(color: Colors.white)),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }
}
