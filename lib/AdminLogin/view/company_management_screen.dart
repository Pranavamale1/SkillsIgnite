// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // 1. Company Model (Updated with copyWith for state management)
// class Company {
//   final int id;
//   final String name;
//   final String email;
//   final String phone;
//   final String website;
//   final String industry;
//   final String size;
//   final String location;
//   final String description;
//   final String status; // 'active', 'pending', 'suspended'
//   final DateTime registrationDate;
//   final bool isVerified;
//   final double rating;
//   final int totalJobs;
//   final int activeJobs;
//   final int totalHires;
//   final int foundedYear;
//   final String headquarters;
//   final String employees;
//   final List<String> benefits;
//   final Map<String, String> socialLinks;
//   final DateTime joinDate;
//   final int employeeCount;

//   Company({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.website,
//     required this.industry,
//     required this.size,
//     required this.location,
//     required this.description,
//     required this.status,
//     required this.registrationDate,
//     required this.isVerified,
//     required this.rating,
//     required this.totalJobs,
//     required this.activeJobs,
//     required this.totalHires,
//     required this.foundedYear,
//     required this.headquarters,
//     required this.employees,
//     required this.benefits,
//     required this.socialLinks,
//     required this.joinDate,
//     required this.employeeCount,
//   });

//   // copyWith method for state updates (used in edit/status change)
//   Company copyWith({
//     String? status,
//     String? name,
//     String? email,
//     String? industry,
//     String? location,
//     double? rating,
//     String? phone,
//     String? website,
//     String? size,
//     String? description,
//     bool? isVerified,
//   }) {
//     return Company(
//       id: id,
//       name: name ?? this.name,
//       email: email ?? this.email,
//       phone: phone ?? this.phone,
//       website: website ?? this.website,
//       industry: industry ?? this.industry,
//       size: size ?? this.size,
//       location: location ?? this.location,
//       description: description ?? this.description,
//       status: status ?? this.status,
//       registrationDate: registrationDate,
//       isVerified: isVerified ?? this.isVerified,
//       rating: rating ?? this.rating,
//       totalJobs: totalJobs, // Simplified for this minimal form
//       activeJobs: activeJobs, // Simplified for this minimal form
//       totalHires: totalHires, // Simplified for this minimal form
//       foundedYear: foundedYear,
//       headquarters: headquarters,
//       employees: employees,
//       benefits: benefits,
//       socialLinks: socialLinks,
//       joinDate: joinDate,
//       employeeCount: employeeCount,
//     );
//   }
// }

// // 2. AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
// }

// // =======================================================
// // ANIMATED CARD WRAPPER (Staggered List Entry)
// // =======================================================
// class AnimatedEntryCard extends StatefulWidget {
//   final Widget child;
//   final int index;
//   final Duration delay;

//   const AnimatedEntryCard({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = const Duration(milliseconds: 50),
//   });

//   @override
//   State<AnimatedEntryCard> createState() => _AnimatedEntryCardState();
// }

// class _AnimatedEntryCardState extends State<AnimatedEntryCard>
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
//             offset: Offset(0, 50 * (1 - _animation.value)),
//             child: child,
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // COMPANY MODAL WIDGETS (DETAIL, ADD/EDIT)
// // =======================================================

// // --- Detail Modal ---
// class _CompanyDetailModal extends StatelessWidget {
//   final Company company;

//   const _CompanyDetailModal({required this.company});

//   Widget _buildDetailRow(String label, String value, IconData icon) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 18, color: AppTheme.primaryColor.withOpacity(0.7)),
//           const SizedBox(width: 10),
//           SizedBox(
//             width: 110,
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
//               style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'active':
//         return Colors.green.shade600;
//       case 'pending':
//         return Colors.orange.shade600;
//       case 'suspended':
//         return Colors.red.shade600;
//       default:
//         return Colors.grey;
//     }
//   }

//   List<Color> _getCompanyGradient(String industry) {
//     final defaultGradient = [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
//     switch (industry) {
//       case 'Technology':
//         return AppTheme.primaryGradient;
//       case 'Design & Creative':
//         return [const Color(0xFFEC4899), const Color(0xFFD946EF)];
//       case 'Fintech':
//         return AppTheme.successGradient;
//       case 'Consulting':
//         return AppTheme.infoGradient;
//       default:
//         return defaultGradient;
//     }
//   }

//   Widget _buildDetailMetric(
//     String title,
//     String value,
//     IconData icon,
//     List<Color> gradient,
//   ) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(colors: gradient),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, color: Colors.white, size: 24),
//             const SizedBox(height: 4),
//             Text(
//               value,
//               style: const TextStyle(
//                 color: Colors.white,
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             Text(
//               title,
//               style: TextStyle(
//                 color: Colors.white.withOpacity(0.8),
//                 fontSize: 12,
//               ),
//               textAlign: TextAlign.center,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDetailSection(
//     String title,
//     List<Widget> children,
//     BuildContext context,
//   ) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: AppTheme.primaryColor,
//             ),
//           ),
//           const Divider(height: 20, thickness: 1),
//           ...children,
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final statusColor = _getStatusColor(company.status);
//     final statusDisplay = company.status.toUpperCase();
//     final gradient = _getCompanyGradient(company.industry);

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
//             boxShadow: [
//               BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10),
//             ],
//           ),
//           child: ListView(
//             controller: scrollController,
//             children: [
//               // --- HEADER SECTION ---
//               Container(
//                 padding: const EdgeInsets.all(25),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(colors: gradient),
//                   borderRadius: const BorderRadius.vertical(
//                     top: Radius.circular(25),
//                   ),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       company.name,
//                       style: const TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       company.industry,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         color: Colors.white70,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Chip(
//                       label: Text(statusDisplay),
//                       backgroundColor: Colors.white.withOpacity(0.9),
//                       labelStyle: TextStyle(
//                         color: statusColor,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               // --- KEY METRICS ---
//               _buildDetailSection('Key Metrics', [
//                 Row(
//                   children: [
//                     _buildDetailMetric(
//                       'Rating',
//                       company.rating.toString(),
//                       Icons.star,
//                       AppTheme.warningGradient,
//                     ),
//                     const SizedBox(width: 10),
//                     _buildDetailMetric(
//                       'Jobs Open',
//                       company.activeJobs.toString(),
//                       Icons.work,
//                       AppTheme.primaryGradient,
//                     ),
//                     const SizedBox(width: 10),
//                     _buildDetailMetric(
//                       'Total Hires',
//                       company.totalHires.toString(),
//                       Icons.people,
//                       AppTheme.successGradient,
//                     ),
//                   ],
//                 ),
//               ], context),

//               // --- GENERAL DETAILS ---
//               _buildDetailSection('Company Overview', [
//                 _buildDetailRow(
//                   'Headquarters',
//                   company.headquarters,
//                   Icons.location_on,
//                 ),
//                 _buildDetailRow(
//                   'Employee Size',
//                   company.employees,
//                   Icons.group,
//                 ),
//                 _buildDetailRow(
//                   'Founded',
//                   company.foundedYear.toString(),
//                   Icons.date_range,
//                 ),
//                 _buildDetailRow(
//                   'Joined',
//                   company.joinDate.toLocal().toString().split(' ')[0],
//                   Icons.calendar_today,
//                 ),
//                 _buildDetailRow('Website', company.website, Icons.link),
//               ], context),

//               // --- DESCRIPTION ---
//               _buildDetailSection('Description', [
//                 Text(
//                   company.description,
//                   style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
//                 ),
//               ], context),

//               // --- ACTION BUTTON ---
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: ElevatedButton.icon(
//                   onPressed: () {
//                     Navigator.pop(context);
//                     // Access the state method via the static helper
//                     CompanyManagementScreen.of(
//                       context,
//                     )?._handleCompanyAction('edit', company);
//                   },
//                   icon: const Icon(Icons.edit, color: Colors.white),
//                   label: const Text(
//                     'Edit Profile',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.primaryColor,
//                     minimumSize: const Size(double.infinity, 50),
//                   ),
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

// // --- Add/Edit Modal Base ---
// class _CompanyFormModal extends StatefulWidget {
//   final Company? company;
//   final Function(Company) onSubmit;

//   const _CompanyFormModal({this.company, required this.onSubmit});

//   @override
//   State<_CompanyFormModal> createState() => _CompanyFormModalState();
// }

// class _CompanyFormModalState extends State<_CompanyFormModal> {
//   final _formKey = GlobalKey<FormState>();

//   // Form fields
//   late String _name;
//   late String _email;
//   late String _industry;
//   late String _location;
//   late double _rating;

//   final List<String> _industries = [
//     'Technology',
//     'Design & Creative',
//     'Fintech',
//     'Consulting',
//     'Healthcare',
//     'Education',
//   ];
//   final List<String> _locations = [
//     'Pune',
//     'New York',
//     'Austin, TX',
//     'Chicago, IL',
//     'Boston',
//     'London',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _name = widget.company?.name ?? '';
//     _email = widget.company?.email ?? '';
//     // Safely initialize dropdown values
//     _industry = widget.company?.industry ?? _industries.first;
//     _location = widget.company?.location ?? _locations.first;
//     _rating = widget.company?.rating ?? 4.0;
//   }

//   Widget _buildTextField({
//     required String label,
//     required IconData icon,
//     required String value,
//     required ValueSetter<String> onSaved,
//     FormFieldValidator<String>? validator,
//     TextInputType keyboardType = TextInputType.text,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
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

//       final isEdit = widget.company != null;

//       final Company newOrUpdatedCompany;

//       if (isEdit) {
//         newOrUpdatedCompany = widget.company!.copyWith(
//           name: _name,
//           email: _email,
//           industry: _industry,
//           location: _location,
//           rating: _rating,
//         );
//       } else {
//         // Create a new company with sensible defaults for fields not in the minimal form
//         newOrUpdatedCompany = Company(
//           id: DateTime.now().millisecondsSinceEpoch,
//           name: _name,
//           email: _email,
//           industry: _industry,
//           location: _location,
//           rating: _rating,
//           // Fixed/Default values for new entry
//           phone: 'N/A',
//           website: 'N/A',
//           description: 'New company profile, pending full review.',
//           status: 'pending',
//           registrationDate: DateTime.now(),
//           isVerified: false,
//           totalJobs: 0,
//           activeJobs: 0,
//           totalHires: 0,
//           foundedYear: DateTime.now().year,
//           headquarters: 'N/A',
//           employees: 'Small (10-50 employees)',
//           benefits: [],
//           socialLinks: {},
//           joinDate: DateTime.now(),
//           employeeCount: 0,
//           size: 'Small (10-50 employees)',
//         );
//       }

//       widget.onSubmit(newOrUpdatedCompany);
//       Navigator.of(context).pop();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isEdit = widget.company != null;
//     final title = isEdit ? 'Edit Company Profile' : 'Add New Company';
//     final submitLabel = isEdit ? 'Save Changes' : 'Submit & Add Company';
//     final submitColor =
//         isEdit ? AppTheme.infoGradient.first : AppTheme.successGradient.first;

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
//               Text(
//                 title,
//                 style: const TextStyle(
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
//                     // 1. Company Name
//                     _buildTextField(
//                       label: 'Company Name',
//                       icon: Icons.business,
//                       value: _name,
//                       onSaved: (v) => _name = v,
//                       validator: (v) => v!.isEmpty ? 'Name is required.' : null,
//                     ),

//                     // 2. Email
//                     _buildTextField(
//                       label: 'Email',
//                       icon: Icons.email,
//                       value: _email,
//                       onSaved: (v) => _email = v,
//                       validator:
//                           (v) => !v!.contains('@') ? 'Invalid email.' : null,
//                       keyboardType: TextInputType.emailAddress,
//                     ),

//                     // 3. Industry Dropdown
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 16),
//                       child: DropdownButtonFormField<String>(
//                         value: _industry,
//                         decoration: InputDecoration(
//                           labelText: 'Industry',
//                           prefixIcon: const Icon(
//                             Icons.category,
//                             color: AppTheme.primaryColor,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                         ),
//                         items:
//                             _industries
//                                 .map(
//                                   (ind) => DropdownMenuItem(
//                                     value: ind,
//                                     child: Text(ind),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (value) => setState(() => _industry = value!),
//                         onSaved: (value) => _industry = value!,
//                       ),
//                     ),

//                     // 4. Location Dropdown
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 16),
//                       child: DropdownButtonFormField<String>(
//                         value: _location,
//                         decoration: InputDecoration(
//                           labelText: 'Headquarters Location',
//                           prefixIcon: const Icon(
//                             Icons.location_city,
//                             color: AppTheme.primaryColor,
//                           ),
//                           border: OutlineInputBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           filled: true,
//                           fillColor: Colors.grey.shade50,
//                         ),
//                         items:
//                             _locations
//                                 .map(
//                                   (loc) => DropdownMenuItem(
//                                     value: loc,
//                                     child: Text(loc),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (value) => setState(() => _location = value!),
//                         onSaved: (value) => _location = value!,
//                       ),
//                     ),

//                     // 5. Rating (Edit only)
//                     if (isEdit)
//                       _buildTextField(
//                         label: 'Rating (1.0 - 5.0)',
//                         icon: Icons.star,
//                         value: _rating.toStringAsFixed(1),
//                         keyboardType: const TextInputType.numberWithOptions(
//                           decimal: true,
//                         ),
//                         onSaved: (v) => _rating = double.tryParse(v) ?? 4.0,
//                         validator: (value) {
//                           final val = double.tryParse(value ?? '');
//                           if (val == null || val < 1.0 || val > 5.0) {
//                             return 'Enter a valid rating (1.0 to 5.0).';
//                           }
//                           return null;
//                         },
//                       ),

//                     const SizedBox(height: 30),

//                     // Submit Button
//                     ElevatedButton.icon(
//                       onPressed: _submitForm,
//                       icon: Icon(
//                         isEdit ? Icons.save : Icons.add,
//                         color: Colors.white,
//                       ),
//                       label: Text(
//                         submitLabel,
//                         style: const TextStyle(
//                           fontSize: 18,
//                           color: Colors.white,
//                         ),
//                       ),
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: submitColor,
//                         minimumSize: const Size(double.infinity, 55),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         elevation: 5,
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
// // COMPANY MANAGEMENT SCREEN (Stateful Widget)
// // =======================================================

// class CompanyManagementScreen extends StatefulWidget {
//   const CompanyManagementScreen({super.key});

//   @override
//   State<CompanyManagementScreen> createState() =>
//       _CompanyManagementScreenState();

//   // Static method to easily access the State instance's methods from other widgets
//   static _CompanyManagementScreenState? of(BuildContext context) =>
//       context.findAncestorStateOfType<_CompanyManagementScreenState>();
// }

// class _CompanyManagementScreenState extends State<CompanyManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All'; // Filters by Industry or Size
//   List<Company> _companies = [];
//   List<Company> _filteredCompanies = [];

//   // Data for filtering chips
//   final List<String> _industries = [
//     'Technology',
//     'Design & Creative',
//     'Fintech',
//     'Consulting',
//     'Education',
//   ];
//   final List<String> _sizes = ['Small', 'Medium', 'Large'];

//   // Centralized AnimationController for the Quick Stats Cards
//   late AnimationController _statCardController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);

//     // Initialize stat card animation controller
//     _statCardController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _loadMockCompanies();
//     _searchController.addListener(_filterCompanies);

//     // FIX: Add listener to TabController to reset stat animation on tab change
//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) {
//         // Restart the animation for the Quick Stats on new tab view
//         _statCardController.forward(from: 0.0);
//       }
//     });

//     // Start the stat animation immediately after the first frame is built
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _statCardController.forward(from: 0.0);
//     });
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _searchController.dispose();
//     _statCardController.dispose();
//     super.dispose();
//   }

//   // --- Data Management Logic ---

//   void _loadMockCompanies() {
//     final random = Random();
//     final List<Company> mockData = [];
//     final List<String> statuses = ['active', 'pending', 'suspended'];
//     final List<String> locations = [
//       'Pune',
//       'New York',
//       'Austin, TX',
//       'Chicago, IL',
//       'Boston',
//       'London',
//     ];
//     final List<String> baseIndustries = [
//       'Technology',
//       'Design & Creative',
//       'Fintech',
//       'Consulting',
//       'Education',
//     ];

//     for (int i = 1; i <= 20; i++) {
//       final industry = baseIndustries[random.nextInt(baseIndustries.length)];
//       final status = statuses[random.nextInt(statuses.length)];
//       final sizeIndex = random.nextInt(_sizes.length);
//       final sizeLabel = _sizes[sizeIndex];

//       String employeesRange;
//       int employeeCount;
//       if (sizeLabel == 'Small') {
//         employeesRange = '10-50 employees';
//         employeeCount = 10 + random.nextInt(40);
//       } else if (sizeLabel == 'Medium') {
//         employeesRange = '100-500 employees';
//         employeeCount = 100 + random.nextInt(400);
//       } else {
//         employeesRange = '1000+ employees';
//         employeeCount = 1000 + random.nextInt(4000);
//       }

//       mockData.add(
//         Company(
//           id: i,
//           name: 'Company $i Inc.',
//           email: 'company$i@email.com',
//           phone: 'N/A',
//           website: 'www.comp$i.com',
//           location: locations[random.nextInt(locations.length)],
//           description:
//               'A leading ${industry.toLowerCase()} firm focusing on innovation and growth.',
//           status: status,
//           registrationDate: DateTime.now().subtract(
//             Duration(days: random.nextInt(1000)),
//           ),
//           isVerified: random.nextBool(),
//           rating: double.parse(
//             (random.nextDouble() * 1.5 + 3.5).toStringAsFixed(1),
//           ),
//           totalJobs: random.nextInt(30),
//           activeJobs: random.nextInt(10),
//           totalHires: random.nextInt(200),
//           foundedYear: 2000 + random.nextInt(25),
//           headquarters: 'HQ $i',
//           employees: employeesRange,
//           benefits: ['Standard'],
//           socialLinks: {},
//           joinDate: DateTime.now().subtract(
//             Duration(days: random.nextInt(500)),
//           ),
//           employeeCount: employeeCount,
//           size: sizeLabel, // Use label for easy filtering
//           industry: industry,
//         ),
//       );
//     }

//     _companies = mockData;
//     _filteredCompanies = _companies;
//   }

//   void _filterCompanies() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredCompanies =
//           _companies.where((company) {
//             final matchesSearch =
//                 company.name.toLowerCase().contains(searchQuery) ||
//                 company.industry.toLowerCase().contains(searchQuery) ||
//                 company.location.toLowerCase().contains(searchQuery);

//             // Filter chip logic: match 'All', Industry, or Size label
//             final matchesFilter =
//                 _selectedFilter == 'All' ||
//                 company.industry == _selectedFilter ||
//                 company.size == _selectedFilter;

//             return matchesSearch && matchesFilter;
//           }).toList();

//       // Restart stat card animation when filter chips change
//       _statCardController.forward(from: 0.0);
//     });
//   }

//   void _handleCompanySubmission(Company newOrUpdatedCompany) {
//     setState(() {
//       final index = _companies.indexWhere(
//         (c) => c.id == newOrUpdatedCompany.id,
//       );
//       if (index != -1) {
//         _companies[index] = newOrUpdatedCompany;
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('${newOrUpdatedCompany.name} updated.'),
//             backgroundColor: AppTheme.infoGradient.first,
//           ),
//         );
//       } else {
//         _companies.add(newOrUpdatedCompany);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text('${newOrUpdatedCompany.name} added (Pending).'),
//             backgroundColor: AppTheme.successGradient.first,
//           ),
//         );
//       }
//       _filterCompanies();
//     });
//   }

//   void _showAddCompanyDialog() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder:
//           (context) => _CompanyFormModal(onSubmit: _handleCompanySubmission),
//     );
//   }

//   void _showCompanyDetails(Company company) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => _CompanyDetailModal(company: company),
//     );
//   }

//   void _handleCompanyAction(String action, Company company) {
//     String? newStatus;
//     switch (action) {
//       case 'view':
//         _showCompanyDetails(company);
//         return;
//       case 'edit':
//         showModalBottomSheet(
//           context: context,
//           isScrollControlled: true,
//           backgroundColor: Colors.transparent,
//           builder:
//               (context) => _CompanyFormModal(
//                 company: company,
//                 onSubmit: _handleCompanySubmission,
//               ),
//         );
//         return;
//       case 'approve':
//       case 'activate':
//         newStatus = 'active';
//         break;
//       case 'suspend':
//         newStatus = 'suspended';
//         break;
//       case 'delete':
//         _showDeleteConfirmation(company);
//         return;
//     }

//     if (newStatus != null) {
//       _handleCompanySubmission(company.copyWith(status: newStatus));
//     }
//   }

//   void _showDeleteConfirmation(Company company) {
//     showDialog(
//       context: context,
//       builder:
//           (context) => AlertDialog(
//             title: const Text('Delete Company'),
//             content: Text('Are you sure you want to delete "${company.name}"?'),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('Cancel'),
//               ),
//               ElevatedButton(
//                 onPressed: () {
//                   setState(() {
//                     _companies.removeWhere((c) => c.id == company.id);
//                     _filterCompanies();
//                   });
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: Text('${company.name} deleted successfully'),
//                       backgroundColor: Colors.red,
//                     ),
//                   );
//                 },
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.red,
//                   foregroundColor: Colors.white,
//                 ),
//                 child: const Text('Delete'),
//               ),
//             ],
//           ),
//     );
//   }

//   // --- UI Component Builders ---

//   // ANIMATED WRAPPER for Quick Stats
//   Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
//     final Animation<double> animation = CurvedAnimation(
//       parent: _statCardController,
//       curve: Interval(
//         delayFactor,
//         min(1.0, delayFactor + 0.3),
//         curve: Curves.easeOutBack,
//       ),
//     );

//     return AnimatedBuilder(
//       animation: _statCardController,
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
//   }

//   Widget _buildStatCard(
//     String title,
//     String value,
//     IconData icon,
//     List<Color> gradient,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: gradient),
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
//           Icon(icon, color: Colors.white, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 30,
//               fontWeight: FontWeight.w900,
//             ),
//           ),
//           Text(
//             title,
//             style: TextStyle(
//               color: Colors.white.withOpacity(0.9),
//               fontSize: 14,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQuickStats() {
//     // Only count companies visible in the currently active tab list
//     final currentStatusFilter =
//         ['all', 'active', 'pending', 'suspended'][_tabController.index];

//     final currentList =
//         _companies.where((c) {
//           if (currentStatusFilter == 'all') return true;
//           return c.status == currentStatusFilter;
//         }).toList();

//     final total = currentList.length.toString();
//     final verified = currentList.where((c) => c.isVerified).length.toString();
//     final openJobs =
//         currentList.fold(0, (sum, c) => sum + c.activeJobs).toString();

//     final totalCard = _buildStatCard(
//       'Companies in View',
//       total,
//       Icons.business,
//       AppTheme.primaryGradient,
//     );
//     final verifiedCard = _buildStatCard(
//       'Verified in View',
//       verified,
//       Icons.verified,
//       AppTheme.successGradient,
//     );
//     final jobsCard = _buildStatCard(
//       'Active Jobs',
//       openJobs,
//       Icons.work,
//       AppTheme.warningGradient,
//     );

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Expanded(child: _buildAnimatedStatCard(totalCard, 0.0)),
//           const SizedBox(width: 12),
//           Expanded(child: _buildAnimatedStatCard(verifiedCard, 0.1)),
//           const SizedBox(width: 12),
//           Expanded(child: _buildAnimatedStatCard(jobsCard, 0.2)),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchAndFilters() {
//     // Combine Industries and Sizes for filters
//     final List<String> availableFilters = ['All', ..._industries, ..._sizes];

//     return Container(
//       color: const Color(0xFFF7F7F7), // Match scaffold background
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             decoration: InputDecoration(
//               hintText: 'Search by name, industry, or location...',
//               prefixIcon: const Icon(Icons.search),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//               filled: true,
//               fillColor: Colors.white,
//             ),
//           ),
//           const SizedBox(height: 12),
//           SingleChildScrollView(
//             scrollDirection: Axis.horizontal,
//             child: Row(
//               children:
//                   availableFilters.map((filter) {
//                     final isSelected = _selectedFilter == filter;
//                     return Padding(
//                       padding: const EdgeInsets.only(right: 8),
//                       child: FilterChip(
//                         label: Text(filter),
//                         selected: isSelected,
//                         onSelected: (selected) {
//                           setState(() {
//                             _selectedFilter = selected ? filter : 'All';
//                             _filterCompanies();
//                           });
//                         },
//                         backgroundColor: Colors.white,
//                         selectedColor: AppTheme.primaryColor.withOpacity(0.2),
//                         checkmarkColor: AppTheme.primaryColor,
//                         labelStyle: TextStyle(
//                           color:
//                               isSelected
//                                   ? AppTheme.primaryColor
//                                   : Colors.grey.shade700,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(20),
//                           side: BorderSide(
//                             color:
//                                 isSelected
//                                     ? AppTheme.primaryColor
//                                     : Colors.grey.shade300,
//                           ),
//                         ),
//                       ),
//                     );
//                   }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Utility helpers (unchanged)
//   List<Color> _getCompanyGradient(String industry) {
//     final defaultGradient = [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
//     switch (industry) {
//       case 'Technology':
//         return AppTheme.primaryGradient;
//       case 'Design & Creative':
//         return [const Color(0xFFEC4899), const Color(0xFFD946EF)];
//       case 'Fintech':
//         return AppTheme.successGradient;
//       case 'Consulting':
//         return AppTheme.infoGradient;
//       case 'Education':
//         return [const Color(0xFFEF4444), const Color(0xFFF97316)];
//       default:
//         return defaultGradient;
//     }
//   }

//   IconData _getIndustryIcon(String industry) {
//     switch (industry) {
//       case 'Technology':
//         return Icons.computer;
//       case 'Design & Creative':
//         return Icons.palette;
//       case 'Fintech':
//         return Icons.account_balance;
//       case 'Consulting':
//         return Icons.business_center;
//       case 'Education':
//         return Icons.school;
//       default:
//         return Icons.business;
//     }
//   }

//   Widget _buildMetric(String label, String value) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           value,
//           style: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: AppTheme.primaryColor,
//           ),
//         ),
//         Text(
//           label,
//           style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
//         ),
//       ],
//     );
//   }

//   // Company Card
//   Widget _buildCompanyCard(Company company) {
//     return Card(
//       elevation: 8,
//       shadowColor: AppTheme.primaryColor.withOpacity(0.2),
//       margin: const EdgeInsets.only(bottom: 16),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: BorderSide(color: Colors.grey.shade100, width: 1.5),
//       ),
//       child: InkWell(
//         onTap: () => _showCompanyDetails(company),
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           color: Colors.white,
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     // Company Icon/Avatar
//                     width: 60,
//                     height: 60,
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: _getCompanyGradient(company.industry),
//                       ),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Icon(
//                       _getIndustryIcon(company.industry),
//                       color: Colors.white,
//                       size: 28,
//                     ),
//                   ),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Expanded(
//                               child: Text(
//                                 company.name,
//                                 style: const TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                             if (company
//                                 .isVerified) // Show checkmark for verified
//                               Icon(
//                                 Icons.verified,
//                                 color: Colors.blue.shade600,
//                                 size: 20,
//                               ),
//                           ],
//                         ),
//                         Text(
//                           '${company.industry} | ${company.size}',
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 14,
//                           ),
//                         ),
//                         Row(
//                           children: [
//                             Icon(
//                               Icons.location_on,
//                               size: 14,
//                               color: Colors.grey.shade500,
//                             ),
//                             const SizedBox(width: 4),
//                             Text(
//                               company.location,
//                               style: TextStyle(
//                                 color: Colors.grey.shade500,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                   // Three dots menu
//                   PopupMenuButton<String>(
//                     onSelected: (value) => _handleCompanyAction(value, company),
//                     itemBuilder:
//                         (context) => [
//                           const PopupMenuItem(
//                             value: 'view',
//                             child: Text('View Details'),
//                           ),
//                           const PopupMenuItem(
//                             value: 'edit',
//                             child: Text('Edit Profile'),
//                           ),
//                           if (company.status == 'pending')
//                             const PopupMenuItem(
//                               value: 'approve',
//                               child: Text('Approve/Activate'),
//                             ),
//                           if (company.status == 'active')
//                             const PopupMenuItem(
//                               value: 'suspend',
//                               child: Text('Suspend'),
//                             ),
//                           if (company.status == 'suspended')
//                             const PopupMenuItem(
//                               value: 'activate',
//                               child: Text('Activate'),
//                             ),
//                           const PopupMenuItem(
//                             value: 'delete',
//                             child: Text('Delete'),
//                           ),
//                         ],
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Text(
//                 company.description,
//                 style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
//                 maxLines: 2,
//                 overflow: TextOverflow.ellipsis,
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   _buildMetric('Jobs Open', company.activeJobs.toString()),
//                   const SizedBox(width: 20),
//                   _buildMetric('Total Hires', company.totalHires.toString()),
//                   const SizedBox(width: 20),
//                   _buildMetric('Rating', company.rating.toString()),
//                   const Spacer(),
//                   // Status badge
//                   _buildStatusBadge(company.status),
//                 ],
//               ),
//             ],
//           ),
//         ),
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
//       case 'pending':
//         color = Colors.orange;
//         icon = Icons.pending;
//         break;
//       case 'suspended':
//         color = Colors.red;
//         icon = Icons.block;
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

//   // --- Company List View Builder ---
//   Widget _buildCompaniesList(String statusFilter) {
//     List<Company> companies =
//         _filteredCompanies.where((company) {
//           if (statusFilter == 'all') return true;
//           return company.status == statusFilter;
//         }).toList();

//     const int fixedHeaderCount = 2; // For Search/Filter and Quick Stats

//     if (companies.isEmpty) {
//       return ListView(
//         padding: const EdgeInsets.all(0),
//         children: [
//           _buildSearchAndFilters(),
//           _buildQuickStats(),
//           const SizedBox(height: 64),
//           Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 Icon(
//                   Icons.business_outlined,
//                   size: 64,
//                   color: Colors.grey.shade400,
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   'No Companies Found',
//                   style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
//                 ),
//                 Text(
//                   'Adjust your search or filters.',
//                   style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.builder(
//       itemCount: companies.length + fixedHeaderCount,
//       padding: const EdgeInsets.only(top: 0),
//       itemBuilder: (context, index) {
//         if (index == 0) return _buildSearchAndFilters();
//         if (index == 1) return _buildQuickStats();

//         final companyIndex = index - fixedHeaderCount;
//         final company = companies[companyIndex];

//         return AnimatedEntryCard(
//           index: companyIndex,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: _buildCompanyCard(company),
//           ),
//         );
//       },
//     );
//   }

//   // --- Main Build Method ---

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       appBar: AppBar(
//         title: const Text('Company Management'),
//         backgroundColor: Colors.white,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           tabs: const [
//             Tab(text: 'All Companies'),
//             Tab(text: 'Active'),
//             Tab(text: 'Pending'),
//             Tab(text: 'Suspended'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildCompaniesList('all'),
//           _buildCompaniesList('active'),
//           _buildCompaniesList('pending'),
//           _buildCompaniesList('suspended'),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddCompanyDialog(),
//         icon: const Icon(Icons.add_business, color: Colors.white),
//         label: const Text('Add Company', style: TextStyle(color: Colors.white)),
//         backgroundColor: AppTheme.primaryColor,
//       ),
//     );
//   }
// }

// // =======================================================
// // Main function to run the app
// // =======================================================

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Company Management App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: AppTheme.primaryColor,
//         // Define a minimal primarySwatch based on the primary color
//         primarySwatch: MaterialColor(
//           AppTheme.primaryColor.value,
//           const <int, Color>{
//             50: Color(0xFFE3E5E8),
//             500: AppTheme.primaryColor,
//             900: Color(0xFF071227),
//           },
//         ),
//         scaffoldBackgroundColor: const Color(0xFFF7F7F7),
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.white,
//           foregroundColor: AppTheme.primaryColor,
//         ),
//       ),
//       home: const CompanyManagementScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

// =======================================================
// --- PATH HELPER CLASS AND APP ID ---
// =======================================================
class FirestorePaths {
  static String companyCollection(String appId) =>
      '/artifacts/$appId/public/data/companies';
}

const String DOC_ID_LAYER_1 = '1:289857891939:android:ff0fb5edc1b69c3e659256';

// =======================================================
// MOCK/PLACEHOLDER MODELS & THEME
// =======================================================

// 1. Company Model (FINAL CORRECTED VERSION for Firebase Fields)
class Company {
  final String? id;
  final String name;
  final String registeredEmail;
  final String phone;
  final String website;
  final String industry;
  final String size;
  final String location;
  final String description;
  final String status;
  final DateTime registrationDate;
  final bool isVerified;
  final double rating;
  final int totalJobs;
  final int activeJobs;
  final int totalHires;
  final int foundedYear;
  final String headquarters;
  final String employees;
  final List<String> benefits;
  final Map<String, String> socialLinks;
  final DateTime joinDate;
  final int employeeCount;
  final Map<String, String> documentUrls;
  final String logoUrl;

  Company({
    this.id,
    required this.name,
    required this.registeredEmail,
    required this.phone,
    required this.website,
    required this.industry,
    required this.size,
    required this.location,
    required this.description,
    required this.status,
    required this.registrationDate,
    required this.isVerified,
    required this.rating,
    required this.totalJobs,
    required this.activeJobs,
    required this.totalHires,
    required this.foundedYear,
    required this.headquarters,
    required this.employees,
    required this.benefits,
    required this.socialLinks,
    required this.joinDate,
    required this.employeeCount,
    required this.documentUrls,
    required this.logoUrl,
  });

  Company copyWith({
    String? id,
    String? status,
    String? name,
    String? email,
    String? industry,
    String? location,
    double? rating,
    String? phone,
    String? website,
    String? size,
    String? description,
    bool? isVerified,
    Map<String, String>? documentUrls,
    String? logoUrl,
  }) {
    return Company(
      id: id ?? this.id,
      name: name ?? this.name,
      registeredEmail: email ?? this.registeredEmail,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      industry: industry ?? this.industry,
      size: size ?? this.size,
      location: location ?? this.location,
      description: description ?? this.description,
      status: status ?? this.status,
      registrationDate: registrationDate,
      isVerified: isVerified ?? this.isVerified,
      rating: rating ?? this.rating,
      totalJobs: totalJobs,
      activeJobs: activeJobs,
      totalHires: totalHires,
      foundedYear: foundedYear,
      headquarters: headquarters,
      employees: employees,
      benefits: benefits,
      socialLinks: socialLinks,
      joinDate: joinDate,
      employeeCount: employeeCount,
      documentUrls: documentUrls ?? this.documentUrls,
      logoUrl: logoUrl ?? this.logoUrl,
    );
  }

  factory Company.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>? ?? {};

    double safeParseDouble(dynamic val, double defaultVal) {
      if (val is int) return val.toDouble();
      if (val is double) return val;
      return defaultVal;
    }

    int safeParseInt(dynamic val, int defaultVal) {
      if (val is int) return val;
      if (val is double) return val.toInt();
      return defaultVal;
    }

    return Company(
      // Fields Mapped from Firebase:
      id: doc.id,
      name: data['companyName'] ?? 'No Name (Tech)',
      status: data['approvalStatus'] ?? 'pending',
      registrationDate:
          (data['createdAt'] as Timestamp? ?? Timestamp.now()).toDate(),
      logoUrl: data['logoUrl'] ?? 'https://via.placeholder.com/60',
      registeredEmail: data['email'] ?? 'N/A',
      // Other Fields (with defaults):
      documentUrls: Map<String, String>.from(data['documentUrls'] ?? {}),
      phone: data['phone'] ?? 'N/A',
      website: data['website'] ?? 'N/A',
      industry: data['industry'] ?? 'Technology',
      size: data['size'] ?? 'Small',
      location: data['location'] ?? 'Unknown',
      description: data['description'] ?? 'Company Description.',
      isVerified: data['isVerified'] ?? false,
      rating: safeParseDouble(data['rating'], 3.0),
      totalJobs: safeParseInt(data['totalJobs'], 10),
      activeJobs: safeParseInt(data['activeJobs'], 2),
      totalHires: safeParseInt(data['totalHires'], 50),
      foundedYear: safeParseInt(data['foundedYear'], 2020),
      headquarters: data['headquarters'] ?? 'N/A',
      employees: data['employees'] ?? '10-50 employees',
      benefits: List<String>.from(data['benefits'] ?? []),
      socialLinks: Map<String, String>.from(data['socialLinks'] ?? {}),
      joinDate: (data['joinDate'] as Timestamp? ?? Timestamp.now()).toDate(),
      employeeCount: safeParseInt(data['employeeCount'], 0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'companyName': name,
      'approvalStatus': status,
      'email': registeredEmail,
      'logoUrl': logoUrl,
      'phone': phone,
      'website': website,
      'industry': industry,
      'size': size,
      'location': location,
      'description': description,
      'registrationDate': Timestamp.fromDate(registrationDate),
      'isVerified': isVerified,
      'rating': rating,
      'totalJobs': totalJobs,
      'activeJobs': activeJobs,
      'totalHires': totalHires,
      'foundedYear': foundedYear,
      'headquarters': headquarters,
      'employees': employees,
      'benefits': benefits,
      'socialLinks': socialLinks,
      'joinDate': Timestamp.fromDate(joinDate),
      'employeeCount': employeeCount,
      'documentUrls': documentUrls,
    };
  }
}

// 2. AppTheme Placeholder (No Change)
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
}

// =======================================================
// ANIMATED CARD WRAPPER (No Change)
// =======================================================
class AnimatedEntryCard extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;
  const AnimatedEntryCard({
    super.key,
    required this.child,
    required this.index,
    this.delay = const Duration(milliseconds: 50),
  });
  @override
  State<AnimatedEntryCard> createState() => _AnimatedEntryCardState();
}

class _AnimatedEntryCardState extends State<AnimatedEntryCard>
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
// COMPANY MODAL WIDGETS (DETAIL, ADD/EDIT)
// =======================================================

// --- Detail Modal ---
class _CompanyDetailModal extends StatelessWidget {
  final Company company;
  const _CompanyDetailModal({required this.company});

  void _launchDocumentUrl(BuildContext context, String url) async {
    final Uri? uri = Uri.tryParse(url);
    try {
      if (uri != null && await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Could not open document. URL is invalid or blocked.',
            ),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error opening document: $e')));
    }
  }

  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppTheme.primaryColor.withOpacity(0.7)),
          const SizedBox(width: 10),
          SizedBox(
            width: 110,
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
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'approved':
        return Colors.green.shade600;
      case 'pending':
        return Colors.orange.shade600;
      case 'rejected':
        return Colors.red.shade600;
      default:
        return Colors.grey;
    }
  }

  List<Color> _getCompanyGradient(String industry) {
    final defaultGradient = [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
    switch (industry) {
      case 'Technology':
        return AppTheme.primaryGradient;
      case 'Design & Creative':
        return [const Color(0xFFEC4899), const Color(0xFFD946EF)];
      case 'Fintech':
        return AppTheme.successGradient;
      case 'Consulting':
        return AppTheme.infoGradient;
      default:
        return defaultGradient;
    }
  }

  Widget _buildDetailMetric(
    String title,
    String value,
    IconData icon,
    List<Color> gradient,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: gradient),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 12,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(
    String title,
    List<Widget> children,
    BuildContext context,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
          const Divider(height: 20, thickness: 1),
          ...children,
        ],
      ),
    );
  }

  // --- NEW: Document View Menu ---
  void _showDocumentMenu(BuildContext context, Map<String, String> urls) {
    if (urls.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No documents available for this company.'),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Select Document to View",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(),
              ...urls.entries.map((entry) {
                return ListTile(
                  leading: const Icon(
                    Icons.picture_as_pdf,
                    color: AppTheme.primaryColor,
                  ),
                  title: Text(
                    entry.key,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    _launchDocumentUrl(context, entry.value);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }
  // --- END: Document View Menu ---

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(company.status);
    final statusDisplay = company.status.toUpperCase();
    final gradient = _getCompanyGradient(company.industry);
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
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.15), blurRadius: 10),
            ],
          ),
          child: ListView(
            controller: scrollController,
            children: [
              // --- HEADER SECTION ---
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: gradient),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      company.industry,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Chip(
                      label: Text(statusDisplay),
                      backgroundColor: Colors.white.withOpacity(0.9),
                      labelStyle: TextStyle(
                        color: statusColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              // --- KEY METRICS ---
              _buildDetailSection('Key Metrics', [
                Row(
                  children: [
                    _buildDetailMetric(
                      'Rating',
                      company.rating.toString(),
                      Icons.star,
                      AppTheme.warningGradient,
                    ),
                    const SizedBox(width: 10),
                    _buildDetailMetric(
                      'Jobs Open',
                      company.activeJobs.toString(),
                      Icons.work,
                      AppTheme.primaryGradient,
                    ),
                    const SizedBox(width: 10),
                    _buildDetailMetric(
                      'Total Hires',
                      company.totalHires.toString(),
                      Icons.people,
                      AppTheme.successGradient,
                    ),
                  ],
                ),
              ], context),

              // --- ACTION: VIEW DOCUMENTS BUTTON ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10,
                ),
                child: OutlinedButton.icon(
                  icon: const Icon(
                    Icons.folder_open,
                    color: AppTheme.primaryColor,
                  ),
                  label: const Text(
                    'View Compliance Documents',
                    style: TextStyle(
                      color: AppTheme.primaryColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed:
                      () => _showDocumentMenu(context, company.documentUrls),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    side: const BorderSide(
                      color: AppTheme.primaryColor,
                      width: 1.5,
                    ),
                  ),
                ),
              ),

              // --- GENERAL DETAILS ---
              _buildDetailSection('Company Overview', [
                _buildDetailRow(
                  'Headquarters',
                  company.headquarters,
                  Icons.location_on,
                ),
                _buildDetailRow(
                  'Employee Size',
                  company.employees,
                  Icons.group,
                ),
                _buildDetailRow(
                  'Founded',
                  company.foundedYear.toString(),
                  Icons.date_range,
                ),
                _buildDetailRow(
                  'Joined',
                  company.joinDate.toLocal().toString().split(' ')[0],
                  Icons.calendar_today,
                ),
                _buildDetailRow('Website', company.website, Icons.link),
              ], context),

              // --- DESCRIPTION ---
              _buildDetailSection('Description', [
                Text(
                  company.description,
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                ),
              ], context),

              // --- ACTION BUTTON ---
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    CompanyManagementScreen.of(
                      context,
                    )?._handleCompanyAction('edit', company);
                  },
                  icon: const Icon(Icons.edit, color: Colors.white),
                  label: const Text(
                    'Edit Profile',
                    style: TextStyle(color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryColor,
                    minimumSize: const Size(double.infinity, 50),
                  ),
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

// --- Add/Edit Modal Base (Logic Updated) ---
class _CompanyFormModal extends StatefulWidget {
  final Company? company;
  final Function(Company) onSubmit;
  const _CompanyFormModal({this.company, required this.onSubmit});
  @override
  State<_CompanyFormModal> createState() => _CompanyFormModalState();
}

class _CompanyFormModalState extends State<_CompanyFormModal> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late String _email;
  late String _industry;
  late String _location;
  late double _rating;

  final List<String> _industries = [
    'Technology',
    'Design & Creative',
    'Fintech',
    'Consulting',
    'Healthcare',
    'Education',
  ];
  final List<String> _locations = [
    'Pune',
    'New York',
    'Austin, TX',
    'Chicago, IL',
    'Boston',
    'London',
  ];

  @override
  void initState() {
    super.initState();
    _name = widget.company?.name ?? '';
    _email = widget.company?.registeredEmail ?? '';
    _industry = widget.company?.industry ?? _industries.first;
    _location = widget.company?.location ?? _locations.first;
    _rating = widget.company?.rating ?? 4.0;
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required String value,
    required ValueSetter<String> onSaved,
    FormFieldValidator<String>? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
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
      final isEdit = widget.company != null;
      final Company newOrUpdatedCompany;

      if (isEdit) {
        newOrUpdatedCompany = widget.company!.copyWith(
          name: _name,
          email: _email,
          industry: _industry,
          location: _location,
          rating: _rating,
        );
      } else {
        newOrUpdatedCompany = Company(
          id: null,
          name: _name,
          registeredEmail: _email,
          industry: _industry,
          location: _location,
          rating: _rating,
          phone: 'N/A',
          website: 'N/A',
          description: 'New company profile, pending full review.',
          status: 'pending',
          registrationDate: DateTime.now(),
          isVerified: false,
          totalJobs: 0,
          activeJobs: 0,
          totalHires: 0,
          foundedYear: DateTime.now().year,
          headquarters: 'N/A',
          employees: '10-50 employees',
          benefits: [],
          socialLinks: {},
          joinDate: DateTime.now(),
          employeeCount: 0,
          size: 'Small (10-50 employees)',
          documentUrls: {},
          logoUrl: '',
        );
      }
      widget.onSubmit(newOrUpdatedCompany);
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.company != null;
    final title = isEdit ? 'Edit Company Profile' : 'Add New Company';
    final submitLabel = isEdit ? 'Save Changes' : 'Submit & Add Company';
    final submitColor =
        isEdit ? AppTheme.infoGradient.first : AppTheme.successGradient.first;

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
                title,
                style: const TextStyle(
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
                      label: 'Company Name',
                      icon: Icons.business,
                      value: _name,
                      onSaved: (v) => _name = v,
                      validator: (v) => v!.isEmpty ? 'Name is required.' : null,
                    ),
                    _buildTextField(
                      label: 'Email',
                      icon: Icons.email,
                      value: _email,
                      onSaved: (v) => _email = v,
                      validator:
                          (v) => !v!.contains('@') ? 'Invalid email.' : null,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: DropdownButtonFormField<String>(
                        value: _industry,
                        decoration: InputDecoration(
                          labelText: 'Industry',
                          prefixIcon: const Icon(
                            Icons.category,
                            color: AppTheme.primaryColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                        items:
                            _industries
                                .map(
                                  (ind) => DropdownMenuItem(
                                    value: ind,
                                    child: Text(ind),
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (value) => setState(() => _industry = value!),
                        onSaved: (value) => _industry = value!,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: DropdownButtonFormField<String>(
                        value: _location,
                        decoration: InputDecoration(
                          labelText: 'Headquarters Location',
                          prefixIcon: const Icon(
                            Icons.location_city,
                            color: AppTheme.primaryColor,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          filled: true,
                          fillColor: Colors.grey.shade50,
                        ),
                        items:
                            _locations
                                .map(
                                  (loc) => DropdownMenuItem(
                                    value: loc,
                                    child: Text(loc),
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (value) => setState(() => _location = value!),
                        onSaved: (value) => _location = value!,
                      ),
                    ),
                    if (isEdit)
                      _buildTextField(
                        label: 'Rating (1.0 - 5.0)',
                        icon: Icons.star,
                        value: _rating.toStringAsFixed(1),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onSaved: (v) => _rating = double.tryParse(v) ?? 4.0,
                        validator: (value) {
                          final val = double.tryParse(value ?? '');
                          if (val == null || val < 1.0 || val > 5.0) {
                            return 'Enter a valid rating (1.0 to 5.0).';
                          }
                          return null;
                        },
                      ),
                    const SizedBox(height: 30),
                    ElevatedButton.icon(
                      onPressed: _submitForm,
                      icon: Icon(
                        isEdit ? Icons.save : Icons.add,
                        color: Colors.white,
                      ),
                      label: Text(
                        submitLabel,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: submitColor,
                        minimumSize: const Size(double.infinity, 55),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 5,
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
// COMPANY MANAGEMENT SCREEN (Stateful Widget)
// =======================================================

class CompanyManagementScreen extends StatefulWidget {
  const CompanyManagementScreen({super.key});
  @override
  State<CompanyManagementScreen> createState() =>
      _CompanyManagementScreenState();
  static _CompanyManagementScreenState? of(BuildContext context) =>
      context.findAncestorStateOfType<_CompanyManagementScreenState>();
}

class _CompanyManagementScreenState extends State<CompanyManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  List<Company> _companies = [];
  List<Company> _filteredCompanies = [];

  final List<String> _industries = [
    'Technology',
    'Design & Creative',
    'Fintech',
    'Consulting',
    'Education',
  ];
  final List<String> _sizes = ['Small', 'Medium', 'Large'];

  late AnimationController _statCardController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _statCardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _searchController.addListener(_filterCompanies);
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _filterCompanies();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _statCardController.dispose();
    super.dispose();
  }

  // --- Firebase Path Reference and CRUD Logic ---
  CollectionReference<Map<String, dynamic>> _getCompanyCollection() {
    return FirebaseFirestore.instance.collection(
      FirestorePaths.companyCollection(DOC_ID_LAYER_1),
    );
  }

  void _handleCompanySubmission(Company company) {
    Map<String, dynamic> companyData = company.toMap();

    if (company.id != null) {
      // UPDATE logic
      _getCompanyCollection()
          .doc(company.id!)
          .update(companyData)
          .then((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${company.name} updated.'),
                backgroundColor: AppTheme.infoGradient.first,
              ),
            );
          })
          .catchError((error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to update: $error'),
                backgroundColor: AppTheme.errorGradient.first,
              ),
            );
          });
    } else {
      // ADD NEW logic
      _getCompanyCollection()
          .add(companyData)
          .then((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${company.name} added (Pending).'),
                backgroundColor: AppTheme.successGradient.first,
              ),
            );
          })
          .catchError((error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Failed to add: $error'),
                backgroundColor: AppTheme.errorGradient.first,
              ),
            );
          });
    }
  }

  void _filterCompanies() {
    setState(() {});
  }

  void _showAddCompanyDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => _CompanyFormModal(onSubmit: _handleCompanySubmission),
    );
  }

  void _showCompanyDetails(Company company) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _CompanyDetailModal(company: company),
    );
  }

  void _handleCompanyAction(String action, Company company) {
    if (company.id == null) return;
    String? firebaseStatus;
    switch (action) {
      case 'view':
        _showCompanyDetails(company);
        return;
      case 'edit':
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder:
              (context) => _CompanyFormModal(
                company: company,
                onSubmit: _handleCompanySubmission,
              ),
        );
        return;
      case 'approve':
      case 'activate':
        firebaseStatus = 'approved';
        break;
      case 'suspend':
        firebaseStatus = 'rejected';
        break; // Suspend maps to rejected for Suspended tab
      case 'delete':
        _showDeleteConfirmation(company);
        return;
    }

    if (firebaseStatus != null) {
      _getCompanyCollection()
          .doc(company.id!)
          .update({'approvalStatus': firebaseStatus})
          .then((_) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  '${company.name} status updated to $firebaseStatus',
                ),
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
  }

  void _showDeleteConfirmation(Company company) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Company'),
            content: Text('Are you sure you want to delete "${company.name}"?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  _getCompanyCollection()
                      .doc(company.id!)
                      .delete()
                      .then((_) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              '${company.name} deleted successfully',
                            ),
                            backgroundColor: Colors.red,
                          ),
                        );
                      })
                      .catchError((error) {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Failed to delete: $error'),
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

  // --- UI Component Builders ---

  Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
    final Animation<double> animation = CurvedAnimation(
      parent: _statCardController,
      curve: Interval(
        delayFactor,
        min(1.0, delayFactor + 0.3),
        curve: Curves.easeOutBack,
      ),
    );
    return AnimatedBuilder(
      animation: _statCardController,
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

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    List<Color> gradient,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradient),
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
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    final currentStatusFilter =
        ['all', 'active', 'pending', 'suspended'][_tabController.index];
    final currentList =
        _filteredCompanies.where((c) {
          if (currentStatusFilter == 'all') return true;
          if (currentStatusFilter == 'active') return c.status == 'approved';
          if (currentStatusFilter == 'suspended') return c.status == 'rejected';
          return c.status == currentStatusFilter;
        }).toList();

    final total = currentList.length.toString();
    final verified = currentList.where((c) => c.isVerified).length.toString();
    final openJobs =
        currentList.fold(0, (sum, c) => sum + c.activeJobs).toString();

    final totalCard = _buildStatCard(
      'Companies in View',
      total,
      Icons.business,
      AppTheme.primaryGradient,
    );
    final verifiedCard = _buildStatCard(
      'Verified in View',
      verified,
      Icons.verified,
      AppTheme.successGradient,
    );
    final jobsCard = _buildStatCard(
      'Active Jobs',
      openJobs,
      Icons.work,
      AppTheme.warningGradient,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: _buildAnimatedStatCard(totalCard, 0.0)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(verifiedCard, 0.1)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(jobsCard, 0.2)),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    final List<String> availableFilters = ['All', ..._industries, ..._sizes];
    return Container(
      color: const Color(0xFFF7F7F7),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by name, industry, or location...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
            ),
          ),
          const SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children:
                  availableFilters.map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = selected ? filter : 'All';
                            _filterCompanies();
                          });
                        },
                        backgroundColor: Colors.white,
                        selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                        checkmarkColor: AppTheme.primaryColor,
                        labelStyle: TextStyle(
                          color:
                              isSelected
                                  ? AppTheme.primaryColor
                                  : Colors.grey.shade700,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                          side: BorderSide(
                            color:
                                isSelected
                                    ? AppTheme.primaryColor
                                    : Colors.grey.shade300,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  List<Color> _getCompanyGradient(String industry) {
    final defaultGradient = [const Color(0xFF6366F1), const Color(0xFF8B5CF6)];
    switch (industry) {
      case 'Technology':
        return AppTheme.primaryGradient;
      case 'Design & Creative':
        return [const Color(0xFFEC4899), const Color(0xFFD946EF)];
      case 'Fintech':
        return AppTheme.successGradient;
      case 'Consulting':
        return AppTheme.infoGradient;
      case 'Education':
        return [const Color(0xFFEF4444), const Color(0xFFF97316)];
      default:
        return defaultGradient;
    }
  }

  IconData _getIndustryIcon(String industry) {
    switch (industry) {
      case 'Technology':
        return Icons.computer;
      case 'Design & Creative':
        return Icons.palette;
      case 'Fintech':
        return Icons.account_balance;
      case 'Consulting':
        return Icons.business_center;
      case 'Education':
        return Icons.school;
      default:
        return Icons.business;
    }
  }

  Widget _buildMetric(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
        ),
      ],
    );
  }

  Widget _buildCompanyCard(Company company) {
    return Card(
      elevation: 8,
      shadowColor: AppTheme.primaryColor.withOpacity(0.2),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade100, width: 1.5),
      ),
      child: InkWell(
        onTap: () => _showCompanyDetails(company),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- LOGO START (with Network Image and Fallback Icon) ---
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _getCompanyGradient(company.industry),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child:
                          company.logoUrl.isNotEmpty
                              ? Image.network(
                                company.logoUrl,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) => Icon(
                                      _getIndustryIcon(company.industry),
                                      color: Colors.white,
                                      size: 28,
                                    ),
                              )
                              : Icon(
                                _getIndustryIcon(company.industry),
                                color: Colors.white,
                                size: 28,
                              ),
                    ),
                  ),

                  // --- LOGO END ---
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                company.name,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            if (company.isVerified)
                              Icon(
                                Icons.verified,
                                color: Colors.blue.shade600,
                                size: 20,
                              ),
                          ],
                        ),
                        Text(
                          company.registeredEmail,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 14,
                              color: Colors.grey.shade500,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Reg: ${company.registrationDate.toLocal().toString().split(' ')[0]}',
                              style: TextStyle(
                                color: Colors.grey.shade500,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) => _handleCompanyAction(value, company),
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
                          if (company.status == 'pending')
                            const PopupMenuItem(
                              value: 'approve',
                              child: Text('Approve/Activate'),
                            ),
                          if (company.status == 'approved')
                            const PopupMenuItem(
                              value: 'suspend',
                              child: Text('Suspend/Reject'),
                            ),
                          if (company.status == 'rejected')
                            const PopupMenuItem(
                              value: 'activate',
                              child: Text('Activate/Approve'),
                            ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete'),
                          ),
                        ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                company.description,
                style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildMetric('Jobs Open', company.activeJobs.toString()),
                  const SizedBox(width: 20),
                  _buildMetric('Total Hires', company.totalHires.toString()),
                  const SizedBox(width: 20),
                  _buildMetric('Rating', company.rating.toString()),
                  const Spacer(),
                  _buildStatusBadge(company.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;
    switch (status) {
      case 'approved':
        color = Colors.green;
        icon = Icons.check_circle;
        break;
      case 'pending':
        color = Colors.orange;
        icon = Icons.pending;
        break;
      case 'rejected':
        color = Colors.red;
        icon = Icons.block;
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

  Widget _buildCompaniesList(String statusFilter) {
    List<Company> companies =
        _filteredCompanies.where((company) {
          if (statusFilter == 'all') return true;
          if (statusFilter == 'active') return company.status == 'approved';
          if (statusFilter == 'suspended') return company.status == 'rejected';
          return company.status == statusFilter;
        }).toList();

    const int fixedHeaderCount = 2;

    if (companies.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(0),
        children: [
          _buildSearchAndFilters(),
          _buildQuickStats(),
          const SizedBox(height: 64),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.business_outlined,
                  size: 64,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(height: 16),
                Text(
                  'No Companies Found',
                  style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                ),
                Text(
                  'Adjust your search or filters.',
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      itemCount: companies.length + fixedHeaderCount,
      padding: const EdgeInsets.only(top: 0),
      itemBuilder: (context, index) {
        if (index == 0) return _buildSearchAndFilters();
        if (index == 1) return _buildQuickStats();

        final companyIndex = index - fixedHeaderCount;
        final company = companies[companyIndex];

        return AnimatedEntryCard(
          index: companyIndex,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildCompanyCard(company),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Company Management'),
        backgroundColor: Colors.white,
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Theme.of(context).primaryColor,
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'All Companies'),
            Tab(text: 'Active'),
            Tab(text: 'Pending'),
            Tab(text: 'Suspended'),
          ],
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _getCompanyCollection().snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.hasData) {
            _companies =
                snapshot.data!.docs
                    .map((doc) => Company.fromFirestore(doc))
                    .toList();
            final searchQuery = _searchController.text.toLowerCase();

            _filteredCompanies =
                _companies.where((company) {
                  final matchesSearch =
                      company.name.toLowerCase().contains(searchQuery) ||
                      company.industry.toLowerCase().contains(searchQuery) ||
                      company.location.toLowerCase().contains(searchQuery);
                  final matchesFilter =
                      _selectedFilter == 'All' ||
                      company.industry == _selectedFilter ||
                      company.size == _selectedFilter;
                  return matchesSearch && matchesFilter;
                }).toList();

            _statCardController.forward(from: 0.0);
          } else {
            _companies = [];
            _filteredCompanies = [];
          }

          return TabBarView(
            controller: _tabController,
            children: [
              _buildCompaniesList('all'),
              _buildCompaniesList('active'),
              _buildCompaniesList('pending'),
              _buildCompaniesList('suspended'),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCompanyDialog(),
        icon: const Icon(Icons.add_business, color: Colors.white),
        label: const Text('Add Company', style: TextStyle(color: Colors.white)),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }
}
