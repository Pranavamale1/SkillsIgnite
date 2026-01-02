// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // 1. AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)]; // Green
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)]; // Orange
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)]; // Cyan/Blue
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)]; // Red
//   static List<Color> get purpleGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)];
// }

// // 2. Query Model
// class Query {
//   final String id;
//   final String subject;
//   final String source; // 'Student', 'Company'
//   final String category; // e.g., 'Technical', 'Academic', 'Verification'
//   final DateTime datePosted;
//   final String status; // 'Open', 'In Progress', 'Pending User', 'Resolved', 'Closed'
//   final bool userConfirmedSolved;
//   final DateTime? firstResponseTime;

//   Query({
//     required this.id,
//     required this.subject,
//     required this.source,
//     required this.category,
//     required this.datePosted,
//     required this.status,
//     this.userConfirmedSolved = false,
//     this.firstResponseTime,
//   });

//   Query copyWith({String? status, bool? userConfirmedSolved}) {
//     return Query(
//       id: id,
//       subject: subject,
//       source: source,
//       category: category,
//       datePosted: datePosted,
//       status: status ?? this.status,
//       userConfirmedSolved: userConfirmedSolved ?? this.userConfirmedSolved,
//       firstResponseTime: firstResponseTime,
//     );
//   }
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
// // QUERIES MANAGEMENT SCREEN
// // =======================================================

// class QueriesManagementScreen extends StatefulWidget {
//   const QueriesManagementScreen({super.key});

//   @override
//   State<QueriesManagementScreen> createState() => _QueriesManagementScreenState();
// }

// class _QueriesManagementScreenState extends State<QueriesManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Query> _queries = [];
//   List<Query> _filteredQueries = [];

//   late AnimationController _statCardController;

//   final List<String> _sources = ['Student', 'Company'];
//   final List<String> _categories = ['Technical', 'Academic', 'Verification', 'Placement'];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _statCardController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _loadMockQueries();
//     _filterQueries();
//     _searchController.addListener(_filterQueries);

//     _tabController.addListener(() {
//       if (!_tabController.indexIsChanging) {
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

//   // --- Data & Filtering Logic ---

//   void _loadMockQueries() {
//     final random = Random();

//     _queries = [
//       Query(id: 'Q109', subject: 'Technical Issue from Student: Login Bug', source: 'Student', category: 'Technical', datePosted: DateTime.now().subtract(const Duration(hours: 3)), status: 'Open', firstResponseTime: null),
//       Query(id: 'Q110', subject: 'Technical Issue from Company: API Access', source: 'Company', category: 'Technical', datePosted: DateTime.now().subtract(const Duration(hours: 10)), status: 'Pending User', firstResponseTime: DateTime.now().subtract(const Duration(hours: 9))),
//       Query(id: 'Q111', subject: 'Verification Issue from Student: Document Mismatch', source: 'Student', category: 'Verification', datePosted: DateTime.now().subtract(const Duration(days: 2)), status: 'In Progress', firstResponseTime: DateTime.now().subtract(const Duration(days: 2, minutes: 15))),
//       Query(id: 'Q112', subject: 'Placement Query: Internship dates', source: 'Student', category: 'Placement', datePosted: DateTime.now().subtract(const Duration(days: 5)), status: 'Resolved', userConfirmedSolved: true, firstResponseTime: DateTime.now().subtract(const Duration(days: 5, minutes: 30))),
//     ];

//     _queries.addAll(List.generate(26, (index) {
//       final statuses = ['Open', 'In Progress', 'Pending User', 'Resolved', 'Closed'];
//       final status = statuses[random.nextInt(statuses.length)];
//       final source = _sources[random.nextInt(_sources.length)];
//       final category = _categories[random.nextInt(_categories.length)];
//       final isSolved = (status == 'Resolved' || status == 'Closed') ? random.nextBool() : false;
//       final postDate = DateTime.now().subtract(Duration(days: random.nextInt(30)));

//       final firstResponse = status != 'Open' ? postDate.add(Duration(minutes: random.nextInt(120))) : null;

//       return Query(
//         id: 'Q${index + 113}',
//         subject: '$category Issue from $source #${index + 4}',
//         source: source,
//         category: category,
//         datePosted: postDate,
//         status: status,
//         userConfirmedSolved: isSolved,
//         firstResponseTime: firstResponse,
//       );
//     }));

//     _filteredQueries = _queries;
//   }

//   void _filterQueries() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredQueries = _queries.where((query) {
//         final matchesSearch = query.subject.toLowerCase().contains(searchQuery) ||
//             query.source.toLowerCase().contains(searchQuery) ||
//             query.id.toLowerCase().contains(searchQuery);

//         final matchesFilter = _selectedFilter == 'All' ||
//             query.source == _selectedFilter ||
//             query.category == _selectedFilter ||
//             query.status == _selectedFilter;

//         return matchesSearch && matchesFilter;
//       }).toList();

//       _statCardController.forward(from: 0.0);
//     });
//   }

//   // --- Utility Metrics Calculation ---

//   double _calculateAvgResponseTime() {
//     final respondedQueries = _queries.where((q) => q.firstResponseTime != null && q.firstResponseTime!.isAfter(q.datePosted));
//     if (respondedQueries.isEmpty) return 0.0;

//     final totalMinutes = respondedQueries.fold(0.0, (sum, q) {
//       return sum + q.firstResponseTime!.difference(q.datePosted).inMinutes;
//     });

//     return totalMinutes / respondedQueries.length / 60;
//   }

//   double _calculateResolutionRate() {
//     final resolved = _queries.where((q) => q.status == 'Resolved' || q.status == 'Closed').length;
//     return _queries.isEmpty ? 0.0 : (resolved / _queries.length) * 100;
//   }

//   // --- Core UI Widgets (Animated Stats) ---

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
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: gradient),
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(color: gradient.last.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Icon(icon, color: Colors.white, size: 24),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900),
//           ),
//           Text(
//             title,
//             style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12, fontWeight: FontWeight.bold),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQuickStats() {
//     final totalNew = _queries.where((q) => q.status == 'Open' && q.datePosted.isAfter(DateTime.now().subtract(const Duration(hours: 24)))).length;
//     final totalPending = _queries.where((q) => q.status == 'Pending User').length;
//     final avgResponseTime = _calculateAvgResponseTime();
//     final resolutionRate = _calculateResolutionRate();

//     final newCard = _buildStatCard('New (24h)', totalNew.toString(), Icons.notifications_active, AppTheme.primaryGradient);
//     final pendingCard = _buildStatCard('Pending', totalPending.toString(), Icons.pending, AppTheme.warningGradient);
//     final responseCard = _buildStatCard('Avg. Response', '${avgResponseTime.toStringAsFixed(1)}h', Icons.timer, AppTheme.infoGradient);
//     final resolutionCard = _buildStatCard('Resolution Rate', '${resolutionRate.toStringAsFixed(0)}%', Icons.check_circle, AppTheme.successGradient);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       child: IntrinsicHeight(
//         child: Row(
//           children: [
//             _buildAnimatedStatCard(newCard, 0.0),
//             const SizedBox(width: 8),
//             _buildAnimatedStatCard(pendingCard, 0.1),
//             const SizedBox(width: 8),
//             _buildAnimatedStatCard(responseCard, 0.2),
//             const SizedBox(width: 8),
//             _buildAnimatedStatCard(resolutionCard, 0.3),
//           ],
//         ),
//       ),
//     );
//   }

//   // --- List View Builders ---

//   Widget _buildSearchAndFilters() {
//     final List<String> availableFilters = ['All', ..._sources, ..._categories.where((c) => c != 'Placement'), 'Pending User'];

//     return Container(
//       color: Theme.of(context).scaffoldBackgroundColor,
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             onChanged: (_) => _filterQueries(),
//             decoration: InputDecoration(
//               hintText: 'Search by subject, ID, or source...',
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
//               children: availableFilters.map((filter) {
//                 final isSelected = _selectedFilter == filter;
//                 return Padding(
//                   padding: const EdgeInsets.only(right: 8),
//                   child: FilterChip(
//                     label: Text(filter),
//                     selected: isSelected,
//                     onSelected: (selected) {
//                       setState(() {
//                         _selectedFilter = selected ? filter : 'All';
//                         _filterQueries();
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

//   Widget _buildQueriesList(String filter) {
//     List<Query> queries = _filteredQueries;

//     String statusFilter = filter;
//     if (filter == 'Resolved') {
//       queries = queries.where((q) => q.status == 'Resolved' || q.status == 'Closed').toList();
//     } else if (filter != 'all') {
//       queries = queries.where((q) => q.status == statusFilter).toList();
//     }

//     if (queries.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade400),
//             const SizedBox(height: 16),
//             Text('No queries found for this view.', style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.only(top: 0, bottom: 80, left: 16, right: 16),
//       itemCount: queries.length,
//       itemBuilder: (context, index) {
//         final query = queries[index];
//         return AnimatedEntryCard(
//           index: index,
//           child: _buildQueryCard(query),
//         );
//       },
//     );
//   }

//   Widget _buildQueryCard(Query query) {
//     Color statusColor;
//     IconData statusIcon;

//     switch (query.status) {
//       case 'Open':
//         statusColor = AppTheme.errorGradient.first;
//         statusIcon = Icons.error_outline;
//         break;
//       case 'In Progress':
//         statusColor = AppTheme.infoGradient.first;
//         statusIcon = Icons.pending_actions;
//         break;
//       case 'Pending User':
//         statusColor = AppTheme.warningGradient.first;
//         statusIcon = Icons.help_outline;
//         break;
//       case 'Resolved':
//       case 'Closed':
//         statusColor = AppTheme.successGradient.first;
//         statusIcon = Icons.check_circle_outline;
//         break;
//       default:
//         statusColor = Colors.grey;
//         statusIcon = Icons.help;
//     }

//     return Card(
//       elevation: 8,
//       shadowColor: AppTheme.primaryColor.withOpacity(0.15),
//       margin: const EdgeInsets.only(bottom: 16),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: BorderSide(color: Colors.grey.shade100, width: 1.5),
//       ),
//       child: InkWell(
//         onTap: () => _showQueryDetails(query),
//         borderRadius: BorderRadius.circular(16),
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // Top Row: Icon, Subject, Status Badge
//               Row(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: 40,
//                     height: 40,
//                     decoration: BoxDecoration(
//                       color: statusColor.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(color: statusColor.withOpacity(0.3)),
//                     ),
//                     child: Icon(statusIcon, color: statusColor, size: 24),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           query.subject,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: AppTheme.primaryColor,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         Text(
//                           'ID: ${query.id} | From: ${query.source}',
//                           style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       _buildStatusBadge(query.status, statusColor),
//                       PopupMenuButton<String>(
//                         padding: EdgeInsets.zero,
//                         iconSize: 20,
//                         onSelected: (value) => _handleQueryAction(value, query),
//                         itemBuilder: (context) => [
//                           const PopupMenuItem(value: 'view', child: Text('View Conversation')),
//                           if (query.status == 'Open') const PopupMenuItem(value: 'assign', child: Text('Assign/Start Ticket')),
//                           if (query.status != 'Resolved' && query.status != 'Closed')
//                             const PopupMenuItem(value: 'resolve', child: Text('Mark Resolved')),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//               const Divider(height: 20),

//               // FIX: Replace Row with Wrap to prevent pixel overflow on chips
//               Wrap(
//                 spacing: 8.0, // horizontal spacing
//                 runSpacing: 8.0, // vertical spacing
//                 crossAxisAlignment: WrapCrossAlignment.center,
//                 children: [
//                   _buildInfoChip(Icons.label_important, query.category),
//                   if (query.source == 'Company') _buildInfoChip(Icons.business, 'Company'),
//                   if (query.source == 'Student') _buildInfoChip(Icons.school, 'Student'),

//                   // User Satisfaction Indicator (placed outside the fixed chips, still part of Wrap)
//                   if (query.status == 'Resolved' || query.status == 'Closed')
//                     _buildSolvedStatus(query.userConfirmedSolved),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status, Color color) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Text(
//         status == 'Pending User' ? 'PENDING USER' : status.toUpperCase(),
//         style: TextStyle(
//           color: color,
//           fontSize: 10,
//           fontWeight: FontWeight.bold,
//         ),
//       ),
//     );
//   }

//   Widget _buildSolvedStatus(bool solved) {
//     Color color = solved ? AppTheme.successGradient.first : AppTheme.errorGradient.first;
//     String label = solved ? 'USER CONFIRMED' : 'UNCONFIRMED';
//     IconData icon = solved ? Icons.thumb_up : Icons.close;

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       margin: const EdgeInsets.only(right: 8),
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
//             label,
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

//   Widget _buildInfoChip(IconData icon, String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade100,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 14, color: AppTheme.primaryColor),
//           const SizedBox(width: 4),
//           Flexible(
//             child: Text(
//               text,
//               style: TextStyle(
//                 color: AppTheme.primaryColor,
//                 fontSize: 12,
//                 fontWeight: FontWeight.w500,
//               ),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ignore: unused_element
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
//               style: const TextStyle(fontWeight: FontWeight.w500),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showQueryDetails(Query query) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Viewing details for Query: ${query.id}')));
//   }

//   void _handleQueryAction(String action, Query query) {
//     if (action == 'resolve') {
//       String newStatus = (query.status == 'Resolved' || query.status == 'Closed') ? 'Closed' : 'Resolved';

//       bool userSolved = newStatus == 'Resolved' ? Random().nextBool() : query.userConfirmedSolved;

//       if (newStatus == 'Closed' && query.status == 'Resolved') {
//         newStatus = 'Closed';
//       }
//       else if (query.status == 'Closed') {
//         newStatus = 'In Progress';
//       }

//       setState(() {
//         int index = _queries.indexWhere((q) => q.id == query.id);
//         if (index != -1) {
//           _queries[index] = query.copyWith(status: newStatus, userConfirmedSolved: userSolved);
//           _filterQueries();
//         }
//       });

//       if (Navigator.of(context).canPop()) {
//       }
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('${query.id} status updated to $newStatus')),
//       );
//     }
//     else if (action == 'assign') {
//       setState(() {
//         int index = _queries.indexWhere((q) => q.id == query.id);
//         if (index != -1) {
//           _queries[index] = query.copyWith(
//             status: 'In Progress',
//             userConfirmedSolved: false,
//           );
//           _filterQueries();
//         }
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('${query.id} status updated to In Progress')),
//       );
//     }
//   }

//   void _showRegisterQueryDialog() {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (context) => DraggableScrollableSheet(
//         initialChildSize: 0.8,
//         minChildSize: 0.5,
//         maxChildSize: 0.95,
//         expand: false,
//         builder: (_, scrollController) => Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
//           ),
//           padding: const EdgeInsets.all(25),
//           child: ListView(
//             controller: scrollController,
//             children: [
//               const Text('Register New Query',
//                   style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: AppTheme.primaryColor)),
//               const Divider(height: 30),

//               // Placeholder Form Fields
//               TextFormField(
//                 decoration: const InputDecoration(labelText: 'Subject'),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: 'Description'),
//                 maxLines: 3,
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: const InputDecoration(labelText: 'Category'),
//                 items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
//                 onChanged: (value) {},
//               ),
//               const SizedBox(height: 16),
//               DropdownButtonFormField<String>(
//                 decoration: const InputDecoration(labelText: 'Source'),
//                 items: _sources.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
//                 onChanged: (value) {},
//               ),

//               const SizedBox(height: 30),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   // Simulate new query creation
//                   final newQuery = Query(
//                     id: 'Q${DateTime.now().millisecondsSinceEpoch % 1000}',
//                     subject: 'New User Query (Simulated)',
//                     source: 'Student',
//                     category: 'Academic',
//                     datePosted: DateTime.now(),
//                     status: 'Open',
//                   );

//                   setState(() {
//                     _queries.insert(0, newQuery);
//                     _filterQueries();
//                   });
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text('Query ${newQuery.id} registered as Open.'),
//                         backgroundColor: AppTheme.primaryGradient.first),
//                   );
//                 },
//                 icon: const Icon(Icons.add, color: Colors.white),
//                 label: const Text('Submit Query',
//                     style: TextStyle(color: Colors.white)),
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.successGradient.first),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: _showRegisterQueryDialog,
//         icon: const Icon(Icons.add_comment, color: Colors.white),
//         label: const Text('Log Query', style: TextStyle(color: Colors.white)),
//         backgroundColor: AppTheme.primaryColor,
//       ),

//       body: NestedScrollView(
//         headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//           return <Widget>[
//             SliverAppBar(
//               title: const Text('Queries Management'),
//               pinned: true,
//               floating: true,
//               snap: true,
//               // forceElevated: innerBoxIsrolled,
//               backgroundColor: Colors.white,
//               elevation: 1,
//               bottom: TabBar(
//                 controller: _tabController,
//                 indicatorColor: Theme.of(context).primaryColor,
//                 labelColor: Theme.of(context).primaryColor,
//                 unselectedLabelColor: Colors.grey,
//                 tabs: const [
//                   Tab(text: 'All'),
//                   Tab(text: 'Open'),
//                   Tab(text: 'In Progress'),
//                   Tab(text: 'Resolved'),
//                 ],
//               ),
//             ),

//             SliverList(
//               delegate: SliverChildListDelegate([
//                 _buildSearchAndFilters(),
//                 _buildQuickStats(),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16.0),
//                   child: Divider(height: 1, thickness: 1),
//                 ),
//               ]),
//             ),
//           ];
//         },

//         body: TabBarView(
//           controller: _tabController,
//           children: [
//             _buildQueriesList('all'),
//             _buildQueriesList('Open'),
//             _buildQueriesList('In Progress'),
//             _buildQueriesList('Resolved'),
//           ],
//         ),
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
//       title: 'Queries Management App',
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
//       home: const QueriesManagementScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'dart:math';
import 'dart:async';
import 'package:intl/intl.dart';

// NOTE: Since this is the Admin UI, we must ensure we have the necessary
// packages if we were to implement playback, but for simplicity of review,
// we will just add placeholder display widgets for audio/image.
// To make this fully functional with media, the dependencies 'audioplayers'
// and logic for playback/image viewing would be needed.

// =======================================================
// MODELS & THEME
// =======================================================

// 1. AppTheme Placeholder
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
  static List<Color> get purpleGradient => [
    const Color(0xFF8B5CF6),
    const Color(0xFFEC4899),
  ];
}

// 2. Query Model (Unchanged, as it represents the ticket itself)
class Query {
  final String id;
  final String subject;
  final String source;
  final String studentName;
  final String category;
  final DateTime datePosted;
  final String status;
  final bool userConfirmedSolved;
  final DateTime? firstResponseTime;

  Query({
    required this.id,
    required this.subject,
    required this.source,
    required this.studentName,
    required this.category,
    required this.datePosted,
    required this.status,
    this.userConfirmedSolved = false,
    this.firstResponseTime,
  });

  factory Query.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;
    if (data == null) {
      throw Exception("Document data is null for ID: ${doc.id}");
    }

    DateTime? getDateTime(dynamic timestamp) {
      return (timestamp is Timestamp) ? timestamp.toDate() : null;
    }

    return Query(
      id: doc.id,
      subject: data['subject'] ?? 'No Subject',
      source: data['source'] ?? 'N/A',
      studentName: data['studentName'] ?? 'Unknown User',
      category: data['category'] ?? 'General',
      datePosted: getDateTime(data['timestamp']) ?? DateTime.now(),
      status: data['status'] ?? 'Open',
      userConfirmedSolved: data['userConfirmedSolved'] ?? false,
      firstResponseTime: getDateTime(data['firstResponseTime']),
    );
  }

  Query copyWith({String? status, bool? userConfirmedSolved}) {
    return Query(
      id: id,
      subject: subject,
      source: source,
      studentName: studentName,
      category: category,
      datePosted: datePosted,
      status: status ?? this.status,
      userConfirmedSolved: userConfirmedSolved ?? this.userConfirmedSolved,
      firstResponseTime: firstResponseTime,
    );
  }
}

// ----------------------------------------------------
// CHAT MESSAGE MODEL (MODIFIED)
// ----------------------------------------------------
class Message {
  final String id;
  final String sender;
  final String content;
  final DateTime timestamp;
  // NEW: Fields to support image and audio content
  final String? imageUrl;
  final String? audioUrl;

  Message({
    required this.id,
    required this.sender,
    required this.content,
    required this.timestamp,
    this.imageUrl,
    this.audioUrl,
  });

  factory Message.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>?;

    return Message(
      id: doc.id,
      sender: data?['sender'] ?? 'Unknown',
      // Note: 'content' can be null if the message is only an image/audio
      content: data?['content'] ?? '',
      timestamp: (data?['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      // NEW: Retrieve media URLs
      imageUrl: data?['imageUrl'] as String?,
      audioUrl: data?['audioUrl'] as String?,
    );
  }
}

// ----------------------------------------------------
// FIREBASE SERVICE CLASS (Unchanged)
// ----------------------------------------------------

class QueryService {
  final CollectionReference _queryCollection = FirebaseFirestore.instance
      .collection('support_tickets');

  // --- Query Streaming ---
  Stream<List<Query>> streamQueries() {
    return _queryCollection
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs.map((doc) => Query.fromFirestore(doc)).toList();
        });
  }

  // --- Status Update ---
  Future<void> updateQueryStatus(String id, String status) async {
    await _queryCollection.doc(id).update({
      'status': status,
      'lastUpdated': Timestamp.now(),
    });
  }

  // --- Add Query ---
  Future<void> addQuery({
    required String subject,
    required String source,
    required String category,
  }) async {
    await _queryCollection.add({
      'subject': subject,
      'source': source,
      'category': category,
      'timestamp': Timestamp.now(),
      'status': 'Open',
      'userConfirmedSolved': false,
      'firstResponseTime': null,
      'lastUpdated': Timestamp.now(),
      'studentName': source,
    });
  }

  // --- CHAT/MESSAGING SERVICE METHODS (Unchanged) ---

  Stream<List<Message>> streamMessages(String queryId) {
    // Correctly fetches messages subcollection and orders them
    return _queryCollection
        .doc(queryId)
        .collection('messages')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) {
          // Reverse to display messages in ascending order (oldest first)
          return snapshot.docs
              .map((doc) => Message.fromFirestore(doc))
              .toList()
              .reversed
              .toList();
        });
  }

  Future<void> sendMessage({
    required String queryId,
    required String sender,
    required String content,
  }) async {
    if (content.trim().isEmpty) return;

    final now = Timestamp.now();

    // NOTE: This sendMessage currently only supports text.
    // In a real Admin UI, this would need to support images/audio too.
    await _queryCollection.doc(queryId).collection('messages').add({
      'sender': sender,
      'content': content.trim(),
      'timestamp': now,
    });

    // CRITICAL FIX: Update ticket status and first response time if needed
    final doc = await _queryCollection.doc(queryId).get();
    final data = doc.data() as Map<String, dynamic>?;

    if (doc.exists && data != null && sender == 'Admin') {
      // Only set status to 'In Progress' if it's 'Open'
      if (data['status'] == 'Open') {
        await _queryCollection.doc(queryId).update({
          'status': 'In Progress',
          'lastUpdated': now,
        });
      }

      // Set the firstResponseTime if it's null (only on first admin response)
      if (data['firstResponseTime'] == null) {
        await _queryCollection.doc(queryId).update({'firstResponseTime': now});
      }
    }
  }
}

final QueryService queryService = QueryService();

// ----------------------------------------------------
// CHAT SCREEN WIDGET (MODIFIED)
// ----------------------------------------------------

class ChatScreen extends StatelessWidget {
  final Query query;
  final TextEditingController _messageController = TextEditingController();
  final String adminName = 'Admin';

  ChatScreen({super.key, required this.query});

  void _sendMessage(BuildContext context) async {
    if (_messageController.text.trim().isNotEmpty) {
      await queryService.sendMessage(
        queryId: query.id,
        sender: adminName,
        content: _messageController.text,
      );
      _messageController.clear();
    }
  }

  // Helper to build media widgets (Images/Audio)
  Widget _buildMediaContent(Message message) {
    if (message.imageUrl != null) {
      return Padding(
        padding:
            message.content.isNotEmpty
                ? const EdgeInsets.only(bottom: 8.0)
                : EdgeInsets.zero,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(
            message.imageUrl!,
            width: 200,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                width: 200,
                height: 150,
                color: Colors.grey.shade200,
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder:
                (context, error, stackTrace) => const Text(
                  'Image failed to load.',
                  style: TextStyle(color: Colors.red),
                ),
            fit: BoxFit.cover,
          ),
        ),
      );
    }

    if (message.audioUrl != null) {
      // Placeholder for Audio Player controls
      final Color iconColor =
          message.sender == adminName ? Colors.white : AppTheme.primaryColor;
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.play_circle_fill, color: iconColor, size: 30),
            const SizedBox(width: 8),
            Text('Voice Message', style: TextStyle(color: iconColor)),
            const SizedBox(width: 8),
            Icon(Icons.audiotrack, color: iconColor.withOpacity(0.5), size: 16),
          ],
        ),
      );
    }

    return const SizedBox.shrink();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              query.subject,
              style: const TextStyle(
                fontSize: 16,
                color: Color.fromARGB(255, 246, 244, 244),
              ),
            ),
            Text(
              'Ticket ID: ${query.id}',
              style: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 246, 244, 244),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.primaryColor,
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<List<Message>>(
              stream: queryService.streamMessages(query.id),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                final messages = snapshot.data ?? [];

                if (messages.isEmpty) {
                  return Center(
                    child: Text(
                      'Start the conversation for ${query.studentName}.',
                    ),
                  );
                }

                return ListView.builder(
                  reverse: false,
                  padding: const EdgeInsets.all(12.0),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final message = messages[index];
                    final isMe = message.sender == adminName;
                    return _buildMessageBubble(
                      message,
                      isMe,
                      query.studentName,
                    );
                  },
                );
              },
            ),
          ),
          // Input Field
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Send a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    onSubmitted: (_) => _sendMessage(context),
                  ),
                ),
                const SizedBox(width: 8),
                FloatingActionButton(
                  mini: true,
                  onPressed: () => _sendMessage(context),
                  backgroundColor: AppTheme.primaryColor,
                  child: const Icon(Icons.send, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message message, bool isMe, String studentName) {
    final time = DateFormat('jm').format(message.timestamp.toLocal());
    final bool isMediaMessage =
        message.imageUrl != null || message.audioUrl != null;

    // Determine the color based on sender
    final Color bubbleColor =
        isMe ? AppTheme.primaryColor.withOpacity(0.9) : Colors.grey.shade300;
    final Color textColor = isMe ? Colors.white : Colors.black87;

    // Use a Column for the bubble content
    final bubbleContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Display Media Content First
        if (isMediaMessage) _buildMediaContent(message),

        // Display Text Content if present
        if (message.content.isNotEmpty)
          Text(message.content, style: TextStyle(color: textColor)),
      ],
    );

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            margin: EdgeInsets.only(left: isMe ? 60 : 0, right: isMe ? 0 : 60),
            decoration: BoxDecoration(
              color: bubbleColor,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(15),
                topRight: const Radius.circular(15),
                bottomLeft: Radius.circular(isMe ? 15 : 0),
                bottomRight: Radius.circular(isMe ? 0 : 15),
              ),
            ),
            child: bubbleContent,
          ),
          const SizedBox(height: 2),
          // Sender and Time
          Padding(
            padding: EdgeInsets.only(left: isMe ? 0 : 12, right: isMe ? 12 : 0),
            child: Text(
              '${isMe ? 'You' : studentName} at $time',
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------
// ANIMATED CARD WRAPPER (Unchanged)
// ------------------------------------------------------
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
// QUERIES MANAGEMENT SCREEN (Unchanged)
// =======================================================

class QueriesManagementScreen extends StatefulWidget {
  const QueriesManagementScreen({super.key});

  @override
  State<QueriesManagementScreen> createState() =>
      _QueriesManagementScreenState();
}

class _QueriesManagementScreenState extends State<QueriesManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  List<Query> _allQueries = [];

  late AnimationController _statCardController;

  StreamSubscription<List<Query>>? _querySubscription;

  final List<String> _sources = ['Student', 'Company'];
  final List<String> _categories = [
    'Technical',
    'Academic',
    'Verification',
    'Placement',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _statCardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _searchController.addListener(() {
      if (mounted) setState(() {});
    });

    _querySubscription = queryService.streamQueries().listen((queries) {
      if (mounted) {
        setState(() {
          _allQueries = queries;
          _statCardController.forward(from: 0.0);
        });
      }
    });

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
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
    _querySubscription?.cancel();
    super.dispose();
  }

  List<Query> get _computedFilteredQueries {
    final searchQuery = _searchController.text.toLowerCase();

    return _allQueries.where((query) {
      final matchesSearch =
          query.subject.toLowerCase().contains(searchQuery) ||
          query.source.toLowerCase().contains(searchQuery) ||
          query.id.toLowerCase().contains(searchQuery);

      final matchesFilter =
          _selectedFilter == 'All' ||
          query.source == _selectedFilter ||
          query.category == _selectedFilter ||
          query.status == _selectedFilter;

      return matchesSearch && matchesFilter;
    }).toList();
  }

  // --- Utility Metrics Calculation (Unchanged) ---

  double _calculateAvgResponseTime(List<Query> queries) {
    final respondedQueries = queries.where(
      (q) =>
          q.firstResponseTime != null &&
          q.firstResponseTime!.isAfter(q.datePosted),
    );
    if (respondedQueries.isEmpty) return 0.0;

    final totalMinutes = respondedQueries.fold(0.0, (sum, q) {
      return sum + q.firstResponseTime!.difference(q.datePosted).inMinutes;
    });

    return totalMinutes / respondedQueries.length / 60;
  }

  double _calculateResolutionRate(List<Query> queries) {
    final resolved =
        queries
            .where((q) => q.status == 'Resolved' || q.status == 'Closed')
            .length;
    return queries.isEmpty ? 0.0 : (resolved / queries.length) * 100;
  }

  // --- Core UI Widgets (Animated Stats) ---

  Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
    final Animation<double> animation = CurvedAnimation(
      parent: _statCardController,
      curve: Interval(
        delayFactor,
        min(1.0, delayFactor + 0.3),
        curve: Curves.easeOutBack,
      ),
    );

    return Expanded(
      child: AnimatedBuilder(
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
      padding: const EdgeInsets.all(12),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: Colors.white, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats(List<Query> queries) {
    final totalNew =
        queries
            .where(
              (q) =>
                  q.status == 'Open' &&
                  q.datePosted.isAfter(
                    DateTime.now().subtract(const Duration(hours: 24)),
                  ),
            )
            .length;
    final totalPending =
        queries.where((q) => q.status == 'Pending User').length;
    final avgResponseTime = _calculateAvgResponseTime(queries);
    final resolutionRate = _calculateResolutionRate(queries);

    final newCard = _buildStatCard(
      'New (24h)',
      totalNew.toString(),
      Icons.notifications_active,
      AppTheme.primaryGradient,
    );
    final pendingCard = _buildStatCard(
      'Pending',
      totalPending.toString(),
      Icons.pending,
      AppTheme.warningGradient,
    );
    final responseCard = _buildStatCard(
      'Avg. Response',
      '${avgResponseTime.toStringAsFixed(1)}h',
      Icons.timer,
      AppTheme.infoGradient,
    );
    final resolutionCard = _buildStatCard(
      'Resolution Rate',
      '${resolutionRate.toStringAsFixed(0)}%',
      Icons.check_circle,
      AppTheme.successGradient,
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _buildAnimatedStatCard(newCard, 0.0),
            const SizedBox(width: 8),
            _buildAnimatedStatCard(pendingCard, 0.1),
            const SizedBox(width: 8),
            _buildAnimatedStatCard(responseCard, 0.2),
            const SizedBox(width: 8),
            _buildAnimatedStatCard(resolutionCard, 0.3),
          ],
        ),
      ),
    );
  }

  // --- List View Builders ---

  Widget _buildSearchAndFilters() {
    final List<String> availableFilters = [
      'All',
      ..._sources,
      ..._categories.where((c) => c != 'Placement'),
      'Pending User',
    ];

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search by subject, ID, or source...',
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

  Widget _buildQueriesList(String filter) {
    List<Query> queries = _computedFilteredQueries;

    if (filter == 'Resolved') {
      queries =
          queries
              .where((q) => q.status == 'Resolved' || q.status == 'Closed')
              .toList();
    } else if (filter != 'all') {
      queries = queries.where((q) => q.status == filter).toList();
    }

    if (_allQueries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            const Text(
              'Database is empty. Add a new query to begin.',
              style: TextStyle(fontSize: 16, color: AppTheme.primaryColor),
            ),
          ],
        ),
      );
    }

    if (queries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey.shade400),
            const SizedBox(height: 16),
            Text(
              'No queries found in the "$filter" view.',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.only(top: 0, bottom: 80, left: 16, right: 16),
      itemCount: queries.length,
      itemBuilder: (context, index) {
        final query = queries[index];
        return AnimatedEntryCard(index: index, child: _buildQueryCard(query));
      },
    );
  }

  // --- Card Building Widgets (Unchanged) ---

  Widget _buildQueryCard(Query query) {
    Color statusColor;
    IconData statusIcon;

    switch (query.status) {
      case 'Open':
        statusColor = AppTheme.errorGradient.first;
        statusIcon = Icons.error_outline;
        break;
      case 'In Progress':
        statusColor = AppTheme.infoGradient.first;
        statusIcon = Icons.pending_actions;
        break;
      case 'Pending User':
        statusColor = AppTheme.warningGradient.first;
        statusIcon = Icons.help_outline;
        break;
      case 'Resolved':
      case 'Closed':
        statusColor = AppTheme.successGradient.first;
        statusIcon = Icons.check_circle_outline;
        break;
      default:
        statusColor = Colors.grey;
        statusIcon = Icons.help;
    }

    return Card(
      elevation: 8,
      shadowColor: AppTheme.primaryColor.withOpacity(0.15),
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade100, width: 1.5),
      ),
      child: InkWell(
        // Tapping the card navigates to the chat
        onTap: () => _navigateToChat(query),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: statusColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: statusColor.withOpacity(0.3)),
                    ),
                    child: Icon(statusIcon, color: statusColor, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          query.subject,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.primaryColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          'ID: ${query.id} | From: ${query.source}',
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildStatusBadge(query.status, statusColor),
                      PopupMenuButton<String>(
                        padding: EdgeInsets.zero,
                        iconSize: 20,
                        // This handles the 'View Conversation' button click
                        onSelected: (value) => _handleQueryAction(value, query),
                        itemBuilder:
                            (context) => [
                              const PopupMenuItem(
                                value: 'view',
                                child: Text('View Conversation'),
                              ),
                              if (query.status == 'Open')
                                const PopupMenuItem(
                                  value: 'assign',
                                  child: Text('Assign/Start Ticket'),
                                ),
                              if (query.status != 'Resolved' &&
                                  query.status != 'Closed')
                                const PopupMenuItem(
                                  value: 'resolve',
                                  child: Text('Mark Resolved'),
                                ),
                            ],
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 20),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  _buildInfoChip(Icons.label_important, query.category),
                  if (query.source == 'Company')
                    _buildInfoChip(Icons.business, 'Company'),
                  if (query.source == 'Student')
                    _buildInfoChip(Icons.school, 'Student'),
                  if (query.status == 'Resolved' || query.status == 'Closed')
                    _buildSolvedStatus(query.userConfirmedSolved),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusBadge(String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        status == 'Pending User' ? 'PENDING USER' : status.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSolvedStatus(bool solved) {
    Color color =
        solved ? AppTheme.successGradient.first : AppTheme.errorGradient.first;
    String label = solved ? 'USER CONFIRMED' : 'UNCONFIRMED';
    IconData icon = solved ? Icons.thumb_up : Icons.close;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      margin: const EdgeInsets.only(right: 8),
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
            label,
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

  Widget _buildInfoChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppTheme.primaryColor),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // --- NAVIGATION FUNCTION ---
  void _navigateToChat(Query query) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => ChatScreen(query: query)));
  }

  // --- ACTION HANDLER ---
  void _handleQueryAction(String action, Query query) async {
    if (action == 'view') {
      _navigateToChat(query); // Navigates to the chat screen
      return;
    } else if (action == 'resolve') {
      String newStatus = 'Resolved';
      if (query.status == 'Resolved') {
        newStatus = 'Closed';
      }

      await queryService.updateQueryStatus(query.id, newStatus);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${query.id} status updated to $newStatus')),
      );
    } else if (action == 'assign') {
      // This update sets status to 'In Progress'
      await queryService.updateQueryStatus(query.id, 'In Progress');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${query.id} status updated to In Progress')),
      );
    }
  }

  void _showRegisterQueryDialog() {
    String selectedSource = _sources.first;
    String selectedCategory = _categories.first;
    final subjectController = TextEditingController();
    final descriptionController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (context) => DraggableScrollableSheet(
            initialChildSize: 0.8,
            minChildSize: 0.5,
            maxChildSize: 0.95,
            expand: false,
            builder:
                (_, scrollController) => StatefulBuilder(
                  builder: (BuildContext context, StateSetter modalSetState) {
                    return Container(
                      decoration: BoxDecoration(
                        color: Theme.of(context).scaffoldBackgroundColor,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(25),
                        ),
                      ),
                      padding: const EdgeInsets.all(25),
                      child: ListView(
                        controller: scrollController,
                        children: [
                          const Text(
                            'Register New Query',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const Divider(height: 30),

                          // Form Fields
                          TextFormField(
                            controller: subjectController,
                            decoration: const InputDecoration(
                              labelText: 'Subject',
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: descriptionController,
                            decoration: const InputDecoration(
                              labelText: 'Description',
                            ),
                            maxLines: 3,
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'Category',
                            ),
                            value: selectedCategory,
                            items:
                                _categories
                                    .map(
                                      (c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(c),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (value) {
                              if (value != null)
                                modalSetState(() => selectedCategory = value);
                            },
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            decoration: const InputDecoration(
                              labelText: 'Source',
                            ),
                            value: selectedSource,
                            items:
                                _sources
                                    .map(
                                      (s) => DropdownMenuItem(
                                        value: s,
                                        child: Text(s),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (value) {
                              if (value != null)
                                modalSetState(() => selectedSource = value);
                            },
                          ),

                          const SizedBox(height: 30),
                          ElevatedButton.icon(
                            onPressed: () async {
                              if (subjectController.text.isNotEmpty) {
                                await queryService.addQuery(
                                  subject: subjectController.text,
                                  source: selectedSource,
                                  category: selectedCategory,
                                );

                                if (mounted) Navigator.pop(context);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Query registered as Open.'),
                                    backgroundColor:
                                        AppTheme.primaryGradient.first,
                                  ),
                                );
                              }
                            },
                            icon: const Icon(Icons.add, color: Colors.white),
                            label: const Text(
                              'Submit Query',
                              style: TextStyle(color: Colors.white),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.successGradient.first,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
          ),
    );
  }

  // 🎯 Main build method
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showRegisterQueryDialog,
        icon: const Icon(Icons.add_comment, color: Colors.white),
        label: const Text('Log Query', style: TextStyle(color: Colors.white)),
        backgroundColor: AppTheme.primaryColor,
      ),

      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            SliverAppBar(
              title: const Text('Queries Management'),
              pinned: true,
              floating: true,
              snap: true,
              backgroundColor: Colors.white,
              elevation: 1,
              bottom: TabBar(
                controller: _tabController,
                indicatorColor: Theme.of(context).primaryColor,
                labelColor: Theme.of(context).primaryColor,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: 'All'),
                  Tab(text: 'Open'),
                  Tab(text: 'In Progress'),
                  Tab(text: 'Resolved'),
                ],
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                _buildSearchAndFilters(),
                _buildQuickStats(_allQueries),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Divider(height: 1, thickness: 1),
                ),
              ]),
            ),
          ];
        },
        body: StreamBuilder<List<Query>>(
          stream: queryService.streamQueries(),
          builder: (context, snapshot) {
            // Handle loading and error states
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text(
                    'Data Error: ${snapshot.error}',
                    style: const TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting &&
                _allQueries.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            return TabBarView(
              controller: _tabController,
              children: [
                _buildQueriesList('all'),
                _buildQueriesList('Open'),
                _buildQueriesList('In Progress'),
                _buildQueriesList('Resolved'),
              ],
            );
          },
        ),
      ),
    );
  }
}

// =======================================================
// Main function to run the app
// =======================================================
void main() async {
  // CRITICAL: Must be called for Firebase initialization
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // NOTE: Replace with your actual Firebase initialization if running in a real device/emulator
    // This is commented out to allow local running without full Firebase setup
    // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    print(
      'Firebase initialization mock done. Please ensure you configure your Firebase options if running this code.',
    );
  } catch (e) {
    print('Firebase initialization error: $e');
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Queries Management App',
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
          backgroundColor: Colors.white,
          foregroundColor: AppTheme.primaryColor,
        ),
        chipTheme: ChipThemeData(
          backgroundColor: Colors.grey.shade100,
          selectedColor: AppTheme.primaryColor.withOpacity(0.2),
          secondarySelectedColor: AppTheme.primaryColor,
          labelStyle: TextStyle(color: Colors.grey.shade700),
        ),
      ),
      home: const QueriesManagementScreen(),
    );
  }
}
