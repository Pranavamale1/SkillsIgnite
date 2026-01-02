// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // Prize sub-model
// class Prize {
//   final String position;
//   final double amount;
//   final String description;

//   Prize({required this.position, required this.amount, required this.description});
// }

// // 1. Mock Hackathon Model
// class Hackathon {
//   final String id;
//   final String title;
//   final String organizer;
//   final String organizerId;
//   final String description;
//   final String theme;
//   final List<String> categories;
//   final DateTime startDate;
//   final DateTime endDate;
//   final DateTime registrationDeadline;
//   final String mode; // 'online', 'offline', 'hybrid'
//   final String? location;
//   final String? venue;
//   final double? prizeMoney;
//   final List<Prize> prizes;
//   final int maxTeamSize;
//   final int minTeamSize;
//   final List<String> eligibilityCriteria;
//   final List<String> rules;
//   final List<String> technologies;
//   final List<String> sponsors;
//   final String status; // 'upcoming', 'ongoing', 'completed', 'cancelled'
//   final int registrationsCount;
//   final int maxParticipants;
//   final List<String> judges;
//   final List<String> mentors;
//   final String difficulty; // 'beginner', 'intermediate', 'advanced'
//   final bool isFeatured;

//   Hackathon({
//     required this.id,
//     required this.title,
//     required this.organizer,
//     required this.organizerId,
//     required this.description,
//     required this.theme,
//     required this.categories,
//     required this.startDate,
//     required this.endDate,
//     required this.registrationDeadline,
//     required this.mode,
//     this.location,
//     this.venue,
//     this.prizeMoney,
//     required this.prizes,
//     required this.maxTeamSize,
//     required this.minTeamSize,
//     required this.eligibilityCriteria,
//     required this.rules,
//     required this.technologies,
//     required this.sponsors,
//     required this.status,
//     required this.registrationsCount,
//     required this.maxParticipants,
//     required this.judges,
//     required this.mentors,
//     required this.difficulty,
//     required this.isFeatured,
//   });

//   Hackathon copyWith({
//     String? id,
//     String? status,
//     String? title,
//     int? registrationsCount,
//     String? organizer,
//     String? description,
//     String? theme,
//     DateTime? startDate,
//     DateTime? endDate,
//     DateTime? registrationDeadline,
//     String? mode,
//     double? prizeMoney,
//     String? difficulty,
//     bool? isFeatured,
//     String? location,
//     String? venue,
//   }) {
//     return Hackathon(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       organizer: organizer ?? this.organizer,
//       organizerId: organizerId,
//       description: description ?? this.description,
//       theme: theme ?? this.theme,
//       categories: categories,
//       startDate: startDate ?? this.startDate,
//       endDate: endDate ?? this.endDate,
//       registrationDeadline: registrationDeadline ?? this.registrationDeadline,
//       mode: mode ?? this.mode,
//       location: location ?? this.location,
//       venue: venue ?? this.venue,
//       prizeMoney: prizeMoney ?? this.prizeMoney,
//       prizes: prizes,
//       maxTeamSize: maxTeamSize,
//       minTeamSize: minTeamSize,
//       eligibilityCriteria: eligibilityCriteria,
//       rules: rules,
//       technologies: technologies,
//       sponsors: sponsors,
//       status: status ?? this.status,
//       registrationsCount: registrationsCount ?? this.registrationsCount,
//       maxParticipants: maxParticipants,
//       judges: judges,
//       mentors: mentors,
//       difficulty: difficulty ?? this.difficulty,
//       isFeatured: isFeatured ?? this.isFeatured,
//     );
//   }
// }

// // 2. Mock AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)]; // Green (Active/Ongoing)
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)]; // Orange (Upcoming)
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)]; // Red (Cancelled)
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)]; // Cyan/Blue (Info/Participants)
//   static List<Color> get purpleGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)];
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
// // HACKATHON DETAIL MODAL (Rich View)
// // =======================================================
// class _JobDetailMetric extends StatelessWidget {
//   final String title;
//   final String value;
//   final IconData icon;
//   final List<Color> gradient;

//   const _JobDetailMetric(this.title, this.value, this.icon, this.gradient);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: gradient),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: Colors.white, size: 24),
//           const SizedBox(height: 4),
//           Text(value, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
//           Text(title, style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 12)),
//         ],
//       ),
//     );
//   }
// }

// class _DetailSection extends StatelessWidget {
//   final String title;
//   final List<Widget> children;

//   const _DetailSection({required this.title, required this.children});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor)),
//           const Divider(height: 20, thickness: 1),
//           ...children,
//         ],
//       ),
//     );
//   }
// }

// class _HackathonDetailModal extends StatelessWidget {
//   final Hackathon hackathon;

//   const _HackathonDetailModal({required this.hackathon});

//   Widget _buildDetailRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               '$label:',
//               style: TextStyle(
//                 color: Colors.grey.shade600,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: const TextStyle(fontWeight: FontWeight.w600),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
//   }

//   List<Color> _getHackathonGradient(String theme) {
//     if (theme.contains('AI')) {
//       return AppTheme.primaryGradient;
//     } else if (theme.contains('Web3') || theme.contains('DeFi')) {
//       return AppTheme.warningGradient;
//     } else if (theme.contains('Mobile') || theme.contains('App')) {
//       return AppTheme.purpleGradient;
//     } else if (theme.contains('Sustainable') || theme.contains('Environmental')) {
//       return AppTheme.successGradient;
//     } else {
//       return AppTheme.infoGradient;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return DraggableScrollableSheet(
//       initialChildSize: 0.9,
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       builder: (context, scrollController) {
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
//               // --- HEADER SECTION ---
//               Container(
//                 padding: const EdgeInsets.all(25),
//                 decoration: BoxDecoration(
//                   gradient: LinearGradient(colors: _getHackathonGradient(hackathon.theme)),
//                   borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       hackathon.title,
//                       style: const TextStyle(
//                         fontSize: 26,
//                         fontWeight: FontWeight.w900,
//                         color: Colors.white,
//                       ),
//                     ),
//                     const SizedBox(height: 5),
//                     Text(
//                       'Organized by ${hackathon.organizer}',
//                       style: const TextStyle(
//                         fontSize: 16,
//                         color: Colors.white70,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
//                     Chip(
//                       label: Text(hackathon.status.toUpperCase()),
//                       backgroundColor: Colors.white.withOpacity(0.9),
//                       labelStyle: TextStyle(
//                           color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),
//               ),

//               // --- KEY METRICS ---
//               Padding(
//                 padding: const EdgeInsets.all(20.0),
//                 child: Row(
//                   children: [
//                     Expanded(child: _JobDetailMetric('Prize Pool', '\$${(hackathon.prizeMoney ?? 0).toInt()}', Icons.emoji_events, AppTheme.warningGradient)),
//                     const SizedBox(width: 10),
//                     Expanded(child: _JobDetailMetric('Registered', hackathon.registrationsCount.toString(), Icons.people, AppTheme.infoGradient)),
//                     const SizedBox(width: 10),
//                     Expanded(child: _JobDetailMetric('Team Size', '${hackathon.minTeamSize}-${hackathon.maxTeamSize}', Icons.group, AppTheme.primaryGradient)),
//                   ],
//                 ),
//               ),

//               // --- EVENT DETAILS ---
//               _DetailSection(
//                 title: 'Event Details',
//                 children: [
//                   _buildDetailRow('Theme', hackathon.theme),
//                   _buildDetailRow('Mode', hackathon.mode),
//                   if (hackathon.location != null) _buildDetailRow('Location', hackathon.location!),
//                   if (hackathon.venue != null) _buildDetailRow('Venue', hackathon.venue!),
//                   _buildDetailRow('Start Date', _formatDate(hackathon.startDate)),
//                   _buildDetailRow('End Date', _formatDate(hackathon.endDate)),
//                   _buildDetailRow('Deadline', _formatDate(hackathon.registrationDeadline)),
//                   _buildDetailRow('Difficulty', hackathon.difficulty),
//                 ],
//               ),

//               // --- DESCRIPTION ---
//               _DetailSection(
//                 title: 'Description',
//                 children: [
//                   Text(hackathon.description, style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
//                 ],
//               ),

//               // --- PRIZES & SPONSORS ---
//               _DetailSection(
//                 title: 'Prizes & Awards',
//                 children: hackathon.prizes.map((prize) =>
//                     Container(
//                       margin: const EdgeInsets.only(bottom: 12),
//                       padding: const EdgeInsets.all(16),
//                       decoration: BoxDecoration(
//                         color: Theme.of(context).cardColor,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.grey.shade200),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text('${prize.position} - \$${prize.amount.toInt()}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                           Text(prize.description, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
//                         ],
//                       ),
//                     ),
//                 ).toList(),
//               ),

//               _DetailSection(
//                 title: 'Technologies & Sponsors',
//                 children: [
//                   const Text('Technologies:', style: TextStyle(fontWeight: FontWeight.w600)),
//                   Wrap(spacing: 8, runSpacing: 8, children: hackathon.technologies.map((tech) => Chip(label: Text(tech), backgroundColor: Colors.cyan.shade50)).toList()),
//                   const SizedBox(height: 15),
//                   const Text('Sponsors:', style: TextStyle(fontWeight: FontWeight.w600)),
//                   Wrap(spacing: 8, runSpacing: 8, children: hackathon.sponsors.map((sponsor) => Chip(label: Text(sponsor), backgroundColor: Colors.yellow.shade50)).toList()),
//                 ],
//               ),

//               const SizedBox(height: 40),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }

// // =======================================================
// // CREATE/EDIT HACKATHON MODAL
// // =======================================================

// class _CreateEditHackathonModal extends StatefulWidget {
//   final Hackathon? hackathon;
//   final Function(Hackathon) onSave;

//   const _CreateEditHackathonModal({this.hackathon, required this.onSave});

//   @override
//   State<_CreateEditHackathonModal> createState() => _CreateEditHackathonModalState();
// }

// class _CreateEditHackathonModalState extends State<_CreateEditHackathonModal> {
//   late TextEditingController _titleController;
//   late TextEditingController _organizerController;
//   late TextEditingController _descriptionController;
//   late TextEditingController _prizeController;
//   late String _mode;
//   late String _difficulty;
//   late String _status;
//   late String _theme; // Added theme
//   late DateTime _startDate;
//   late DateTime _endDate;
//   late DateTime _registrationDeadline;

//   @override
//   void initState() {
//     super.initState();
//     final h = widget.hackathon;
//     _titleController = TextEditingController(text: h?.title ?? '');
//     _organizerController = TextEditingController(text: h?.organizer ?? 'Admin User');
//     _descriptionController = TextEditingController(text: h?.description ?? 'A fantastic hackathon event.');
//     _prizeController = TextEditingController(text: (h?.prizeMoney ?? 50000.0).toString());
//     _mode = h?.mode ?? 'online';
//     _difficulty = h?.difficulty ?? 'beginner';
//     _status = h?.status ?? 'upcoming';
//     _theme = h?.theme ?? 'AI Innovation'; // Initialize theme
//     _startDate = h?.startDate ?? DateTime.now().add(const Duration(days: 7));
//     _endDate = h?.endDate ?? _startDate.add(const Duration(days: 2));
//     _registrationDeadline = h?.registrationDeadline ?? _startDate.subtract(const Duration(days: 3));
//   }

//   @override
//   void dispose() {
//     _titleController.dispose();
//     _organizerController.dispose();
//     _descriptionController.dispose();
//     _prizeController.dispose();
//     super.dispose();
//   }

//   Future<void> _selectDate(BuildContext context, {required DateTime initialDate, required Function(DateTime) onSelect}) async {
//     final DateTime? picked = await showDatePicker(
//       context: context,
//       initialDate: initialDate,
//       firstDate: DateTime(2023),
//       lastDate: DateTime(2030),
//     );
//     if (picked != null && picked != initialDate) {
//       setState(() {
//         onSelect(picked);
//       });
//     }
//   }

//   void _saveHackathon() {
//     if (_titleController.text.isEmpty || _organizerController.text.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Title and Organizer are required.')));
//       return;
//     }

//     final newHackathon = Hackathon(
//       id: widget.hackathon?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
//       title: _titleController.text,
//       organizer: _organizerController.text,
//       organizerId: widget.hackathon?.organizerId ?? 'admin-id',
//       description: _descriptionController.text,
//       theme: _theme,
//       categories: [_theme.split(' ').first, 'General Coding'],
//       startDate: _startDate,
//       endDate: _endDate,
//       registrationDeadline: _registrationDeadline,
//       mode: _mode,
//       prizeMoney: double.tryParse(_prizeController.text) ?? 0.0,
//       prizes: widget.hackathon?.prizes ?? [Prize(position: '1st', amount: 0.0, description: '')],
//       maxTeamSize: widget.hackathon?.maxTeamSize ?? 4,
//       minTeamSize: widget.hackathon?.minTeamSize ?? 2,
//       eligibilityCriteria: widget.hackathon?.eligibilityCriteria ?? ['Open'],
//       rules: widget.hackathon?.rules ?? ['Standard'],
//       technologies: widget.hackathon?.technologies ?? ['Flutter'],
//       sponsors: widget.hackathon?.sponsors ?? ['None'],
//       status: _status,
//       registrationsCount: widget.hackathon?.registrationsCount ?? 0,
//       maxParticipants: widget.hackathon?.maxParticipants ?? 500,
//       judges: widget.hackathon?.judges ?? [],
//       mentors: widget.hackathon?.mentors ?? [],
//       difficulty: _difficulty,
//       isFeatured: widget.hackathon?.isFeatured ?? false,
//     );

//     widget.onSave(newHackathon);
//     Navigator.pop(context);
//   }

//   Widget _buildFormField({required String label, required Widget child}) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 16),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//           const SizedBox(height: 8),
//           child,
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isEditing = widget.hackathon != null;
//     final themes = ['AI Innovation', 'Web3 DeFi', 'Mobile App', 'Sustainable Tech', 'General Coding'];

//     return DraggableScrollableSheet(
//       initialChildSize: 0.9,
//       minChildSize: 0.5,
//       maxChildSize: 0.95,
//       builder: (_, scrollController) => Container(
//         decoration: BoxDecoration(
//           color: Theme.of(context).scaffoldBackgroundColor,
//           borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//         ),
//         padding: const EdgeInsets.all(25),
//         child: Column(
//           children: [
//             Expanded(
//               child: ListView(
//                 controller: scrollController,
//                 children: [
//                   Text(
//                     isEditing ? 'Edit Hackathon' : 'Create New Hackathon',
//                     style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
//                   ),
//                   const Divider(height: 30),

//                   _buildFormField(label: 'Title', child: TextField(controller: _titleController, decoration: const InputDecoration(border: OutlineInputBorder(), hintText: 'e.g., AI Innovation Sprint'))),
//                   _buildFormField(label: 'Organizer', child: TextField(controller: _organizerController, decoration: const InputDecoration(border: OutlineInputBorder()))),

//                   // Theme Selection for clearer distinction
//                   _buildFormField(label: 'Theme / Category', child: DropdownButtonFormField<String>(
//                     value: _theme,
//                     decoration: const InputDecoration(border: OutlineInputBorder()),
//                     items: themes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
//                     onChanged: (value) => setState(() => _theme = value!),
//                   )),

//                   _buildFormField(label: 'Prize Pool (\$)', child: TextField(controller: _prizeController, keyboardType: TextInputType.number, decoration: const InputDecoration(border: OutlineInputBorder()))),
//                   _buildFormField(label: 'Description', child: TextField(controller: _descriptionController, maxLines: 3, decoration: const InputDecoration(border: OutlineInputBorder()))),

//                   // Dates
//                   _buildFormField(label: 'Start Date', child: OutlinedButton.icon(
//                       onPressed: () => _selectDate(context, initialDate: _startDate, onSelect: (date) => _startDate = date),
//                       icon: const Icon(Icons.calendar_today),
//                       label: Text(_startDate.toString().split(' ')[0]))),

//                   _buildFormField(label: 'End Date', child: OutlinedButton.icon(
//                       onPressed: () => _selectDate(context, initialDate: _endDate, onSelect: (date) => _endDate = date),
//                       icon: const Icon(Icons.calendar_today),
//                       label: Text(_endDate.toString().split(' ')[0]))),

//                   // Dropdowns
//                   _buildFormField(label: 'Mode', child: DropdownButtonFormField<String>(
//                     value: _mode,
//                     decoration: const InputDecoration(border: OutlineInputBorder()),
//                     items: ['online', 'offline', 'hybrid'].map((m) => DropdownMenuItem(value: m, child: Text(m.toUpperCase()))).toList(),
//                     onChanged: (value) => setState(() => _mode = value!),
//                   )),
//                   _buildFormField(label: 'Difficulty', child: DropdownButtonFormField<String>(
//                     value: _difficulty,
//                     decoration: const InputDecoration(border: OutlineInputBorder()),
//                     items: ['beginner', 'intermediate', 'advanced'].map((d) => DropdownMenuItem(value: d, child: Text(d.toUpperCase()))).toList(),
//                     onChanged: (value) => setState(() => _difficulty = value!),
//                   )),
//                   _buildFormField(label: 'Status', child: DropdownButtonFormField<String>(
//                     value: _status,
//                     decoration: const InputDecoration(border: OutlineInputBorder()),
//                     items: ['upcoming', 'ongoing', 'completed', 'cancelled'].map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase()))).toList(),
//                     onChanged: (value) => setState(() => _status = value!),
//                   )),

//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 onPressed: _saveHackathon,
//                 icon: Icon(isEditing ? Icons.save : Icons.add, color: Colors.white),
//                 label: Text(isEditing ? 'Save Changes' : 'Create Event', style: const TextStyle(color: Colors.white)),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: isEditing ? AppTheme.primaryColor : AppTheme.successGradient.first,
//                   padding: const EdgeInsets.symmetric(vertical: 15),
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =======================================================
// // HACKATHON MANAGEMENT SCREEN (Shadows Enhanced)
// // =======================================================

// class HackathonManagementScreen extends StatefulWidget {
//   const HackathonManagementScreen({super.key});

//   @override
//   State<HackathonManagementScreen> createState() => _HackathonManagementScreenState();
// }

// class _HackathonManagementScreenState extends State<HackathonManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Hackathon> _hackathons = [];
//   List<Hackathon> _filteredHackathons = [];

//   // Animation Controller for Quick Stats
//   late AnimationController _statCardController;

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _statCardController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _loadMockHackathons();
//     _filterHackathons();

//     _searchController.addListener(_filterHackathons);

//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) {
//         // Recalculate and animate stats on tab change
//         _filterHackathons();
//         _statCardController.forward(from: 0.0);
//       }
//     });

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

//   // --- Data and Filtering Logic ---

//   void _loadMockHackathons() {
//     final random = Random();
//     final List<String> modes = ['online', 'offline', 'hybrid'];
//     final List<String> difficulties = ['beginner', 'intermediate', 'advanced'];
//     final List<String> statuses = ['upcoming', 'ongoing', 'completed', 'cancelled'];
//     final List<String> themes = ['AI Innovation', 'Web3 DeFi', 'Mobile App', 'Sustainable Tech', 'General Coding'];

//     List<Hackathon> generatedHackathons = List.generate(20, (index) {
//       final status = statuses[random.nextInt(statuses.length)];
//       final theme = themes[random.nextInt(themes.length)];
//       final prize = random.nextInt(50) * 1000.0;
//       final maxTeam = random.nextInt(5) + 2;

//       return Hackathon(
//         id: (index + 10).toString(),
//         title: '$theme Hackathon ${index + 10}',
//         organizer: 'Organizer ${index + 10}',
//         organizerId: 'org${index + 10}',
//         description: 'Solving complex problems related to $theme.',
//         theme: theme,
//         categories: [theme.split(' ').first, 'General Coding'],
//         startDate: DateTime.now().add(Duration(days: random.nextInt(60))),
//         endDate: DateTime.now().add(Duration(days: random.nextInt(60) + 3)),
//         registrationDeadline: DateTime.now().add(Duration(days: random.nextInt(50))),
//         mode: modes[random.nextInt(modes.length)],
//         location: modes[random.nextInt(modes.length)] == 'offline' ? 'City ${index + 1}' : null,
//         venue: null,
//         prizeMoney: prize,
//         prizes: [Prize(position: '1st', amount: prize / 2, description: 'Top prize')],
//         maxTeamSize: maxTeam,
//         minTeamSize: 2,
//         eligibilityCriteria: ['Open'],
//         rules: ['Standard rules'],
//         technologies: ['Python', 'JS'],
//         sponsors: ['Sponsor A'],
//         status: status,
//         registrationsCount: random.nextInt(200),
//         maxParticipants: 300,
//         judges: ['Judge A'],
//         mentors: ['Mentor A'],
//         difficulty: difficulties[random.nextInt(difficulties.length)],
//         isFeatured: random.nextBool(),
//       );
//     });

//     // Add initial mock data to ensure fixed events are present
//     _hackathons = [
//       Hackathon(id: '1', title: 'AI Innovation Hackathon 14', organizer: 'Organizer 14', organizerId: 'comp1', description: 'Build innovative AI solutions...', theme: 'AI Innovation', categories: ['AI/ML', 'Computer Vision'], startDate: DateTime.now().subtract(const Duration(days: 7)), endDate: DateTime.now().subtract(const Duration(days: 5)), registrationDeadline: DateTime.now().subtract(const Duration(days: 10)), mode: 'offline', location: 'San Francisco, CA', venue: 'TechCorp Innovation Center', prizeMoney: 42000, prizes: [Prize(position: '1st Place', amount: 25000, description: 'Winner takes all')], maxTeamSize: 5, minTeamSize: 2, eligibilityCriteria: ['Students'], rules: ['Original code'], technologies: ['Python', 'TensorFlow'], sponsors: ['TechCorp'], status: 'completed', registrationsCount: 170, maxParticipants: 300, judges: ['Dr. Sarah Chen'], mentors: ['Tech Industry Experts'], difficulty: 'beginner', isFeatured: false),
//       Hackathon(id: '2', title: 'Web3 DeFi Hackathon 15', organizer: 'Organizer 15', organizerId: 'comp2', description: 'Create decentralized finance applications...', theme: 'Web3 DeFi', categories: ['DeFi', 'Smart Contracts'], startDate: DateTime.now().add(const Duration(days: 15)), endDate: DateTime.now().add(const Duration(days: 17)), registrationDeadline: DateTime.now().add(const Duration(days: 10)), mode: 'online', prizeMoney: 35000, prizes: [Prize(position: '1st Place', amount: 15000, description: 'Best DeFi Innovation')], maxTeamSize: 4, minTeamSize: 1, eligibilityCriteria: ['Open'], rules: ['Smart contracts'], technologies: ['Solidity', 'Web3.js'], sponsors: ['Ethereum Foundation'], status: 'upcoming', registrationsCount: 184, maxParticipants: 300, judges: ['Vitalik Buterin'], mentors: ['DeFi Protocol Developers'], difficulty: 'intermediate', isFeatured: true),
//       Hackathon(id: '3', title: 'Mobile App Hackathon 16', organizer: 'Organizer 16', organizerId: 'comp3', description: 'Design and develop mobile applications...', theme: 'Mobile App', categories: ['Mobile Apps', 'UI/UX'], startDate: DateTime.now().subtract(const Duration(days: 2)), endDate: DateTime.now().add(const Duration(days: 1)), registrationDeadline: DateTime.now().subtract(const Duration(days: 7)), mode: 'hybrid', location: 'New York, NY', venue: 'Design Studio Campus', prizeMoney: 20000, prizes: [Prize(position: '1st Place', amount: 10000, description: 'Best Overall App')], maxTeamSize: 4, minTeamSize: 2, eligibilityCriteria: ['College students'], rules: ['Working prototype'], technologies: ['Flutter', 'React Native'], sponsors: ['Apple', 'Google'], status: 'ongoing', registrationsCount: 156, maxParticipants: 300, judges: ['Mobile App Industry Veterans'], mentors: ['Senior Mobile Developers'], difficulty: 'advanced', isFeatured: true),
//       Hackathon(id: '4', title: 'Sustainable Tech Hackathon 17', organizer: 'Organizer 17', organizerId: 'comp4', description: 'Develop tech for environment.', theme: 'Sustainable Tech', categories: ['GreenTech', 'IoT'], startDate: DateTime.now().add(const Duration(days: 50)), endDate: DateTime.now().add(const Duration(days: 52)), registrationDeadline: DateTime.now().add(const Duration(days: 45)), mode: 'offline', location: 'Seattle, WA', venue: 'GreenTech Innovation Hub', prizeMoney: 29000, prizes: [Prize(position: '1st Place', amount: 20000, description: 'Most Impactful Solution')], maxTeamSize: 5, minTeamSize: 3, eligibilityCriteria: ['Students and professionals'], rules: ['Solution must address environmental issues'], technologies: ['Python', 'Arduino'], sponsors: ['Microsoft'], status: 'upcoming', registrationsCount: 169, maxParticipants: 300, judges: ['Environmental Scientists'], mentors: ['Sustainability Experts'], difficulty: 'beginner', isFeatured: true),
//       Hackathon(id: '5', title: 'General Coding Hackathon 18', organizer: 'Organizer 18', organizerId: 'comp5', description: 'Solve general coding challenges.', theme: 'General Coding', categories: ['General Coding', 'Algorithms'], startDate: DateTime.now().add(const Duration(days: 60)), endDate: DateTime.now().add(const Duration(days: 62)), registrationDeadline: DateTime.now().add(const Duration(days: 55)), mode: 'hybrid', location: 'Online & Venue X', venue: null, prizeMoney: 28000, prizes: [Prize(position: '1st Place', amount: 15000, description: 'Best Solution')], maxTeamSize: 4, minTeamSize: 2, eligibilityCriteria: ['Open'], rules: ['Standard rules'], technologies: ['Any'], sponsors: ['Sponsor Y'], status: 'upcoming', registrationsCount: 114, maxParticipants: 300, judges: ['Lead Developer'], mentors: ['Senior Engineers'], difficulty: 'advanced', isFeatured: true),
//     ];
//     _hackathons.addAll(generatedHackathons);

//     _filteredHackathons = _hackathons;
//   }

//   void _filterHackathons() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       // First, filter by the Tab (All, Upcoming, Ongoing, Completed)
//       final currentStatusFilter = ['all', 'upcoming', 'ongoing', 'completed'][_tabController.index];
//       List<Hackathon> tabFiltered = _hackathons.where((h) {
//         if (currentStatusFilter == 'all') return true;
//         return h.status == currentStatusFilter;
//       }).toList();

//       // Then, filter by the Search Query and Filter Chips
//       _filteredHackathons = tabFiltered.where((hackathon) {
//         final matchesSearch = hackathon.title.toLowerCase().contains(searchQuery) ||
//             hackathon.theme.toLowerCase().contains(searchQuery) ||
//             hackathon.organizer.toLowerCase().contains(searchQuery) ||
//             hackathon.categories.any((cat) => cat.toLowerCase().contains(searchQuery));

//         final matchesFilter = _selectedFilter == 'All' ||
//             hackathon.mode.toLowerCase() == _selectedFilter.toLowerCase() ||
//             hackathon.difficulty.toLowerCase() == _selectedFilter.toLowerCase() ||
//             hackathon.categories.contains(_selectedFilter);

//         return matchesSearch && matchesFilter;
//       }).toList();

//       // Animate stats on filter chip change or tab change
//       _statCardController.forward(from: 0.0);
//     });
//   }

//   void _addHackathon(Hackathon newHackathon) {
//     setState(() {
//       _hackathons.add(newHackathon);
//       _filterHackathons();
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('${newHackathon.title} created successfully!'), backgroundColor: AppTheme.successGradient.first),
//     );
//   }

//   void _updateHackathon(Hackathon updatedHackathon) {
//     setState(() {
//       final index = _hackathons.indexWhere((h) => h.id == updatedHackathon.id);
//       if (index != -1) {
//         _hackathons[index] = updatedHackathon;
//         _filterHackathons();
//       } else {
//         // If not found (new hackathon logic from modal)
//         _addHackathon(updatedHackathon);
//       }
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('${updatedHackathon.title} updated/created.'), backgroundColor: AppTheme.infoGradient.first),
//     );
//   }

//   // --- Utility Methods ---

//   List<Color> _getHackathonGradient(String theme) {
//     if (theme.contains('AI')) {
//       return AppTheme.primaryGradient;
//     } else if (theme.contains('Web3') || theme.contains('DeFi')) {
//       return AppTheme.warningGradient;
//     } else if (theme.contains('Mobile') || theme.contains('App')) {
//       return AppTheme.purpleGradient;
//     } else if (theme.contains('Sustainable') || theme.contains('Environmental')) {
//       return AppTheme.successGradient;
//     } else {
//       return AppTheme.infoGradient;
//     }
//   }

//   IconData _getThemeIcon(String theme) {
//     if (theme.contains('AI') || theme.contains('Machine Learning')) {
//       return Icons.psychology;
//     } else if (theme.contains('Web3') || theme.contains('DeFi')) {
//       return Icons.currency_bitcoin;
//     } else if (theme.contains('Mobile') || theme.contains('App')) {
//       return Icons.phone_android;
//     } else if (theme.contains('Sustainable') || theme.contains('Environmental')) {
//       return Icons.eco;
//     } else {
//       return Icons.code;
//     }
//   }

//   Color _getDifficultyColor(String difficulty) {
//     switch (difficulty) {
//       case 'beginner':
//         return Colors.green;
//       case 'intermediate':
//         return Colors.orange;
//       case 'advanced':
//         return Colors.red;
//       default:
//         return Colors.grey;
//     }
//   }

//   String _formatDateRange(DateTime start, DateTime end) {
//     if (start.year == end.year) {
//       if (start.month == end.month) {
//         return '${start.day}-${end.day}/${start.month}';
//       }
//       return '${start.day}/${start.month} - ${end.day}/${end.month}';
//     }
//     return '${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}';
//   }

//   void _showAddHackathonDialog({Hackathon? hackathon}) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => _CreateEditHackathonModal(
//         hackathon: hackathon,
//         onSave: _updateHackathon,
//       ),
//     );
//   }

//   void _showHackathonDetails(Hackathon hackathon) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       isDismissible: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => _HackathonDetailModal(hackathon: hackathon),
//     );
//   }

//   void _handleHackathonAction(String action, Hackathon hackathon) {
//     switch (action) {
//       case 'view':
//         _showHackathonDetails(hackathon);
//         break;
//       case 'edit':
//         _showAddHackathonDialog(hackathon: hackathon);
//         break;
//       case 'participants':
//         _showParticipants(hackathon);
//         break;
//       case 'clone':
//         final newHackathon = hackathon.copyWith(
//           id: DateTime.now().millisecondsSinceEpoch.toString(),
//           title: 'CLONE: ${hackathon.title}',
//           status: 'upcoming',
//           registrationsCount: 0,
//         );
//         _addHackathon(newHackathon);
//         break;
//       case 'delete':
//         _showDeleteConfirmation(hackathon);
//         break;
//     }
//   }

//   void _showParticipants(Hackathon hackathon) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('${hackathon.title} Participants'),
//         content: Text('${hackathon.registrationsCount} participants registered (Capacity: ${hackathon.maxParticipants})'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
//         ],
//       ),
//     );
//   }

//   void _showDeleteConfirmation(Hackathon hackathon) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Hackathon'),
//         content: Text('Are you sure you want to delete "${hackathon.title}"? This cannot be undone.'),
//         actions: [
//           TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
//           ElevatedButton(
//             onPressed: () {
//               setState(() {
//                 _hackathons.removeWhere((h) => h.id == hackathon.id);
//                 _filterHackathons();
//               });
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('${hackathon.title} deleted successfully'), backgroundColor: Colors.red),
//               );
//             },
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }

//   // --- UI Components ---

//   Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
//     final Animation<double> animation = CurvedAnimation(
//       parent: _statCardController,
//       curve: Interval(
//         delayFactor,
//         min(1.0, delayFactor + 0.3),
//         curve: Curves.easeOutBack,
//       ),
//     );

//     return Expanded(
//       child: AnimatedBuilder(
//         animation: _statCardController,
//         builder: (context, child) {
//           return FadeTransition(
//             opacity: animation,
//             child: Transform.scale(
//               scale: 0.8 + 0.2 * animation.value,
//               child: child,
//             ),
//           );
//         },
//         child: statCard,
//       ),
//     );
//   }

//   Widget _buildStatCard(String title, String value, IconData icon, List<Color> gradient) {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: gradient),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: gradient.last.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, color: Colors.white, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900),
//           ),
//           Text(
//             title,
//             style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 14, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }

//   // Fixed: Using IntrinsicHeight and CrossAxisAlignment.stretch to make cards equal height and fix overflow
//   Widget _buildQuickStats() {
//     final filteredList = _filteredHackathons;

//     final totalCard = _buildStatCard('Events in View', filteredList.length.toString(), Icons.event, AppTheme.primaryGradient);
//     final totalPrize = filteredList.fold(0.0, (sum, h) => sum + (h.prizeMoney ?? 0.0)).toInt().toString();
//     final prizeCard = _buildStatCard('Total Prize Pool', '\$$totalPrize', Icons.emoji_events, AppTheme.warningGradient);
//     final totalParticipants = filteredList.fold(0, (sum, h) => sum + h.registrationsCount).toString();
//     final participantsCard = _buildStatCard('Total Registered', totalParticipants, Icons.people, AppTheme.infoGradient);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       child: IntrinsicHeight( // Forces children to match the height of the tallest widget
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.stretch, // Ensures children stretch to fill height
//           children: [
//             _buildAnimatedStatCard(totalCard, 0.0),
//             const SizedBox(width: 12),
//             _buildAnimatedStatCard(prizeCard, 0.1),
//             const SizedBox(width: 12),
//             _buildAnimatedStatCard(participantsCard, 0.2),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSearchAndFilters() {
//     final List<String> uniqueCategories = _hackathons.map((h) => h.categories).expand((c) => c).toSet().toList();
//     final List<String> filterOptions = {
//       'All',
//       'online', 'offline', 'hybrid',
//       'beginner', 'intermediate', 'advanced',
//       ...uniqueCategories.where((c) => c.isNotEmpty),
//     }.toList();

//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             onChanged: (_) => _filterHackathons(),
//             decoration: InputDecoration(
//               hintText: 'Search title, theme, or organizer...',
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
//               children: filterOptions.map((filter) {
//                 final isSelected = _selectedFilter == filter;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: FilterChip(
//                     label: Text(filter),
//                     selected: isSelected,
//                     onSelected: (selected) {
//                       setState(() {
//                         _selectedFilter = selected ? filter : 'All';
//                         _filterHackathons();
//                       });
//                     },
//                     backgroundColor: Colors.white,
//                     selectedColor: AppTheme.primaryColor.withOpacity(0.2),
//                     checkmarkColor: AppTheme.primaryColor,
//                     labelStyle: TextStyle(
//                         color: isSelected ? AppTheme.primaryColor : Colors.grey.shade700),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         side: BorderSide(color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300)),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status) {
//     Color color;
//     IconData icon;

//     switch (status) {
//       case 'upcoming':
//         color = Colors.blue.shade600;
//         icon = Icons.schedule;
//         break;
//       case 'ongoing':
//         color = Colors.green.shade600;
//         icon = Icons.play_circle;
//         break;
//       case 'completed':
//         color = Colors.grey.shade600;
//         icon = Icons.check_circle;
//         break;
//       case 'cancelled':
//         color = Colors.red.shade600;
//         icon = Icons.cancel;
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

//   Widget _buildInfoChip(IconData icon, String text, {Color? textColor, Color? iconColor}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 14, color: iconColor ?? AppTheme.primaryColor),
//           const SizedBox(width: 4),
//           Text(
//             text,
//             style: TextStyle(color: textColor ?? AppTheme.primaryColor, fontSize: 12, fontWeight: FontWeight.w500),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHackathonCard(Hackathon hackathon, int index) {
//     final statusColor = _getDifficultyColor(hackathon.difficulty);
//     final themeGradient = _getHackathonGradient(hackathon.theme);

//     return AnimatedEntryCard(
//       index: index,
//       child: Card(
//         // Enhanced Shadow
//         elevation: 16,
//         shadowColor: Colors.black.withOpacity(0.35), // Darker, more pronounced shadow
//         margin: const EdgeInsets.only(bottom: 16, left: 16, right: 16),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: Colors.grey.shade100, width: 1.5),
//         ),
//         child: InkWell(
//           onTap: () => _showHackathonDetails(hackathon),
//           borderRadius: BorderRadius.circular(16),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Row: Title, Organizer, Featured/Menu
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Theme Icon Container
//                     Container(
//                       width: 50,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(colors: themeGradient),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Icon(_getThemeIcon(hackathon.theme), color: Colors.white, size: 24),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           // Theme Title
//                           Text(
//                             hackathon.title,
//                             style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: themeGradient.first,
//                             ),
//                           ),
//                           Text('by ${hackathon.organizer}', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
//                         ],
//                       ),
//                     ),

//                     // Featured Badge & Menu
//                     if (hackathon.isFeatured)
//                       Padding(
//                         padding: const EdgeInsets.only(right: 8.0),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(color: Colors.amber.shade100, borderRadius: BorderRadius.circular(8)),
//                           child: Text('FEATURED', style: TextStyle(color: Colors.amber.shade700, fontSize: 10, fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                     PopupMenuButton<String>(
//                       onSelected: (value) => _handleHackathonAction(value, hackathon),
//                       itemBuilder: (context) => [
//                         const PopupMenuItem(value: 'view', child: Text('View Details')),
//                         const PopupMenuItem(value: 'edit', child: Text('Edit Event')),
//                         const PopupMenuItem(value: 'participants', child: Text('View Participants')),
//                         const PopupMenuItem(value: 'clone', child: Text('Clone Event')),
//                         const PopupMenuItem(value: 'delete', child: Text('Delete Event', style: TextStyle(color: Colors.red))),
//                       ],
//                     ),
//                   ],
//                 ),

//                 const Divider(height: 20),

//                 // Middle Section: Date, Mode, Difficulty, Prize (Uses Wrap for overflow fix)
//                 Wrap(
//                   spacing: 8, // Horizontal spacing
//                   runSpacing: 8, // Vertical spacing
//                   alignment: WrapAlignment.start,
//                   crossAxisAlignment: WrapCrossAlignment.center,
//                   children: [
//                     _buildInfoChip(Icons.calendar_today, _formatDateRange(hackathon.startDate, hackathon.endDate)),
//                     _buildInfoChip(Icons.location_on, hackathon.mode),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
//                       child: Text(hackathon.difficulty.toUpperCase(), style: TextStyle(color: statusColor, fontSize: 12, fontWeight: FontWeight.bold)),
//                     ),
//                     Text(
//                       '\$${(hackathon.prizeMoney ?? 0).toInt().toString()} Prize',
//                       style: TextStyle(color: themeGradient.first, fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 12),

//                 // Bottom Row: Registration Count, Status
//                 Row(
//                   children: [
//                     Icon(Icons.people, size: 16, color: Colors.grey.shade600),
//                     const SizedBox(width: 4),
//                     Text('${hackathon.registrationsCount}/${hackathon.maxParticipants} registered', style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
//                     const Spacer(),
//                     _buildStatusBadge(hackathon.status),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSliverListContent(String filter) {
//     List<Hackathon> hackathons = _filteredHackathons;

//     if (hackathons.isEmpty) {
//       return SliverFillRemaining(
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(Icons.event_busy, size: 64, color: Colors.grey.shade400),
//               const SizedBox(height: 16),
//               Text('No hackathons found', style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
//               const SizedBox(height: 8),
//               Text('Try adjusting your search or filters', style: TextStyle(color: Colors.grey.shade500)),
//             ],
//           ),
//         ),
//       );
//     }

//     return SliverList(
//       delegate: SliverChildBuilderDelegate(
//             (context, index) {
//           final hackathon = hackathons[index];
//           return _buildHackathonCard(hackathon, index);
//         },
//         childCount: hackathons.length,
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final currentStatusFilter = ['all', 'upcoming', 'ongoing', 'completed'][_tabController.index];

//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       appBar: AppBar(
//         title: const Text('Hackathon Management'),
//         backgroundColor: Colors.white,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           onTap: (index) {
//             _filterHackathons();
//           },
//           tabs: const [
//             Tab(text: 'All Events'),
//             Tab(text: 'Upcoming'),
//             Tab(text: 'Ongoing'),
//             Tab(text: 'Completed'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           CustomScrollView(slivers: [SliverToBoxAdapter(child: _buildSearchAndFilters()), SliverToBoxAdapter(child: _buildQuickStats()), const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Divider(height: 1, thickness: 1))), _buildSliverListContent(currentStatusFilter)]),
//           CustomScrollView(slivers: [SliverToBoxAdapter(child: _buildSearchAndFilters()), SliverToBoxAdapter(child: _buildQuickStats()), const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Divider(height: 1, thickness: 1))), _buildSliverListContent(currentStatusFilter)]),
//           CustomScrollView(slivers: [SliverToBoxAdapter(child: _buildSearchAndFilters()), SliverToBoxAdapter(child: _buildQuickStats()), const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Divider(height: 1, thickness: 1))), _buildSliverListContent(currentStatusFilter)]),
//           CustomScrollView(slivers: [SliverToBoxAdapter(child: _buildSearchAndFilters()), SliverToBoxAdapter(child: _buildQuickStats()), const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.symmetric(horizontal: 16.0), child: Divider(height: 1, thickness: 1))), _buildSliverListContent(currentStatusFilter)]),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddHackathonDialog(),
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text('Create Event', style: TextStyle(color: Colors.white)),
//         backgroundColor: AppTheme.primaryColor,
//       ),
//     );
//   }
// }

// // =======================================================
// // Main function to run the app (for completeness)
// // =======================================================
// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Hackathon Management App',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primaryColor: AppTheme.primaryColor,
//         primarySwatch: MaterialColor(
//           AppTheme.primaryColor.value,
//           const <int, Color>{
//             50: Color(0xFFE3E5E8),
//             500: AppTheme.primaryColor,
//             900: Color(0xFF071227),
//           },
//         ),
//         scaffoldBackgroundColor: const Color(0xFFF7F7F7),
//         cardColor: Colors.white,
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Colors.white,
//           foregroundColor: AppTheme.primaryColor,
//         ),
//         chipTheme: ChipThemeData(
//           backgroundColor: Colors.grey.shade100,
//           selectedColor: AppTheme.primaryColor.withOpacity(0.2),
//           secondarySelectedColor: AppTheme.primaryColor,
//           labelStyle: TextStyle(color: Colors.grey.shade700),
//         ),
//       ),
//       home: const HackathonManagementScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';
import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'; // Needed for listEquals

// =======================================================
// MODEL LAYER
// =======================================================

// Prize sub-model (Data Structure)
class Prize {
  final String position;
  final double amount;
  final String description;

  Prize({
    required this.position,
    required this.amount,
    required this.description,
  });

  factory Prize.fromMap(String position, dynamic value) {
    String description = value.toString();
    double amount = 0.0;

    String valueStr = description.replaceAll(RegExp(r'[^\d]+'), '');
    if (valueStr.isNotEmpty) {
      amount = double.tryParse(valueStr) ?? 0.0;
    } else {
      if (position.toLowerCase().contains('first'))
        amount = 1000.0;
      else if (position.toLowerCase().contains('second'))
        amount = 500.0;
    }

    return Prize(position: position, amount: amount, description: description);
  }
}

// Mock Participant Model
class Participant {
  final String name;
  final String email;
  final String teamName;
  final bool isTeamLead;

  Participant({
    required this.name,
    required this.email,
    required this.teamName,
    this.isTeamLead = false,
  });
}

// 1. Hackathon Model
class Hackathon {
  final String id;
  final String title;
  final String organizer;
  final String organizerId;
  final String description;
  final String theme;
  final List<String> categories;

  final DateTime startDate;
  final DateTime endDate;
  final DateTime registrationDeadline;
  final DateTime submissionStart;
  final DateTime submissionEnd;
  final DateTime judgingStart;

  final String mode;
  final String? location;
  final String? venue;
  final double? prizeMoney;
  final List<Prize> prizes;
  final int maxTeamSize;
  final int minTeamSize;
  final List<String> eligibilityCriteria;
  final List<String> rules;
  final List<String> technologies;
  final List<String> sponsors;
  final String status;
  final int registrationsCount;
  final int maxParticipants;
  final List<String> judges;
  final List<String> mentors;
  final String difficulty;
  final bool isFeatured;

  Hackathon({
    required this.id,
    required this.title,
    required this.organizer,
    required this.organizerId,
    required this.description,
    required this.theme,
    required this.categories,
    required this.startDate,
    required this.endDate,
    required this.registrationDeadline,
    required this.mode,
    this.location,
    this.venue,
    this.prizeMoney,
    required this.prizes,
    required this.maxTeamSize,
    required this.minTeamSize,
    required this.eligibilityCriteria,
    required this.rules,
    required this.technologies,
    required this.sponsors,
    required this.status,
    required this.registrationsCount,
    required this.maxParticipants,
    required this.judges,
    required this.mentors,
    required this.difficulty,
    required this.isFeatured,
    required this.submissionStart,
    required this.submissionEnd,
    required this.judgingStart,
  });

  factory Hackathon.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;

    final Map<String, dynamic>? timeline =
        (data['timeline'] is Map)
            ? data['timeline'] as Map<String, dynamic>?
            : null;
    final Map<String, dynamic>? prizesData =
        (data['prizes'] is Map)
            ? data['prizes'] as Map<String, dynamic>?
            : null;

    final List<dynamic>? skillsRaw =
        (data['skills'] is List) ? data['skills'] as List<dynamic>? : null;
    final List<dynamic>? judgingCriteriaRaw =
        (data['judgingCriteria'] is List)
            ? data['judgingCriteria'] as List<dynamic>?
            : null;
    final List<dynamic>? rulesRaw =
        (data['rules'] is List) ? data['rules'] as List<dynamic>? : null;

    Timestamp fallbackDate =
        (data['postedDate'] is Timestamp)
            ? data['postedDate']
            : Timestamp.now();

    Timestamp regStartTimestamp =
        (timeline?['regStart'] is Timestamp)
            ? timeline!['regStart']
            : fallbackDate;
    Timestamp resultsTimestamp =
        (timeline?['results'] is Timestamp)
            ? timeline!['results']
            : fallbackDate;
    Timestamp regEndTimestamp =
        (timeline?['regEnd'] is Timestamp) ? timeline!['regEnd'] : fallbackDate;
    Timestamp subStartTimestamp =
        (timeline?['subStart'] is Timestamp)
            ? timeline!['subStart']
            : fallbackDate;
    Timestamp subEndTimestamp =
        (timeline?['subEnd'] is Timestamp) ? timeline!['subEnd'] : fallbackDate;
    Timestamp judgStartTimestamp =
        (timeline?['judgStart'] is Timestamp)
            ? timeline!['judgStart']
            : fallbackDate;

    // --- VALUE NORMALIZATION ---

    const List<String> validThemes = [
      'AI Innovation',
      'Web3 DeFi',
      'Mobile App',
      'Sustainable Tech',
      'General Coding',
    ];
    const List<String> validModes = ['online', 'offline', 'hybrid'];
    const List<String> validDifficulties = [
      'beginner',
      'intermediate',
      'advanced',
    ];
    const List<String> validStatuses = [
      'upcoming',
      'ongoing',
      'completed',
      'cancelled',
      'draft',
    ];

    String rawTheme = data['tagline']?.toString().trim() ?? '';
    String rawMode = data['mode']?.toString().toLowerCase().trim() ?? '';
    String rawDifficulty =
        data['difficulty']?.toString().toLowerCase().trim() ?? '';
    String rawStatus =
        data['status']?.toString().toLowerCase().trim() ?? 'upcoming';

    if (rawStatus == 'active') rawStatus = 'ongoing';
    String statusValue =
        validStatuses.contains(rawStatus) ? rawStatus : 'draft';

    String modeValue = validModes.contains(rawMode) ? rawMode : 'online';

    String difficultyValue =
        validDifficulties.contains(rawDifficulty) ? rawDifficulty : 'beginner';

    String themeValue =
        validThemes.contains(rawTheme) ? rawTheme : 'General Coding';

    // --- END VALUE NORMALIZATION ---

    final List<Prize> parsedPrizes = [];
    if (prizesData != null) {
      prizesData.forEach((key, value) {
        if (key.isNotEmpty && value != null) {
          parsedPrizes.add(Prize.fromMap(key, value));
        }
      });
    }
    final double totalPrize = parsedPrizes.fold(
      0.0,
      (sum, p) => sum + p.amount,
    );
    final int maxTeamSizeVal = (data['teamSize'] as num?)?.toInt() ?? 4;

    return Hackathon(
      id: doc.id,
      title: data['title'] ?? 'Untitled Hackathon',
      organizer: data['branch'] ?? 'Unknown Branch',
      organizerId: data['id'] ?? 'admin-id',
      description: data['description'] ?? 'No description provided.',
      theme: themeValue,

      categories:
          List<String>.from(skillsRaw ?? []).whereType<String>().toList(),

      startDate: regStartTimestamp.toDate(),
      endDate: resultsTimestamp.toDate(),
      registrationDeadline: regEndTimestamp.toDate(),
      submissionStart: subStartTimestamp.toDate(),
      submissionEnd: subEndTimestamp.toDate(),
      judgingStart: judgStartTimestamp.toDate(),

      mode: modeValue,
      location: null,
      venue: null,
      prizeMoney: totalPrize,
      prizes: parsedPrizes,
      maxTeamSize: maxTeamSizeVal,
      minTeamSize: 1,

      eligibilityCriteria:
          List<String>.from(
            judgingCriteriaRaw ?? [],
          ).whereType<String>().toList(),
      rules: List<String>.from(rulesRaw ?? []).whereType<String>().toList(),
      technologies:
          List<String>.from(skillsRaw ?? []).whereType<String>().toList(),

      sponsors: [],
      status: statusValue,
      registrationsCount: (data['registrationsCount'] as num?)?.toInt() ?? 0,
      maxParticipants: maxTeamSizeVal * 50,
      judges: [],
      mentors: [],
      difficulty: difficultyValue,
      isFeatured: false,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'branch': organizer,
      'description': description,
      'tagline': theme,
      'skills': categories,
      'mode': mode,
      'teamSize': maxTeamSize,
      'rules': rules,
      'judgingCriteria': eligibilityCriteria,
      'status': status,
      'id': organizerId,

      'timeline': {
        'regStart': Timestamp.fromDate(registrationDeadline),
        'regEnd': Timestamp.fromDate(registrationDeadline),
        'results': Timestamp.fromDate(endDate),
        'subStart': Timestamp.fromDate(submissionStart),
        'subEnd': Timestamp.fromDate(submissionEnd),
        'judgStart': Timestamp.fromDate(judgingStart),
      },

      'prizes': {
        'first':
            prizes.any((p) => p.position == 'first')
                ? prizes.firstWhere((p) => p.position == 'first').description
                : '',
        'second':
            prizes.any((p) => p.position == 'second')
                ? prizes.firstWhere((p) => p.position == 'second').description
                : '',
        'third':
            prizes.any((p) => p.position == 'third')
                ? prizes.firstWhere((p) => p.position == 'third').description
                : '',
      },

      'organizerId': organizerId,
      'prizeMoney': prizeMoney,
      'technologies': technologies,
      'sponsors': sponsors,
      'registrationsCount': registrationsCount,
      'maxParticipants': maxParticipants,
      'judges': judges,
      'mentors': mentors,
      'difficulty': difficulty,
      'isFeatured': isFeatured,
      'postedDate': Timestamp.fromDate(DateTime.now()),
    };
  }

  Hackathon copyWith({
    String? id,
    String? status,
    String? title,
    DateTime? startDate,
    DateTime? endDate,
    DateTime? registrationDeadline,
    String? mode,
    double? prizeMoney,
    String? difficulty,
    bool? isFeatured,
    String? location,
    String? venue,
    int? registrationsCount,
    String? organizer,
    String? description,
    String? theme,
    DateTime? submissionStart,
    DateTime? submissionEnd,
    DateTime? judgingStart,
  }) {
    return Hackathon(
      id: id ?? this.id,
      title: title ?? this.title,
      organizer: organizer ?? this.organizer,
      organizerId: organizerId,
      description: description ?? this.description,
      theme: theme ?? this.theme,
      categories: categories,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      registrationDeadline: registrationDeadline ?? this.registrationDeadline,
      submissionStart: submissionStart ?? this.submissionStart,
      submissionEnd: submissionEnd ?? this.submissionEnd,
      judgingStart: judgingStart ?? this.judgingStart,
      mode: mode ?? this.mode,
      location: location ?? this.location,
      venue: venue ?? this.venue,
      prizeMoney: prizeMoney ?? this.prizeMoney,
      prizes: prizes,
      maxTeamSize: maxTeamSize,
      minTeamSize: minTeamSize,
      eligibilityCriteria: eligibilityCriteria,
      rules: rules,
      technologies: technologies,
      sponsors: sponsors,
      status: status ?? this.status,
      registrationsCount: registrationsCount ?? this.registrationsCount,
      maxParticipants: maxParticipants,
      judges: judges,
      mentors: mentors,
      difficulty: difficulty ?? this.difficulty,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }
}

// 2. AppTheme Placeholder (Unchanged)
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
  static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
  static List<Color> get purpleGradient => [
    const Color(0xFF8B5CF6),
    const Color(0xFFEC4899),
  ];
}

// 🔥 NEW SERVICE LAYER FOR CRUD OPERATIONS 🔥
class HackathonService {
  final CollectionReference<Map<String, dynamic>> _collection =
      FirebaseFirestore.instance.collection('hackathons');
  final CollectionReference<Map<String, dynamic>> _registrationsCollection =
      FirebaseFirestore.instance.collection('team_registrations');

  Stream<QuerySnapshot<Map<String, dynamic>>> get hackathonsStream =>
      _collection.snapshots();

  Stream<int> get totalTeamRegistrationsStream {
    return _registrationsCollection.snapshots().map(
      (snapshot) => snapshot.size,
    );
  }

  Future<int> getHackathonRegistrationCount(String hackathonId) async {
    try {
      if (hackathonId.isEmpty) return 0;

      final query = _registrationsCollection.where(
        'hackathonId',
        isEqualTo: hackathonId,
      );

      final aggregateQuery = await query.count().get(
        source: AggregateSource.server,
      );
      return aggregateQuery.count?.toInt() ?? 0;
    } catch (e) {
      debugPrint(
        'Error fetching hackathon $hackathonId registration count: $e',
      );
      return 0;
    }
  }

  Future<QuerySnapshot<Map<String, dynamic>>> getHackathonsOnce() async {
    return _collection.get(const GetOptions(source: Source.server));
  }

  Future<void> addHackathon(Hackathon hackathon) async {
    await _collection.add(hackathon.toMap());
  }

  Future<void> updateHackathon(Hackathon hackathon) async {
    if (hackathon.id.isNotEmpty) {
      await _collection
          .doc(hackathon.id)
          .set(hackathon.toMap(), SetOptions(merge: false));
    } else {
      await addHackathon(hackathon);
    }
  }

  Future<void> deleteHackathon(String id) async {
    await _collection.doc(id).delete();
  }
}

// =======================================================
// CONTROLLER LAYER (State/Logic)
// =======================================================

final HackathonService hackathonService = HackathonService();

// --- Hackathon Management Logic (Main Controller) ---

class _HackathonManagementScreenState extends State<HackathonManagementScreen>
    with TickerProviderStateMixin {
  final Stream<QuerySnapshot<Map<String, dynamic>>> _hackathonsStream =
      hackathonService.hackathonsStream;

  final Stream<int> _totalRegistrationsStream =
      hackathonService.totalTeamRegistrationsStream;

  List<Hackathon> _currentHackathons = [];

  // 🚨 FIX 1: Removed UniqueKey. Not needed if we use StreamSubscription for stable updates.
  // Key _listKey = UniqueKey();

  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  List<Hackathon> _filteredHackathons = [];

  late AnimationController _statCardController;

  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>?
  _hackathonSubscription;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _statCardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    // 🚨 FIX 2: Subscribe to the stream OUTSIDE the build method for safe setState() calls.
    _hackathonSubscription = _hackathonsStream.listen((snapshot) {
      if (mounted) {
        _updateHackathonsFromSnapshot(snapshot);
      }
    });

    _searchController.addListener(() {
      if (mounted) setState(() => _filterHackathons());
    });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _filterHackathons();
        _statCardController.forward(from: 0.0);
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _statCardController.forward(from: 0.0);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _statCardController.dispose();
    _hackathonSubscription?.cancel(); // FIX: Safely cancel subscription
    super.dispose();
  }

  void _updateHackathonsFromSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
  ) {
    final newHackathons =
        snapshot.docs.map((doc) => Hackathon.fromFirestore(doc)).toList();

    // Check if the data has actually changed before updating state
    // We use listEquals (from foundation.dart) for deep comparison.
    if (!listEquals(_currentHackathons, newHackathons)) {
      setState(() {
        _currentHackathons = newHackathons;
        _filterHackathons(); // Immediately re-filter based on new data
      });
    }
  }

  // Utility method for comparing Hackathon lists (comparing IDs is enough for CRUD apps)
  bool listEquals(List<Hackathon> a, List<Hackathon> b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i].id != b[i].id) return false;
    }
    return true;
  }

  // 🔥 IMPLEMENTATION: Fetches data explicitly from the server and resets UI state.
  Future<void> _onPullToRefresh() async {
    // 1. Reset filters/search state immediately for UI consistency
    _searchController.clear();
    _selectedFilter = 'All';

    // 2. Perform explicit server fetch (this will be propagated via the stream listener when complete)
    try {
      await hackathonService.getHackathonsOnce();

      // 3. Trigger a local rebuild to refresh animations and clear fields
      setState(() {
        // No need to update _currentHackathons here, the subscription listener does that.
        _filterHackathons(); // Apply filters/search (which are now cleared)
        _statCardController.forward(from: 0.0); // Restart animation
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to fetch new data: $e'),
            backgroundColor: AppTheme.errorGradient.first,
          ),
        );
      }
      setState(() {
        _filterHackathons();
        _statCardController.forward(from: 0.0);
      });
    }
  }

  void _filterHackathons() {
    final List<Hackathon> sourceList = _currentHackathons;

    // This is called by the subscription listener and the search listener, both leading here.
    final searchQuery = _searchController.text.toLowerCase();
    // Use tabController index for status filter
    final currentStatusFilter =
        ['all', 'upcoming', 'ongoing', 'completed'][_tabController.index];

    List<Hackathon> tabFiltered =
        sourceList.where((h) {
          if (currentStatusFilter == 'all') return true;
          return h.status == currentStatusFilter;
        }).toList();

    _filteredHackathons =
        tabFiltered.where((hackathon) {
          final matchesSearch =
              hackathon.title.toLowerCase().contains(searchQuery) ||
              hackathon.theme.toLowerCase().contains(searchQuery) ||
              hackathon.organizer.toLowerCase().contains(searchQuery) ||
              hackathon.categories.any(
                (cat) => cat.toLowerCase().contains(searchQuery),
              );

          final matchesFilter =
              _selectedFilter == 'All' ||
              hackathon.mode.toLowerCase() == _selectedFilter.toLowerCase() ||
              hackathon.difficulty.toLowerCase() ==
                  _selectedFilter.toLowerCase() ||
              hackathon.categories.contains(_selectedFilter);

          return matchesSearch && matchesFilter;
        }).toList();

    // We only explicitly call setState if called from search or button, otherwise, the listener handles the rebuild.
    if (mounted &&
        (_searchController.text.isNotEmpty || _selectedFilter != 'All')) {
      setState(() {
        // We only need to rebuild to show the updated filtered list.
      });
    }
  }

  void _saveHackathonViaService(Hackathon newHackathon) async {
    try {
      if (newHackathon.id.isEmpty) {
        await hackathonService.addHackathon(newHackathon);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${newHackathon.title} created successfully!'),
            backgroundColor: AppTheme.successGradient.first,
          ),
        );
      } else {
        await hackathonService.updateHackathon(newHackathon);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${newHackathon.title} updated/created.'),
            backgroundColor: AppTheme.infoGradient.first,
          ),
        );
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed operation: $e'),
          backgroundColor: AppTheme.errorGradient.first,
        ),
      );
    }
  }

  void _deleteHackathonConfirmed(Hackathon hackathon) async {
    try {
      await hackathonService.deleteHackathon(hackathon.id);
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${hackathon.title} deleted successfully'),
          backgroundColor: Colors.red,
        ),
      );
    } catch (e) {
      // ignore: use_build_context_synchronously
      Navigator.pop(context);
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete hackathon: $e'),
          backgroundColor: AppTheme.errorGradient.first,
        ),
      );
    }
  }

  void _handleHackathonAction(String action, Hackathon hackathon) {
    switch (action) {
      case 'view':
        _showHackathonDetails(hackathon);
        break;
      case 'edit':
        _showAddHackathonDialog(hackathon: hackathon);
        break;
      case 'participants':
        _showParticipants(hackathon);
        break;
      case 'clone':
        final newHackathon = hackathon.copyWith(
          id: '',
          title: 'CLONE: ${hackathon.title} (New)',
          status: 'upcoming',
          registrationsCount: 0,
        );
        _saveHackathonViaService(newHackathon);
        break;
      case 'delete':
        _showDeleteConfirmation(hackathon);
        break;
    }
  }

  void _showDeleteConfirmation(Hackathon hackathon) {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Delete Hackathon'),
            content: Text(
              'Are you sure you want to delete "${hackathon.title}"? This cannot be undone.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => _deleteHackathonConfirmed(hackathon),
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

  void _showAddHackathonDialog({Hackathon? hackathon}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => _CreateEditHackathonModal(
            hackathon: hackathon,
            onSave: _saveHackathonViaService,
          ),
    );
  }

  void _showHackathonDetails(Hackathon hackathon) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _HackathonDetailModal(hackathon: hackathon),
    );
  }

  void _showParticipants(Hackathon hackathon) async {
    // Show loading snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Fetching participant count...'),
        duration: Duration(seconds: 1),
      ),
    );

    final actualCount = await hackathonService.getHackathonRegistrationCount(
      hackathon.id,
    );

    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => _RichParticipantsModal(
            hackathon: hackathon,
            actualCount: actualCount,
          ),
    );
  }

  // --- Utility Methods (Data Presentation Logic) ---

  List<Color> _getHackathonGradient(String theme) {
    if (theme.contains('AI')) return AppTheme.primaryGradient;
    if (theme.contains('Web3') || theme.contains('DeFi'))
      return AppTheme.warningGradient;
    if (theme.contains('Mobile') || theme.contains('App'))
      return AppTheme.purpleGradient;
    if (theme.contains('Sustainable') || theme.contains('Environmental'))
      return AppTheme.successGradient;
    return AppTheme.infoGradient;
  }

  IconData _getThemeIcon(String theme) {
    if (theme.contains('AI') || theme.contains('Machine Learning'))
      return Icons.psychology;
    if (theme.contains('Web3') || theme.contains('DeFi'))
      return Icons.currency_bitcoin;
    if (theme.contains('Mobile') || theme.contains('App'))
      return Icons.phone_android;
    if (theme.contains('Sustainable') || theme.contains('Environmental'))
      return Icons.eco;
    return Icons.code;
  }

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'beginner':
        return Colors.green;
      case 'intermediate':
        return Colors.orange;
      case 'advanced':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _formatDateRange(DateTime start, DateTime end) {
    if (start.year == end.year) {
      if (start.month == end.month) {
        return '${start.day}-${end.day}/${start.month}';
      }
      return '${start.day}/${start.month} - ${end.day}/${end.month}';
    }
    return '${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}';
  }

  @override
  Widget build(BuildContext context) =>
      HackathonManagementScreenView(state: this);
}

// --- Create/Edit Modal Logic (Sub-Controller) ---

class _CreateEditHackathonModalState extends State<_CreateEditHackathonModal> {
  // State Properties (Model/View data holders)
  late TextEditingController _titleController;
  late TextEditingController _organizerController;
  late TextEditingController _descriptionController;
  late TextEditingController _prizeController;
  late String _mode;
  late String _difficulty;
  late String _status;
  late String _theme;
  late DateTime _startDate;
  late DateTime _endDate;
  late DateTime _registrationDeadline;

  @override
  void initState() {
    super.initState();
    final h = widget.hackathon;

    _titleController = TextEditingController(text: h?.title ?? '');
    _organizerController = TextEditingController(
      text: h?.organizer ?? 'Admin User',
    );
    _descriptionController = TextEditingController(
      text: h?.description ?? 'A fantastic hackathon event.',
    );
    _prizeController = TextEditingController(
      text: (h?.prizeMoney ?? 50000.0).toString(),
    );

    _mode = h?.mode ?? 'online';
    _difficulty = h?.difficulty ?? 'beginner';
    _status = h?.status ?? 'upcoming';

    _theme = h?.theme ?? 'AI Innovation';

    _startDate = h?.startDate ?? DateTime.now().add(const Duration(days: 7));
    _endDate = h?.endDate ?? _startDate.add(const Duration(days: 2));
    _registrationDeadline =
        h?.registrationDeadline ?? _startDate.subtract(const Duration(days: 3));
  }

  @override
  void dispose() {
    _titleController.dispose();
    _organizerController.dispose();
    _descriptionController.dispose();
    _prizeController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(
    BuildContext context, {
    required DateTime initialDate,
    required Function(DateTime) onSelect,
  }) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2023),
      lastDate: DateTime(2030),
    );
    if (picked != null && picked != initialDate) {
      setState(() {
        onSelect(picked);
      });
    }
  }

  void _saveHackathon() {
    if (_titleController.text.isEmpty || _organizerController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Title and Organizer are required.')),
      );
      return;
    } else {
      final baseHackathon = widget.hackathon;

      final newHackathon = Hackathon(
        id: baseHackathon?.id ?? '',
        title: _titleController.text,
        organizer: _organizerController.text,
        organizerId: baseHackathon?.organizerId ?? 'admin-id',
        description: _descriptionController.text,
        theme: _theme,
        categories: [_theme.split(' ').first, 'General Coding'],

        startDate: _startDate,
        endDate: _endDate,
        registrationDeadline: _registrationDeadline,

        submissionStart:
            baseHackathon?.submissionStart ??
            _startDate.add(const Duration(days: 1)),
        submissionEnd:
            baseHackathon?.submissionEnd ??
            _endDate.subtract(const Duration(days: 1)),
        judgingStart:
            baseHackathon?.judgingStart ??
            _endDate.subtract(const Duration(days: 0)),

        mode: _mode,
        prizeMoney: double.tryParse(_prizeController.text) ?? 0.0,

        prizes:
            baseHackathon?.prizes ??
            [
              Prize(
                position: 'first',
                amount: double.tryParse(_prizeController.text) ?? 0.0,
                description: 'Cash prize',
              ),
            ],
        maxTeamSize: baseHackathon?.maxTeamSize ?? 4,
        minTeamSize: baseHackathon?.minTeamSize ?? 2,
        eligibilityCriteria: baseHackathon?.eligibilityCriteria ?? ['Open'],
        rules: baseHackathon?.rules ?? ['Standard'],
        technologies: baseHackathon?.technologies ?? ['Flutter'],
        sponsors: baseHackathon?.sponsors ?? ['None'],
        status: _status,
        registrationsCount: baseHackathon?.registrationsCount ?? 0,
        maxParticipants: baseHackathon?.maxParticipants ?? 500,
        judges: baseHackathon?.judges ?? [],
        mentors: baseHackathon?.mentors ?? [],
        difficulty: _difficulty,
        isFeatured: baseHackathon?.isFeatured ?? false,
      );

      widget.onSave(newHackathon);
      Navigator.pop(context); // Close the modal
    }
  }

  @override
  Widget build(BuildContext context) =>
      _CreateEditHackathonModalView(state: this);
}

// =======================================================
// VIEW LAYER
// =======================================================

// --- Root App View ---
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hackathon Management App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppTheme.primaryColor,
        primarySwatch: MaterialColor(
          AppTheme.primaryColor.value,
          const <int, Color>{
            50: Color(0xFFE3E5E8),
            500: AppTheme.primaryColor,
            900: Color(0xFF071227),
          },
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF163968),
          foregroundColor: Colors.white,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.grey.shade100,
          selectedColor: AppTheme.primaryColor.withOpacity(0.2),
          secondarySelectedColor: AppTheme.primaryColor,
          labelStyle: TextStyle(color: Colors.grey.shade700),
        ),
      ),
      home: const HackathonManagementScreen(),
    );
  }
}

// --- Main Screen View Interface ---
class HackathonManagementScreen extends StatefulWidget {
  const HackathonManagementScreen({super.key});

  @override
  State<HackathonManagementScreen> createState() =>
      _HackathonManagementScreenState();
}

// --- Reusable UI Component View ---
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
  void didUpdateWidget(covariant AnimatedEntryCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _controller.forward(from: 0.0);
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

// --- Detail Modal Helper Views ---
class _JobDetailMetric extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final List<Color> gradient;

  const _JobDetailMetric(this.title, this.value, this.icon, this.gradient);

  @override
  Widget build(BuildContext context) {
    return Container(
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
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.8),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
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
}

// --- Hackathon Detail Modal View ---
class _HackathonDetailModal extends StatelessWidget {
  final Hackathon hackathon;

  const _HackathonDetailModal({required this.hackathon});

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: TextStyle(
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  List<Color> _getHackathonGradient(String theme) {
    if (theme.contains('AI')) {
      return AppTheme.primaryGradient;
    } else if (theme.contains('Web3') || theme.contains('DeFi')) {
      return AppTheme.warningGradient;
    } else if (theme.contains('Mobile') || theme.contains('App')) {
      return AppTheme.purpleGradient;
    } else if (theme.contains('Sustainable') ||
        theme.contains('Environmental')) {
      return AppTheme.successGradient;
    } else {
      return AppTheme.infoGradient;
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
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
              // --- HEADER SECTION ---
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: _getHackathonGradient(hackathon.theme),
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      hackathon.title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Organized by ${hackathon.organizer}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Chip(
                      label: Text(hackathon.status.toUpperCase()),
                      backgroundColor: Colors.white.withOpacity(0.9),
                      labelStyle: TextStyle(
                        color: Theme.of(context).primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // --- KEY METRICS ---
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: _JobDetailMetric(
                        'Prize Pool',
                        '\$${(hackathon.prizeMoney ?? 0).toInt()}',
                        Icons.emoji_events,
                        AppTheme.warningGradient,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _JobDetailMetric(
                        'Estimated Registered',
                        hackathon.registrationsCount.toString(),
                        Icons.people,
                        AppTheme.infoGradient,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _JobDetailMetric(
                        'Team Size',
                        '${hackathon.minTeamSize}-${hackathon.maxTeamSize}',
                        Icons.group,
                        AppTheme.primaryGradient,
                      ),
                    ),
                  ],
                ),
              ),

              // --- EVENT DETAILS ---
              _DetailSection(
                title: 'Event Details',
                children: [
                  _buildDetailRow('Theme', hackathon.theme),
                  _buildDetailRow('Mode', hackathon.mode),
                  if (hackathon.location != null)
                    _buildDetailRow('Location', hackathon.location!),
                  if (hackathon.venue != null)
                    _buildDetailRow('Venue', hackathon.venue!),
                  _buildDetailRow(
                    'Start Date',
                    _formatDate(hackathon.startDate),
                  ),
                  _buildDetailRow('End Date', _formatDate(hackathon.endDate)),
                  _buildDetailRow(
                    'Deadline',
                    _formatDate(hackathon.registrationDeadline),
                  ),
                  _buildDetailRow('Difficulty', hackathon.difficulty),
                ],
              ),

              // --- DESCRIPTION ---
              _DetailSection(
                title: 'Description',
                children: [
                  Text(
                    hackathon.description,
                    style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
                  ),
                ],
              ),

              // --- PRIZES & SPONSORS ---
              _DetailSection(
                title: 'Prizes & Awards',
                children:
                    hackathon.prizes
                        .map(
                          (prize) => Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Theme.of(context).cardColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${prize.position} - \$${prize.amount.toInt()}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  prize.description,
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
              ),

              _DetailSection(
                title: 'Technologies & Sponsors',
                children: [
                  const Text(
                    'Technologies:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        hackathon.technologies
                            .map(
                              (tech) => Chip(
                                label: Text(tech),
                                backgroundColor: Colors.cyan.shade50,
                              ),
                            )
                            .toList(),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Sponsors:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children:
                        hackathon.sponsors
                            .map(
                              (sponsor) => Chip(
                                label: Text(sponsor),
                                backgroundColor: Colors.yellow.shade50,
                              ),
                            )
                            .toList(),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }
}

// --- Create/Edit Modal Interface ---
class _CreateEditHackathonModal extends StatefulWidget {
  final Hackathon? hackathon;
  final Function(Hackathon) onSave;

  const _CreateEditHackathonModal({this.hackathon, required this.onSave});

  @override
  State<_CreateEditHackathonModal> createState() =>
      _CreateEditHackathonModalState();
}

// --- Create/Edit Modal View Implementation ---
class _CreateEditHackathonModalView extends StatelessWidget {
  final _CreateEditHackathonModalState state;

  const _CreateEditHackathonModalView({required this.state});

  Widget _buildFormField({required String label, required Widget child}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = state.widget.hackathon != null;
    const List<String> themes = [
      'AI Innovation',
      'Web3 DeFi',
      'Mobile App',
      'Sustainable Tech',
      'General Coding',
    ];
    const List<String> statusOptions = [
      'upcoming',
      'ongoing',
      'completed',
      'cancelled',
      'draft',
    ];

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder:
          (_, scrollController) => Container(
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),
            padding: const EdgeInsets.all(25),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    controller: scrollController,
                    children: [
                      Text(
                        isEditing ? 'Edit Hackathon' : 'Create New Hackathon',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryColor,
                        ),
                      ),
                      const Divider(height: 30),

                      _buildFormField(
                        label: 'Title',
                        child: TextField(
                          controller: state._titleController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            hintText: 'e.g., AI Innovation Sprint',
                          ),
                        ),
                      ),
                      _buildFormField(
                        label: 'Organizer',
                        child: TextField(
                          controller: state._organizerController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),

                      // Theme Selection for clearer distinction
                      _buildFormField(
                        label: 'Theme / Category',
                        child: DropdownButtonFormField<String>(
                          value: state._theme,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items:
                              themes
                                  .map(
                                    (t) => DropdownMenuItem(
                                      value: t,
                                      child: Text(t),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) =>
                                  state.setState(() => state._theme = value!),
                        ),
                      ),

                      _buildFormField(
                        label: 'Prize Pool (\$)',
                        child: TextField(
                          controller: state._prizeController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),
                      _buildFormField(
                        label: 'Description',
                        child: TextField(
                          controller: state._descriptionController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ),

                      // Dates
                      _buildFormField(
                        label: 'Start Date',
                        child: OutlinedButton.icon(
                          onPressed:
                              () => state._selectDate(
                                context,
                                initialDate: state._startDate,
                                onSelect: (date) => state._startDate = date,
                              ),
                          icon: const Icon(Icons.calendar_today),
                          label: Text(
                            state._startDate.toString().split(' ')[0],
                          ),
                        ),
                      ),

                      _buildFormField(
                        label: 'End Date',
                        child: OutlinedButton.icon(
                          onPressed:
                              () => state._selectDate(
                                context,
                                initialDate: state._endDate,
                                onSelect: (date) => state._endDate = date,
                              ),
                          icon: const Icon(Icons.calendar_today),
                          label: Text(state._endDate.toString().split(' ')[0]),
                        ),
                      ),

                      // Dropdowns
                      _buildFormField(
                        label: 'Mode',
                        child: DropdownButtonFormField<String>(
                          value: state._mode,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items:
                              ['online', 'offline', 'hybrid']
                                  .map(
                                    (m) => DropdownMenuItem(
                                      value: m,
                                      child: Text(m.toUpperCase()),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) =>
                                  state.setState(() => state._mode = value!),
                        ),
                      ),
                      _buildFormField(
                        label: 'Difficulty',
                        child: DropdownButtonFormField<String>(
                          value: state._difficulty,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items:
                              ['beginner', 'intermediate', 'advanced']
                                  .map(
                                    (d) => DropdownMenuItem(
                                      value: d,
                                      child: Text(d.toUpperCase()),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) => state.setState(
                                () => state._difficulty = value!,
                              ),
                        ),
                      ),
                      _buildFormField(
                        label: 'Status',
                        child: DropdownButtonFormField<String>(
                          value: state._status,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                          ),
                          items:
                              statusOptions
                                  .map(
                                    (s) => DropdownMenuItem(
                                      value: s,
                                      child: Text(s.toUpperCase()),
                                    ),
                                  )
                                  .toList(),
                          onChanged:
                              (value) =>
                                  state.setState(() => state._status = value!),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: state._saveHackathon,
                    icon: Icon(
                      isEditing ? Icons.save : Icons.add,
                      color: Colors.white,
                    ),
                    label: Text(
                      isEditing ? 'Save Changes' : 'Create Event',
                      style: const TextStyle(color: Colors.white),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          isEditing
                              ? AppTheme.primaryColor
                              : AppTheme.successGradient.first,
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
    );
  }
}

// --- Participants Modal Interface ---
class _RichParticipantsModal extends StatefulWidget {
  final Hackathon hackathon;
  final int actualCount; // Live count fetched from service

  const _RichParticipantsModal({
    required this.hackathon,
    required this.actualCount,
  });

  @override
  State<_RichParticipantsModal> createState() => _RichParticipantsModalState();
}

// --- Participants Modal State (Controller) ---
class _RichParticipantsModalState extends State<_RichParticipantsModal> {
  // Mock participant data for UI demonstration
  List<Participant> mockParticipants = [
    Participant(
      name: 'Alice Johnson',
      email: 'alice@example.com',
      teamName: 'Team Alpha',
      isTeamLead: true,
    ),
    Participant(
      name: 'Bob Smith',
      email: 'bob@example.com',
      teamName: 'Team Alpha',
    ),
    Participant(
      name: 'Charlie Brown',
      email: 'charlie@example.com',
      teamName: 'Team Beta',
      isTeamLead: true,
    ),
    Participant(
      name: 'David Lee',
      email: 'david@example.com',
      teamName: 'Team Beta',
    ),
    Participant(
      name: 'Eve Adams',
      email: 'eve@example.com',
      teamName: 'Team Beta',
    ),
    Participant(
      name: 'Frank Miller',
      email: 'frank@example.com',
      teamName: 'Team Gamma',
      isTeamLead: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _RichParticipantsModalView(
      hackathon: widget.hackathon,
      actualCount: widget.actualCount,
      mockParticipants: mockParticipants,
    );
  }
}

// --- Participants Modal View Implementation (Rich UI) ---
class _RichParticipantsModalView extends StatelessWidget {
  final Hackathon hackathon;
  final int actualCount;
  final List<Participant> mockParticipants;

  const _RichParticipantsModalView({
    required this.hackathon,
    required this.actualCount,
    required this.mockParticipants,
  });

  // Helper widget to build individual participant/team row
  Widget _buildParticipantTile(BuildContext context, Participant participant) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor:
                  participant.isTeamLead
                      ? AppTheme.primaryColor
                      : AppTheme.infoGradient.first.withOpacity(0.7),
              child: Text(
                participant.name[0],
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    participant.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                  Text(
                    'Team: ${participant.teamName}',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                  ),
                ],
              ),
            ),
            if (participant.isTeamLead)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'LEAD',
                  style: TextStyle(
                    color: Colors.green.shade700,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const Icon(Icons.arrow_right, color: AppTheme.primaryColor),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = (actualCount / hackathon.maxParticipants).clamp(0.0, 1.0);
    final isFull = progress >= 1.0;

    // Use mock participants if the actual count is greater than 0, otherwise show no data.
    final participantsToDisplay =
        actualCount > 0 ? mockParticipants : <Participant>[];

    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 15),
            ],
          ),
          child: Column(
            children: [
              // --- Header ---
              Container(
                padding: const EdgeInsets.all(20).copyWith(bottom: 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      'Participants for "${hackathon.title}"',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.primaryColor,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Divider(height: 20, thickness: 1.5),
                  ],
                ),
              ),

              // --- Stats Card ---
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Total Teams Registered:',
                              style: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              actualCount.toString(),
                              style: const TextStyle(
                                fontSize: 36,
                                fontWeight: FontWeight.w900,
                                color: AppTheme.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Capacity: ${hackathon.maxParticipants}',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                        // Radial Progress Indicator
                        SizedBox(
                          width: 80,
                          height: 80,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CircularProgressIndicator(
                                value: progress,
                                strokeWidth: 8,
                                backgroundColor: Colors.grey.shade200,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  isFull
                                      ? AppTheme.errorGradient.first
                                      : AppTheme.infoGradient.first,
                                ),
                              ),
                              Text(
                                '${(progress * 100).toInt()}%',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      isFull
                                          ? AppTheme.errorGradient.first
                                          : AppTheme.infoGradient.first,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // --- Participants List ---
              Expanded(
                child: _DetailSection(
                  title: 'Registered Teams',
                  children:
                      participantsToDisplay.isEmpty
                          ? [
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 20.0),
                                child: Column(
                                  children: [
                                    Icon(
                                      Icons.group_off,
                                      size: 40,
                                      color: Colors.grey.shade400,
                                    ),
                                    const Text(
                                      'No teams registered yet.',
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ]
                          // For a rich UI demo, we'll display the mock data
                          : participantsToDisplay
                              .map((p) => _buildParticipantTile(context, p))
                              .toList(),
                ),
              ),

              // --- Close Button ---
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppTheme.primaryColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Close'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// --- Hackathon Management Screen View Implementation ---

class HackathonManagementScreenView extends StatelessWidget {
  final _HackathonManagementScreenState state;

  const HackathonManagementScreenView({super.key, required this.state});

  Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
    final Animation<double> animation = CurvedAnimation(
      parent: state._statCardController,
      curve: Interval(
        delayFactor,
        min(1.0, delayFactor + 0.3),
        curve: Curves.easeOutBack,
      ),
    );

    return Expanded(
      child: AnimatedBuilder(
        animation: state._statCardController,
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
      ),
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
    final filteredList = state._filteredHackathons;

    final totalCard = _buildStatCard(
      'Events in View',
      filteredList.length.toString(),
      Icons.event,
      AppTheme.primaryGradient,
    );
    final totalPrize =
        filteredList
            .fold(0.0, (sum, h) => sum + (h.prizeMoney ?? 0.0))
            .toInt()
            .toString();

    // Use a StreamBuilder for real-time total registrations (global count)
    final participantsStreamCard = StreamBuilder<int>(
      stream: state._totalRegistrationsStream,
      initialData: 0, // Show 0 initially while loading
      builder: (context, snapshot) {
        final totalRegistered = snapshot.data ?? 0;
        return _buildStatCard(
          'Total Registered',
          totalRegistered.toString(),
          Icons.people,
          AppTheme.infoGradient,
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: IntrinsicHeight(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildAnimatedStatCard(totalCard, 0.0),
            const SizedBox(width: 12),
            _buildAnimatedStatCard(
              _buildStatCard(
                'Total Prize Pool',
                '\$$totalPrize',
                Icons.emoji_events,
                AppTheme.warningGradient,
              ),
              0.1,
            ),
            const SizedBox(width: 12),
            _buildAnimatedStatCard(
              participantsStreamCard,
              0.2,
            ), // Display the StreamBuilder for real-time count
          ],
        ),
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    final List<String> uniqueCategories =
        state._currentHackathons
            .map((h) => h.categories)
            .expand((c) => c)
            .toSet()
            .toList();
    final List<String> filterOptions =
        {
          'All',
          'online',
          'offline',
          'hybrid',
          'beginner',
          'intermediate',
          'advanced',
          ...uniqueCategories.where((c) => c.isNotEmpty),
        }.toList();

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: state._searchController,
            onChanged:
                (_) => state.setState(
                  () => state._filterHackathons(),
                ), // Trigger rebuild and filter on change
            decoration: InputDecoration(
              hintText: 'Search title, theme, or organizer...',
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
                  filterOptions.map((filter) {
                    final isSelected = state._selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          state.setState(() {
                            state._selectedFilter = selected ? filter : 'All';
                            state._filterHackathons();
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

  Widget _buildStatusBadge(String status) {
    Color color;
    IconData icon;

    switch (status) {
      case 'upcoming':
        color = Colors.blue.shade600;
        icon = Icons.schedule;
        break;
      case 'ongoing':
        color = Colors.green.shade600;
        icon = Icons.play_circle;
        break;
      case 'completed':
        color = Colors.grey.shade600;
        icon = Icons.check_circle;
        break;
      case 'cancelled':
        color = Colors.red.shade600;
        icon = Icons.cancel;
        break;
      case 'draft':
        color = Colors.amber.shade600;
        icon = Icons.edit;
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

  Widget _buildInfoChip(
    IconData icon,
    String text, {
    Color? textColor,
    Color? iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: iconColor ?? AppTheme.primaryColor),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: textColor ?? AppTheme.primaryColor,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHackathonCard(Hackathon hackathon, int index) {
    final statusColor = state._getDifficultyColor(hackathon.difficulty);
    final themeGradient = state._getHackathonGradient(hackathon.theme);

    return Card(
      elevation: 16,
      shadowColor: Colors.black.withOpacity(0.35),
      margin: const EdgeInsets.only(bottom: 0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade100, width: 1.5),
      ),
      child: InkWell(
        onTap: () => state._showHackathonDetails(hackathon),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Title, Organizer, Featured/Menu
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Theme Icon Container
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: themeGradient),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      state._getThemeIcon(hackathon.theme),
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Theme Title
                        Text(
                          hackathon.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: themeGradient.first,
                          ),
                        ),
                        Text(
                          'by ${hackathon.organizer}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Featured Badge & Menu
                  if (hackathon.isFeatured)
                    Padding(
                      padding: const EdgeInsets.only(right: 8.0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'FEATURED',
                          style: TextStyle(
                            color: Colors.amber.shade700,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  PopupMenuButton<String>(
                    onSelected:
                        (value) =>
                            state._handleHackathonAction(value, hackathon),
                    itemBuilder:
                        (context) => [
                          const PopupMenuItem(
                            value: 'view',
                            child: Text('View Details'),
                          ),
                          const PopupMenuItem(
                            value: 'edit',
                            child: Text('Edit Event'),
                          ),
                          const PopupMenuItem(
                            value: 'participants',
                            child: Text('View Participants'),
                          ),
                          const PopupMenuItem(
                            value: 'clone',
                            child: Text('Clone Event'),
                          ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Text(
                              'Delete Event',
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                  ),
                ],
              ),

              const Divider(height: 20),

              // Middle Section: Date, Mode, Difficulty, Prize
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.start,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _buildInfoChip(
                    Icons.calendar_today,
                    state._formatDateRange(
                      hackathon.startDate,
                      hackathon.endDate,
                    ),
                  ),
                  _buildInfoChip(Icons.location_on, hackathon.mode),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      hackathon.difficulty.toUpperCase(),
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    '\$${(hackathon.prizeMoney ?? 0).toInt().toString()} Prize',
                    style: TextStyle(
                      color: themeGradient.first,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Bottom Row: Registration Count, Status
              Row(
                children: [
                  Icon(Icons.people, size: 16, color: Colors.grey.shade600),
                  const SizedBox(width: 4),
                  Text(
                    '${hackathon.registrationsCount}/${hackathon.maxParticipants} registered',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                  ),
                  const Spacer(),
                  _buildStatusBadge(hackathon.status),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSliverListContent() {
    List<Hackathon> hackathons = state._filteredHackathons;

    if (hackathons.isEmpty && state._currentHackathons.isNotEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.event_busy, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text(
                'No hackathons match the current filters.',
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      );
    }

    // If the entire database is empty
    if (state._currentHackathons.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud_off, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              const Text(
                'No events found in the database.',
                style: TextStyle(fontSize: 18, color: AppTheme.primaryColor),
              ),
              const Text(
                'Click "Create Event" to get started.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final hackathon = hackathons[index];

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: AnimatedEntryCard(
            key: ValueKey(hackathon.id),
            index: index,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: _buildHackathonCard(hackathon, index),
            ),
          ),
        );
      }, childCount: hackathons.length),
    );
  }

  Widget _buildTabContent() {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(child: _buildSearchAndFilters()),
        SliverToBoxAdapter(child: _buildQuickStats()),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Divider(height: 1, thickness: 1),
          ),
        ),
        _buildSliverListContent(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🚨 FIX 4: The initial StreamBuilder is removed. We check the local state.

    // Show loading spinner if the list is empty and we are still waiting for the initial load
    if (state._currentHackathons.isEmpty &&
        state._hackathonSubscription != null &&
        state._hackathonSubscription!.isPaused == false) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Hackathon Management'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: state._onPullToRefresh, // Manually refresh data
          ),
        ],
        bottom: TabBar(
          controller: state._tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          onTap: (index) {
            state._filterHackathons();
          },
          tabs: const [
            Tab(text: 'All Events'),
            Tab(text: 'Upcoming'),
            Tab(text: 'Ongoing'),
            Tab(text: 'Completed'),
          ],
        ),
      ),

      body: TabBarView(
        controller: state._tabController,
        children: [
          _buildTabContent(),
          _buildTabContent(),
          _buildTabContent(),
          _buildTabContent(),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => state._showAddHackathonDialog(),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          'Create Event',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: AppTheme.primaryColor,
      ),
    );
  }
}
