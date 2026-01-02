// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async'; // Required for Future.delayed in animations

// // --- Placeholder Models and Theme ---

// // 1. Project Model
// class Project {
//   final int id;
//   final String title;
//   final String clientName;
//   final String category;
//   final double budget;
//   final String status; // 'open', 'in_progress', 'completed', 'cancelled'
//   final DateTime postedDate;

//   Project({
//     required this.id,
//     required this.title,
//     required this.clientName,
//     required this.category,
//     required this.budget,
//     required this.status,
//     required this.postedDate,
//   });

//   // Simple copyWith for status updates
//   Project copyWith({String? status}) {
//     return Project(
//       id: id,
//       title: title,
//       clientName: clientName,
//       category: category,
//       budget: budget,
//       status: status ?? this.status,
//       postedDate: postedDate,
//     );
//   }
// }

// // 2. AppTheme Placeholder (UNCHANGED)
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)]; // Green (Completed)
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)]; // Orange (Open/Pending)
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)]; // Cyan/Blue (In Progress)
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];

//   // --- MODIFIED STAT CARD GRADIENTS to match the desired look ---
//   static const totalStudentCardGradient = [
//     Color(0xFF8B5CF6), // Darker Purple (from primaryGradient)
//     Color(0xFF6366F1), // Lighter Blue
//   ];

//   static const activeStudentCardGradient = [
//     Color(0xFF10B981), // Green (from successGradient)
//     Color(0xFF06D6A0), // Teal
//   ];

//   static const inactiveStudentCardGradient = [
//     Color(0xFFF59E0B), // Darker Orange (from warningGradient)
//     Color(0xFFF97316), // Lighter Orange
//   ];
//   // --- END OF MODIFIED STAT CARD GRADIENTS ---

//   static List<Color> get purpleGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)]; // Purple/Pink; // Red (Cancelled)
// }


// // =======================================================
// // NEW ANIMATED CARD WRAPPER (Staggered List Entry)
// // =======================================================
// class AnimatedProjectCard extends StatefulWidget {
//   final Widget child;
//   final int index;
//   final Duration delay;

//   const AnimatedProjectCard({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = const Duration(milliseconds: 50),
//   });

//   @override
//   State<AnimatedProjectCard> createState() => _AnimatedProjectCardState();
// }

// class _AnimatedProjectCardState extends State<AnimatedProjectCard>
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
// // FREELANCE MANAGEMENT SCREEN
// // =======================================================

// class FreelanceManagementScreen extends StatefulWidget {
//   const FreelanceManagementScreen({super.key});

//   @override
//   State<FreelanceManagementScreen> createState() =>
//       _FreelanceManagementScreenState();
// }

// class _FreelanceManagementScreenState extends State<FreelanceManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Project> _projects = [];
//   List<Project> _filteredProjects = [];

//   final List<String> _categories = [
//     'Web Dev',
//     'Design',
//     'Writing',
//     'Marketing',
//     'Mobile Dev'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _loadMockProjects();
//     _searchController.addListener(_filterProjects);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _searchController.removeListener(_filterProjects);
//     _searchController.dispose();
//     super.dispose();
//   }

//   // --- Data & Filtering Logic ---

//   void _loadMockProjects() {
//     final random = Random();
//     _projects = List.generate(40, (index) {
//       final category = _categories[random.nextInt(_categories.length)];
//       final status =
//           ['open', 'in_progress', 'completed', 'cancelled'][random.nextInt(4)];

//       return Project(
//         id: index + 1001,
//         title: '$category Project ${index + 1}',
//         clientName: 'Client ${String.fromCharCode(65 + random.nextInt(26))}',
//         category: category,
//         budget: (random.nextDouble() * 4000) + 500, // Budget between $500 and $4500
//         status: status,
//         postedDate: DateTime.now().subtract(
//           Duration(days: random.nextInt(365)),
//         ),
//       );
//     });
//     _filterProjects(); // Initial filtering
//   }

//   void _filterProjects() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredProjects = _projects.where((project) {
//         final matchesSearch = project.title.toLowerCase().contains(searchQuery) ||
//             project.clientName.toLowerCase().contains(searchQuery) ||
//             project.category.toLowerCase().contains(searchQuery);

//         final matchesFilter =
//             _selectedFilter == 'All' || project.category == _selectedFilter;

//         return matchesSearch && matchesFilter;
//       }).toList();
//     });
//   }

//   void _updateProjectStatus(Project project, String newStatus) {
//     setState(() {
//       final index = _projects.indexWhere((p) => p.id == project.id);
//       if (index != -1) {
//         _projects[index] = project.copyWith(status: newStatus);
//         _filterProjects();
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${project.title} status updated to $newStatus'),
//         backgroundColor: AppTheme.successGradient.first,
//       ),
//     );
//   }

//   // =======================================================
//   // ANIMATION HELPER FOR QUICK STATS CARDS (Staggered Cards)
//   // =======================================================

//   Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
//     // NOTE: This controller is created locally in the build method, which is generally 
//     // discouraged for performance/memory reasons, but kept here to match the 
//     // animated behavior requested from the source code.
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

//     if (!controller.isAnimating) {
//       Future.delayed(
//           Duration(milliseconds: (delayFactor * 1000).toInt() + 100), () {
//         if (mounted) controller.forward();
//       });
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
//   }

//   // --- Utility Widgets ---

//   Color _getDarkerColor(Color color, [double factor = 0.2]) {
//     return Colors.white; // Force content color to white for stat cards
//   }

//   Widget _StatCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required List<Color> gradient,
//   }) {
//     final Color contentColor = _getDarkerColor(gradient.last, 0.25);
//     final Color titleColor = contentColor.withOpacity(0.85);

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
//               color: gradient.last.withOpacity(0.3),
//               blurRadius: 8,
//               offset: const Offset(0, 4)),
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
//           Text(
//             title,
//             style: TextStyle(
//               color: titleColor, 
//               fontSize: 15,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status) {
//     Color color;
//     IconData icon;
//     String label;

//     switch (status) {
//       case 'open':
//         color = AppTheme.warningGradient.first;
//         icon = Icons.lock_open;
//         label = 'OPEN';
//         break;
//       case 'in_progress':
//         color = AppTheme.infoGradient.first;
//         icon = Icons.pending_actions;
//         label = 'IN PROGRESS';
//         break;
//       case 'completed':
//         color = AppTheme.successGradient.first;
//         icon = Icons.check_circle;
//         label = 'COMPLETED';
//         break;
//       case 'cancelled':
//         color = AppTheme.errorGradient.first;
//         icon = Icons.cancel;
//         label = 'CANCELLED';
//         break;
//       default:
//         color = Colors.grey;
//         icon = Icons.help;
//         label = 'UNKNOWN';
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: color.withOpacity(0.5), width: 1),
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

//   List<Color> _getCategoryGradient(String category) {
//     switch (category) {
//       case 'Web Dev':
//         return AppTheme.primaryGradient;
//       case 'Design':
//         return AppTheme.purpleGradient;
//       case 'Writing':
//         return AppTheme.infoGradient;
//       case 'Marketing':
//         return AppTheme.warningGradient;
//       case 'Mobile Dev':
//         return AppTheme.successGradient;
//       default:
//         return AppTheme.primaryGradient;
//     }
//   }

//   IconData _getCategoryIcon(String category) {
//     switch (category) {
//       case 'Web Dev':
//         return Icons.web;
//       case 'Design':
//         return Icons.palette;
//       case 'Writing':
//         return Icons.edit;
//       case 'Marketing':
//         return Icons.trending_up;
//       case 'Mobile Dev':
//         return Icons.phone_android;
//       default:
//         return Icons.work;
//     }
//   }
  
//   // =======================================================
//   // NEW: Search and Filters Widget (Needed for ListView headers)
//   // =======================================================
//   Widget _buildSearchAndFilters() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             decoration: InputDecoration(
//               hintText: 'Search projects, clients, categories...',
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
//                 ..._categories,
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
//                         _filterProjects();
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

//   // =======================================================
//   // MODIFIED: _buildQuickStats to use the animated wrapper
//   // =======================================================

//   Widget _buildQuickStats() {
//     final all = _projects.length;
//     final open = _projects.where((p) => p.status == 'open').length;
//     final inProgress = _projects.where((p) => p.status == 'in_progress').length;

//     final totalCard = _StatCard(
//       title: 'Total Projects',
//       value: all.toString(),
//       icon: Icons.list_alt,
//       gradient: AppTheme.totalStudentCardGradient,
//     );
//     final openCard = _StatCard(
//       title: 'Open Bids projects',
//       value: open.toString(),
//       icon: Icons.lock_open,
//       gradient: AppTheme.activeStudentCardGradient,
//     );
//     final inProgressCard = _StatCard(
//       title: 'In Progress Projects',
//       value: inProgress.toString(),
//       icon: Icons.pending_actions,
//       gradient: AppTheme.inactiveStudentCardGradient,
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
//               openCard,
//               0.15, // Staggered delay 2
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnimatedStatCard(
//               inProgressCard,
//               0.30, // Staggered delay 3
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // =======================================================
//   // CORRECTED: _buildProjectsList logic for headers and list items
//   // =======================================================

//   Widget _buildProjectsList(String filter) {
//     List<Project> projects = _filteredProjects.where((p) {
//       if (filter == 'all') return true;
//       return p.status == filter;
//     }).toList();

//     const int fixedHeaderCount = 3; 

//     if (projects.isEmpty) {
//       // Ensure search and filters are present even when empty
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
//                 Icon(Icons.work_history,
//                     size: 64, color: Colors.grey.shade400),
//                 const SizedBox(height: 16),
//                 Text(
//                   'No projects found',
//                   style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.builder(
//       itemCount: projects.length + fixedHeaderCount,
//       padding: const EdgeInsets.all(0),
//       itemBuilder: (context, index) {
//         if (index == 0) {
//           // Header 1: Search and Filters
//           return _buildSearchAndFilters(); 
//         }
//         if (index == 1) {
//           // Header 2: Quick Stats
//           return _buildQuickStats(); 
//         }
//         if (index == 2) {
//           // Header 3: Separator
//           return const SizedBox(height: 16); 
//         }

//         final projectIndex = index - fixedHeaderCount;
//         final project = projects[projectIndex];

//         // Project Card: Wrapped in the staggered animation
//         return AnimatedProjectCard(
//           index: projectIndex,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: _buildProjectCard(project),
//           ),
//         );
//       },
//     );
//   }

//   // --- Other Methods ---

//   Widget _buildProjectCard(Project project) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: InkWell(
//         onTap: () => _showProjectDetails(project),
//         borderRadius: BorderRadius.circular(16),
//         child: Padding(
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
//                         colors: _getCategoryGradient(project.category),
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Icon(
//                       _getCategoryIcon(project.category),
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
//                           project.title,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         Text(
//                           project.clientName,
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   _buildStatusBadge(project.status),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   _buildMetric('Budget',
//                       '\$${project.budget.toStringAsFixed(0)}', Icons.payments),
//                   const SizedBox(width: 20),
//                   _buildMetric('Category', project.category, Icons.category),
//                   const Spacer(),
//                   PopupMenuButton<String>(
//                     onSelected: (value) => _handleProjectAction(value, project),
//                     itemBuilder: (context) => [
//                       const PopupMenuItem(value: 'view', child: Text('View Details')),
//                       if (project.status == 'open')
//                         const PopupMenuItem(
//                             value: 'start', child: Text('Mark In Progress')),
//                       if (project.status == 'in_progress')
//                         const PopupMenuItem(
//                             value: 'complete', child: Text('Mark Completed')),
//                       if (project.status != 'cancelled')
//                         const PopupMenuItem(
//                             value: 'cancel', child: Text('Cancel Project')),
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
//           style: TextStyle(
//             fontSize: 12,
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }

//   void _showAddProjectDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Post New Project'),
//         content: const Text('Project posting form would go here.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Post Project'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showProjectDetails(Project project) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Viewing details for "${project.title}"')),
//     );
//   }

//   void _handleProjectAction(String action, Project project) {
//     switch (action) {
//       case 'view':
//         _showProjectDetails(project);
//         break;
//       case 'start':
//         _updateProjectStatus(project, 'in_progress');
//         break;
//       case 'complete':
//         _updateProjectStatus(project, 'completed');
//         break;
//       case 'cancel':
//         _updateProjectStatus(project, 'cancelled');
//         break;
//     }
//   }
  
//   // =======================================================
//   // NEW: Main Build Method (Scaffold)
//   // =======================================================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       appBar: AppBar(
//         title: const Text('Freelance Platform Management'),
//         backgroundColor: Colors.transparent,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           tabs: const [
//             Tab(text: 'All Projects'),
//             Tab(text: 'Open'),
//             Tab(text: 'In Progress'),
//             Tab(text: 'Completed'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildProjectsList('all'),
//           _buildProjectsList('open'),
//           _buildProjectsList('in_progress'),
//           _buildProjectsList('completed'),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddProjectDialog(),
//         icon: const Icon(Icons.post_add),
//         label: const Text('Post Project'),
//         backgroundColor: Theme.of(context).primaryColor,
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async'; // Required for Future.delayed in animations

// // --- Placeholder Models and Theme ---

// // 1. Project Model
// class Project {
//   final int id;
//   final String title;
//   final String clientName;
//   final String category;
//   final double budget;
//   final String status; // 'open', 'in_progress', 'completed', 'cancelled'
//   final DateTime postedDate;

//   Project({
//     required this.id,
//     required this.title,
//     required this.clientName,
//     required this.category,
//     required this.budget,
//     required this.status,
//     required this.postedDate,
//   });

//   // Simple copyWith for status updates
//   Project copyWith({String? status}) {
//     return Project(
//       id: id,
//       title: title,
//       clientName: clientName,
//       category: category,
//       budget: budget,
//       status: status ?? this.status,
//       postedDate: postedDate,
//     );
//   }
// }

// // 2. AppTheme Placeholder (UNCHANGED)
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)]; // Green (Completed)
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)]; // Orange (Open/Pending)
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)]; // Cyan/Blue (In Progress)
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];

//   // --- MODIFIED STAT CARD GRADIENTS to match the desired look ---
//   static const totalStudentCardGradient = [
//     Color(0xFF8B5CF6), // Darker Purple (from primaryGradient)
//     Color(0xFF6366F1), // Lighter Blue
//   ];

//   static const activeStudentCardGradient = [
//     Color(0xFF10B981), // Green (from successGradient)
//     Color(0xFF06D6A0), // Teal
//   ];

//   static const inactiveStudentCardGradient = [
//     Color(0xFFF59E0B), // Darker Orange (from warningGradient)
//     Color(0xFFF97316), // Lighter Orange
//   ];
//   // --- END OF MODIFIED STAT CARD GRADIENTS ---

//   static List<Color> get purpleGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)]; // Purple/Pink; // Red (Cancelled)
// }

// // =======================================================
// // NEW ANIMATED CARD WRAPPER (Staggered List Entry)
// // =======================================================
// class AnimatedProjectCard extends StatefulWidget {
//   final Widget child;
//   final int index;
//   final Duration delay;

//   const AnimatedProjectCard({
//     super.key,
//     required this.child,
//     required this.index,
//     this.delay = const Duration(milliseconds: 50),
//   });

//   @override
//   State<AnimatedProjectCard> createState() => _AnimatedProjectCardState();
// }

// class _AnimatedProjectCardState extends State<AnimatedProjectCard>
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
// // FREELANCE MANAGEMENT SCREEN
// // =======================================================

// class FreelanceManagementScreen extends StatefulWidget {
//   const FreelanceManagementScreen({super.key});

//   @override
//   State<FreelanceManagementScreen> createState() =>
//       _FreelanceManagementScreenState();
// }

// class _FreelanceManagementScreenState extends State<FreelanceManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Project> _projects = [];
//   List<Project> _filteredProjects = [];

//   final List<String> _categories = [
//     'Web Dev',
//     'Design',
//     'Writing',
//     'Marketing',
//     'Mobile Dev'
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _loadMockProjects();
//     _searchController.addListener(_filterProjects);
//   }

//   @override
//   void dispose() {
//     _tabController.dispose();
//     _searchController.removeListener(_filterProjects);
//     _searchController.dispose();
//     super.dispose();
//   }

//   // --- Data & Filtering Logic ---

//   void _loadMockProjects() {
//     final random = Random();
//     _projects = List.generate(40, (index) {
//       final category = _categories[random.nextInt(_categories.length)];
//       final status =
//           ['open', 'in_progress', 'completed', 'cancelled'][random.nextInt(4)];

//       return Project(
//         id: index + 1001,
//         title: '$category Project ${index + 1}',
//         clientName: 'Client ${String.fromCharCode(65 + random.nextInt(26))}',
//         category: category,
//         budget: (random.nextDouble() * 4000) + 500, // Budget between $500 and $4500
//         status: status,
//         postedDate: DateTime.now().subtract(
//           Duration(days: random.nextInt(365)),
//         ),
//       );
//     });
//     _filterProjects(); // Initial filtering
//   }

//   void _filterProjects() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredProjects = _projects.where((project) {
//         final matchesSearch = project.title.toLowerCase().contains(searchQuery) ||
//             project.clientName.toLowerCase().contains(searchQuery) ||
//             project.category.toLowerCase().contains(searchQuery);

//         final matchesFilter =
//             _selectedFilter == 'All' || project.category == _selectedFilter;

//         return matchesSearch && matchesFilter;
//       }).toList();
//     });
//   }

//   void _updateProjectStatus(Project project, String newStatus) {
//     setState(() {
//       final index = _projects.indexWhere((p) => p.id == project.id);
//       if (index != -1) {
//         _projects[index] = project.copyWith(status: newStatus);
//         _filterProjects();
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('${project.title} status updated to $newStatus'),
//         backgroundColor: AppTheme.successGradient.first,
//       ),
//     );
//   }

//   // =======================================================
//   // ANIMATION HELPER FOR QUICK STATS CARDS (Staggered Cards)
//   // =======================================================

//   Widget _buildAnimatedStatCard(Widget statCard, double delayFactor) {
//     // NOTE: This controller is created locally in the build method, which is generally
//     // discouraged for performance/memory reasons, but kept here to match the
//     // animated behavior requested from the source code.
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

//     if (!controller.isAnimating) {
//       Future.delayed(
//           Duration(milliseconds: (delayFactor * 1000).toInt() + 100), () {
//         if (mounted) controller.forward();
//       });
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
//   }

//   // --- Utility Widgets ---

//   Color _getDarkerColor(Color color, [double factor = 0.2]) {
//     return Colors.white; // Force content color to white for stat cards
//   }

//   Widget _StatCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required List<Color> gradient,
//   }) {
//     final Color contentColor = _getDarkerColor(gradient.last, 0.25);
//     final Color titleColor = contentColor.withOpacity(0.85);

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
//               color: gradient.last.withOpacity(0.3),
//               blurRadius: 8,
//               offset: const Offset(0, 4)),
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
//           Text(
//             title,
//             style: TextStyle(
//               color: titleColor,
//               fontSize: 15,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildStatusBadge(String status) {
//     Color color;
//     IconData icon;
//     String label;

//     switch (status) {
//       case 'open':
//         color = AppTheme.warningGradient.first;
//         icon = Icons.lock_open;
//         label = 'OPEN';
//         break;
//       case 'in_progress':
//         color = AppTheme.infoGradient.first;
//         icon = Icons.pending_actions;
//         label = 'IN PROGRESS';
//         break;
//       case 'completed':
//         color = AppTheme.successGradient.first;
//         icon = Icons.check_circle;
//         label = 'COMPLETED';
//         break;
//       case 'cancelled':
//         color = AppTheme.errorGradient.first;
//         icon = Icons.cancel;
//         label = 'CANCELLED';
//         break;
//       default:
//         color = Colors.grey;
//         icon = Icons.help;
//         label = 'UNKNOWN';
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: color.withOpacity(0.5), width: 1),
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

//   List<Color> _getCategoryGradient(String category) {
//     switch (category) {
//       case 'Web Dev':
//         return AppTheme.primaryGradient;
//       case 'Design':
//         return AppTheme.purpleGradient;
//       case 'Writing':
//         return AppTheme.infoGradient;
//       case 'Marketing':
//         return AppTheme.warningGradient;
//       case 'Mobile Dev':
//         return AppTheme.successGradient;
//       default:
//         return AppTheme.primaryGradient;
//     }
//   }

//   IconData _getCategoryIcon(String category) {
//     switch (category) {
//       case 'Web Dev':
//         return Icons.web;
//       case 'Design':
//         return Icons.palette;
//       case 'Writing':
//         return Icons.edit;
//       case 'Marketing':
//         return Icons.trending_up;
//       case 'Mobile Dev':
//         return Icons.phone_android;
//       default:
//         return Icons.work;
//     }
//   }

//   // =======================================================
//   // NEW: Search and Filters Widget (Needed for ListView headers)
//   // =======================================================
//   Widget _buildSearchAndFilters() {
//     return Container(
//       padding: const EdgeInsets.all(16),
//       child: Column(
//         children: [
//           TextField(
//             controller: _searchController,
//             decoration: InputDecoration(
//               hintText: 'Search projects, clients, categories...',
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
//                 ..._categories,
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
//                         _filterProjects();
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

//   // =======================================================
//   // MODIFIED: _buildQuickStats to use the animated wrapper
//   // =======================================================

//   Widget _buildQuickStats() {
//     final all = _projects.length;
//     final open = _projects.where((p) => p.status == 'open').length;
//     final inProgress = _projects.where((p) => p.status == 'in_progress').length;

//     final totalCard = _StatCard(
//       title: 'Total Projects',
//       value: all.toString(),
//       icon: Icons.list_alt,
//       gradient: AppTheme.totalStudentCardGradient,
//     );
//     final openCard = _StatCard(
//       title: 'Open Bids projects',
//       value: open.toString(),
//       icon: Icons.lock_open,
//       gradient: AppTheme.activeStudentCardGradient,
//     );
//     final inProgressCard = _StatCard(
//       title: 'In Progress Projects',
//       value: inProgress.toString(),
//       icon: Icons.pending_actions,
//       gradient: AppTheme.inactiveStudentCardGradient,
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
//               openCard,
//               0.15, // Staggered delay 2
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: _buildAnimatedStatCard(
//               inProgressCard,
//               0.30, // Staggered delay 3
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // =======================================================
//   // CORRECTED: _buildProjectsList logic for headers and list items
//   // =======================================================

//   Widget _buildProjectsList(String filter) {
//     List<Project> projects = _filteredProjects.where((p) {
//       if (filter == 'all') return true;
//       return p.status == filter;
//     }).toList();

//     const int fixedHeaderCount = 3;

//     if (projects.isEmpty) {
//       // Ensure search and filters are present even when empty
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
//                 Icon(Icons.work_history,
//                     size: 64, color: Colors.grey.shade400),
//                 const SizedBox(height: 16),
//                 Text(
//                   'No projects found',
//                   style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       );
//     }

//     return ListView.builder(
//       itemCount: projects.length + fixedHeaderCount,
//       padding: const EdgeInsets.all(0),
//       itemBuilder: (context, index) {
//         if (index == 0) {
//           // Header 1: Search and Filters
//           return _buildSearchAndFilters();
//         }
//         if (index == 1) {
//           // Header 2: Quick Stats
//           return _buildQuickStats();
//         }
//         if (index == 2) {
//           // Header 3: Separator
//           return const SizedBox(height: 16);
//         }

//         final projectIndex = index - fixedHeaderCount;
//         final project = projects[projectIndex];

//         // Project Card: Wrapped in the staggered animation
//         return AnimatedProjectCard(
//           index: projectIndex,
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: _buildProjectCard(project),
//           ),
//         );
//       },
//     );
//   }

//   // --- Other Methods ---

//   Widget _buildProjectCard(Project project) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       child: InkWell(
//         onTap: () => _showProjectDetails(project),
//         borderRadius: BorderRadius.circular(16),
//         child: Padding(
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
//                         colors: _getCategoryGradient(project.category),
//                       ),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Icon(
//                       _getCategoryIcon(project.category),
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
//                           project.title,
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                           ),
//                           maxLines: 1,
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                         Text(
//                           project.clientName,
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   _buildStatusBadge(project.status),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               Row(
//                 children: [
//                   _buildMetric('Budget',
//                       '\$${project.budget.toStringAsFixed(0)}', Icons.payments),
//                   const SizedBox(width: 20),
//                   _buildMetric('Category', project.category, Icons.category),
//                   const Spacer(),
//                   PopupMenuButton<String>(
//                     onSelected: (value) => _handleProjectAction(value, project),
//                     itemBuilder: (context) => [
//                       const PopupMenuItem(value: 'view', child: Text('View Details')),
//                       if (project.status == 'open')
//                         const PopupMenuItem(
//                             value: 'start', child: Text('Mark In Progress')),
//                       if (project.status == 'in_progress')
//                         const PopupMenuItem(
//                             value: 'complete', child: Text('Mark Completed')),
//                       if (project.status != 'cancelled')
//                         const PopupMenuItem(
//                             value: 'cancel', child: Text('Cancel Project')),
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
//           style: TextStyle(
//             fontSize: 12,
//             color: Colors.grey.shade600,
//           ),
//         ),
//       ],
//     );
//   }

//   void _showAddProjectDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Post New Project'),
//         content: const Text('Project posting form would go here.'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Post Project'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _showProjectDetails(Project project) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('Viewing details for "${project.title}"')),
//     );
//   }

//   void _handleProjectAction(String action, Project project) {
//     switch (action) {
//       case 'view':
//         _showProjectDetails(project);
//         break;
//       case 'start':
//         _updateProjectStatus(project, 'in_progress');
//         break;
//       case 'complete':
//         _updateProjectStatus(project, 'completed');
//         break;
//       case 'cancel':
//         _updateProjectStatus(project, 'cancelled');
//         break;
//     }
//   }

//   // =======================================================
//   // NEW: Main Build Method (Scaffold)
//   // =======================================================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//       appBar: AppBar(
//         title: const Text('Freelance Platform Management'),
//         backgroundColor: Colors.transparent,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           tabs: const [
//             Tab(text: 'All Projects'),
//             Tab(text: 'Open'),
//             Tab(text: 'In Progress'),
//             Tab(text: 'Completed'),
//           ],
//         ),
//       ),
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           _buildProjectsList('all'),
//           _buildProjectsList('open'),
//           _buildProjectsList('in_progress'),
//           _buildProjectsList('completed'),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddProjectDialog(),
//         icon: const Icon(Icons.post_add),
//         label: const Text('Post Project'),
//         backgroundColor: Theme.of(context).primaryColor,
//       ),
//     );
//   }
// }

/*****************above correct code******************** */

import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async'; // Required for Future.delayed in animations
import 'package:cloud_firestore/cloud_firestore.dart'; // <-- CHANGED: Firebase Import

// --- Placeholder Models and Theme ---

// 1. Project Model
class Project {
  final String id; // <-- CHANGED: Firebase IDs are Strings
  final String title;
  final String clientName;
  final String category;
  final double budget;
  final String status; // 'open', 'in_progress', 'completed', 'cancelled'
  final DateTime postedDate;

  Project({
    required this.id,
    required this.title,
    required this.clientName,
    required this.category,
    required this.budget,
    required this.status,
    required this.postedDate,
  });

  // Simple copyWith for status updates
  Project copyWith({String? status}) {
    return Project(
      id: id,
      title: title,
      clientName: clientName,
      category: category,
      budget: budget,
      status: status ?? this.status,
      postedDate: postedDate,
    );
  }

  // <-- CHANGED: Add factory constructor to parse Firebase data safely -->
  factory Project.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>? ?? {};

    // Helper to safely parse budget (could be int or double)
    double budget = 0.0;
    if (data['budget'] is int) {
      budget = (data['budget'] as int).toDouble();
    } else if (data['budget'] is double) {
      budget = data['budget'];
    }

    return Project(
      id: doc.id,
      title: data['title'] ?? 'Untitled Project',
      clientName: data['clientName'] ?? 'Unknown Client',
      category: data['category'] ?? 'General',
      budget: budget,
      status: data['status'] ?? 'open',
      postedDate:
          (data['postedDate'] as Timestamp? ?? Timestamp.now()).toDate(),
    );
  }
  // <-- END OF CHANGE -->
}

// 2. AppTheme Placeholder (UNCHANGED)
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ]; // Blue/Purple
  static const successGradient = [
    Color(0xFF10B981),
    Color(0xFF06D6A0),
  ]; // Green (Completed)
  static const warningGradient = [
    Color(0xFFF59E0B),
    Color(0xFFF97316),
  ]; // Orange (Open/Pending)
  static const infoGradient = [
    Color(0xFF3B82F6),
    Color(0xFF06B6D4),
  ]; // Cyan/Blue (In Progress)
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];

  static const totalStudentCardGradient = [
    Color(0xFF8B5CF6),
    Color(0xFF6366F1),
  ];

  static const activeStudentCardGradient = [
    Color(0xFF10B981),
    Color(0xFF06D6A0),
  ];

  static const inactiveStudentCardGradient = [
    Color(0xFFF59E0B),
    Color(0xFFF97316),
  ];

  static List<Color> get purpleGradient => [
    const Color(0xFF8B5CF6),
    const Color(0xFFEC4899),
  ];
}

// =======================================================
// NEW ANIMATED CARD WRAPPER (Staggered List Entry)
// (No change)
// =======================================================
class AnimatedProjectCard extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration delay;

  const AnimatedProjectCard({
    super.key,
    required this.child,
    required this.index,
    this.delay = const Duration(milliseconds: 50),
  });

  @override
  State<AnimatedProjectCard> createState() => _AnimatedProjectCardState();
}

class _AnimatedProjectCardState extends State<AnimatedProjectCard>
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
// FREELANCE MANAGEMENT SCREEN
// =======================================================

class FreelanceManagementScreen extends StatefulWidget {
  const FreelanceManagementScreen({super.key});

  @override
  State<FreelanceManagementScreen> createState() =>
      _FreelanceManagementScreenState();
}

class _FreelanceManagementScreenState extends State<FreelanceManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';

  // <-- CHANGED: Yeh lists ab StreamBuilder se populate hongi -->
  List<Project> _projects = [];
  List<Project> _filteredProjects = [];
  // <-- END OF CHANGE -->

  final List<String> _categories = [
    'Web Dev',
    'Design',
    'Writing',
    'Marketing',
    'Mobile Dev',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    // _loadMockProjects(); // <-- CHANGED: Mock data ko remove kar diya
    _searchController.addListener(_filterProjects);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.removeListener(_filterProjects);
    _searchController.dispose();
    super.dispose();
  }

  // --- Data & Filtering Logic ---

  // <-- CHANGED: _loadMockProjects() function poora remove kar diya gaya hai -->

  // <-- CHANGED: _filterProjects() ab sirf rebuild trigger karega -->
  void _filterProjects() {
    // Asal filtering logic ab StreamBuilder ke 'builder' function mein hai.
    // Yeh function sirf search text change hone par UI ko rebuild karne ka signal deta hai.
    setState(() {});
  }
  // <-- END OF CHANGE -->

  // <-- CHANGED: _updateProjectStatus ab Firebase ko update karega -->
  void _updateProjectStatus(Project project, String newStatus) {
    FirebaseFirestore.instance
        .collection('freelance_opportunities')
        .doc(project.id) // String ID istemaal karein
        .update({'status': newStatus})
        .then((_) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${project.title} status updated to $newStatus'),
              backgroundColor: AppTheme.successGradient.first,
            ),
          );
          // setState() ki zaroorat nahi hai, StreamBuilder automatically update ho jayega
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
  // <-- END OF CHANGE -->

  // ... (Baaki helper functions _buildAnimatedStatCard, _StatCard, _buildStatusBadge, etc. same rahenge) ...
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

  Color _getDarkerColor(Color color, [double factor = 0.2]) {
    return Colors.white;
  }

  Widget _StatCard({
    required String title,
    required String value,
    required IconData icon,
    required List<Color> gradient,
  }) {
    final Color contentColor = _getDarkerColor(gradient.last, 0.25);
    final Color titleColor = contentColor.withOpacity(0.85);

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
    String label;

    switch (status) {
      case 'open':
        color = AppTheme.warningGradient.first;
        icon = Icons.lock_open;
        label = 'OPEN';
        break;
      case 'in_progress':
        color = AppTheme.infoGradient.first;
        icon = Icons.pending_actions;
        label = 'IN PROGRESS';
        break;
      case 'completed':
        color = AppTheme.successGradient.first;
        icon = Icons.check_circle;
        label = 'COMPLETED';
        break;
      case 'cancelled':
        color = AppTheme.errorGradient.first;
        icon = Icons.cancel;
        label = 'CANCELLED';
        break;
      default:
        color = Colors.grey;
        icon = Icons.help;
        label = 'UNKNOWN';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.5), width: 1),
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

  List<Color> _getCategoryGradient(String category) {
    switch (category) {
      case 'Web Dev':
        return AppTheme.primaryGradient;
      case 'Design':
        return AppTheme.purpleGradient;
      case 'Writing':
        return AppTheme.infoGradient;
      case 'Marketing':
        return AppTheme.warningGradient;
      case 'Mobile Dev':
        return AppTheme.successGradient;
      default:
        return AppTheme.primaryGradient;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category) {
      case 'Web Dev':
        return Icons.web;
      case 'Design':
        return Icons.palette;
      case 'Writing':
        return Icons.edit;
      case 'Marketing':
        return Icons.trending_up;
      case 'Mobile Dev':
        return Icons.phone_android;
      default:
        return Icons.work;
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
              hintText: 'Search projects, clients, categories...',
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
                  ['All', ..._categories].map((filter) {
                    final isSelected = _selectedFilter == filter;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: FilterChip(
                        label: Text(filter),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedFilter = selected ? filter : 'All';
                            // <-- CHANGED: _filterProjects() ko call karne ki zaroorat nahi hai
                            // kyonki filtering logic ab StreamBuilder mein hai.
                            // setState() hi rebuild trigger kar dega.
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

  // <-- CHANGED: _buildQuickStats ab dynamic data (_projects list se) lega -->
  Widget _buildQuickStats() {
    // Stat cards ab real data par calculate honge
    final all = _projects.length;
    final open = _projects.where((p) => p.status == 'open').length;
    final inProgress = _projects.where((p) => p.status == 'in_progress').length;

    final totalCard = _StatCard(
      title: 'Total Projects',
      value: all.toString(), // <-- DYNAMIC
      icon: Icons.list_alt,
      gradient: AppTheme.totalStudentCardGradient,
    );
    final openCard = _StatCard(
      title: 'Open Bids projects',
      value: open.toString(), // <-- DYNAMIC
      icon: Icons.lock_open,
      gradient: AppTheme.activeStudentCardGradient,
    );
    final inProgressCard = _StatCard(
      title: 'In Progress Projects',
      value: inProgress.toString(), // <-- DYNAMIC
      icon: Icons.pending_actions,
      gradient: AppTheme.inactiveStudentCardGradient,
    );
    // ... (baaki card logic same hai)
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(child: _buildAnimatedStatCard(totalCard, 0.0)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(openCard, 0.15)),
          const SizedBox(width: 12),
          Expanded(child: _buildAnimatedStatCard(inProgressCard, 0.30)),
        ],
      ),
    );
  }
  // <-- END OF CHANGE -->

  Widget _buildProjectsList(String filter) {
    // <-- CHANGED: 'projects' list ab '_filteredProjects' se aayegi, jo StreamBuilder ne banayi hai -->
    List<Project> projects =
        _filteredProjects.where((p) {
          if (filter == 'all') return true;
          return p.status == filter;
        }).toList();
    // <-- END OF CHANGE -->

    const int fixedHeaderCount = 3;

    if (projects.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(0),
        children: [
          _buildSearchAndFilters(),
          _buildQuickStats(), // Stat cards ab bhi dikhenge, zero count ke saath
          const SizedBox(height: 16),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.work_history, size: 64, color: Colors.grey.shade400),
                const SizedBox(height: 16),
                Text(
                  'No projects found',
                  style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      itemCount: projects.length + fixedHeaderCount,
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

        final projectIndex = index - fixedHeaderCount;
        final project = projects[projectIndex];

        return AnimatedProjectCard(
          index: projectIndex,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: _buildProjectCard(project),
          ),
        );
      },
    );
  }

  // --- Other Methods ---

  Widget _buildProjectCard(Project project) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () => _showProjectDetails(project),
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
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _getCategoryGradient(project.category),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _getCategoryIcon(project.category),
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
                          project.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          project.clientName,
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _buildStatusBadge(project.status),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _buildMetric(
                    'Budget',
                    '\$${project.budget.toStringAsFixed(0)}',
                    Icons.payments,
                  ),
                  const SizedBox(width: 20),
                  _buildMetric('Category', project.category, Icons.category),
                  const Spacer(),
                  PopupMenuButton<String>(
                    onSelected: (value) => _handleProjectAction(value, project),
                    itemBuilder:
                        (context) => [
                          const PopupMenuItem(
                            value: 'view',
                            child: Text('View Details'),
                          ),
                          if (project.status == 'open')
                            const PopupMenuItem(
                              value: 'start',
                              child: Text('Mark In Progress'),
                            ),
                          if (project.status == 'in_progress')
                            const PopupMenuItem(
                              value: 'complete',
                              child: Text('Mark Completed'),
                            ),
                          if (project.status != 'cancelled')
                            const PopupMenuItem(
                              value: 'cancel',
                              child: Text('Cancel Project'),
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

  void _showAddProjectDialog() {
    // TODO: Is 'Add Project' modal ko implement karein aur Firebase mein data add karein.
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Post New Project'),
            content: const Text('Project posting form would go here.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Post Project'),
              ),
            ],
          ),
    );
  }

  void _showProjectDetails(Project project) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Viewing details for "${project.title}"')),
    );
  }

  void _handleProjectAction(String action, Project project) {
    switch (action) {
      case 'view':
        _showProjectDetails(project);
        break;
      case 'start':
        _updateProjectStatus(project, 'in_progress');
        break;
      case 'complete':
        _updateProjectStatus(project, 'completed');
        break;
      case 'cancel':
        _updateProjectStatus(project, 'cancelled');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Freelance Platform Management'),
        backgroundColor: Colors.transparent,
        elevation: 1,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Theme.of(context).primaryColor,
          labelColor: Theme.of(context).primaryColor,
          unselectedLabelColor: Colors.grey,
          tabs: const [
            Tab(text: 'All Projects'),
            Tab(text: 'Open'),
            Tab(text: 'In Progress'),
            Tab(text: 'Completed'),
          ],
        ),
      ),
      // <-- CHANGED: Body ko StreamBuilder se wrap kiya gaya hai -->
      body: StreamBuilder<QuerySnapshot>(
        stream:
            FirebaseFirestore.instance
                .collection('freelance_opportunities')
                .snapshots(),
        builder: (context, snapshot) {
          // 1. Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. Error State
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // 3. Data Processing
          if (snapshot.hasData) {
            // A. Saare projects ko Firebase se parse karein
            _projects =
                snapshot.data!.docs
                    .map((doc) => Project.fromFirestore(doc))
                    .toList();

            // B. Search aur Category filters apply karein
            final searchQuery = _searchController.text.toLowerCase();
            _filteredProjects =
                _projects.where((project) {
                  final matchesSearch =
                      project.title.toLowerCase().contains(searchQuery) ||
                      project.clientName.toLowerCase().contains(searchQuery) ||
                      project.category.toLowerCase().contains(searchQuery);

                  final matchesFilter =
                      _selectedFilter == 'All' ||
                      project.category == _selectedFilter;

                  return matchesSearch && matchesFilter;
                }).toList();
          } else {
            // Agar koi data nahi hai
            _projects = [];
            _filteredProjects = [];
          }

          // 4. Original UI (TabBarView) ko return karein.
          // Ab _buildProjectsList aur _buildQuickStats updated dynamic data istemaal karenge.
          return TabBarView(
            controller: _tabController,
            children: [
              _buildProjectsList('all'),
              _buildProjectsList('open'),
              _buildProjectsList('in_progress'),
              _buildProjectsList('completed'),
            ],
          );
        },
      ),
      // <-- END OF CHANGE -->
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddProjectDialog(),
        icon: const Icon(Icons.post_add),
        label: const Text('Post Project'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
    );
  }
}