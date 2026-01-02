// import 'package:flutter/material.dart';
// import 'dart:math';
// import 'dart:async';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // 1. Mock Job Model (Used for the original screen)
// class Job {
//   final String id;
//   final String title;
//   final String company;
//   final String companyId;
//   final String location;
//   final String type; // Full-time, Internship, etc.
//   final String level; // Senior, Mid, Entry
//   final List<String> skills;
//   final double? salary;
//   final String? salaryRange;
//   final String description;
//   final List<String> requirements;
//   final List<String> benefits;
//   final DateTime datePosted;
//   final DateTime applicationDeadline;
//   final String status; // 'active', 'draft', 'closed'
//   final int applicationsCount;
//   final bool isRemote;
//   final bool isUrgent;
//   final String category; // Engineering, Design, etc.

//   Job({
//     required this.id,
//     required this.title,
//     required this.company,
//     required this.companyId,
//     required this.location,
//     required this.type,
//     required this.level,
//     required this.skills,
//     this.salary,
//     this.salaryRange,
//     required this.description,
//     required this.requirements,
//     required this.benefits,
//     required this.datePosted,
//     required this.applicationDeadline,
//     required this.status,
//     required this.applicationsCount,
//     required this.isRemote,
//     required this.isUrgent,
//     required this.category,
//   });

//   Job copyWith({
//     String? id,
//     String? title,
//     String? company,
//     String? companyId,
//     String? location,
//     String? type,
//     String? level,
//     List<String>? skills,
//     double? salary,
//     String? salaryRange,
//     String? description,
//     List<String>? requirements,
//     List<String>? benefits,
//     DateTime? datePosted,
//     DateTime? applicationDeadline,
//     String? status,
//     int? applicationsCount,
//     bool? isRemote,
//     bool? isUrgent,
//     String? category,
//   }) {
//     return Job(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       company: company ?? this.company,
//       companyId: companyId ?? this.companyId,
//       location: location ?? this.location,
//       type: type ?? this.type,
//       level: level ?? this.level,
//       skills: skills ?? this.skills,
//       salary: salary ?? this.salary,
//       salaryRange: salaryRange ?? this.salaryRange,
//       description: description ?? this.description,
//       requirements: requirements ?? this.requirements,
//       benefits: benefits ?? this.benefits,
//       datePosted: datePosted ?? this.datePosted,
//       applicationDeadline: applicationDeadline ?? this.applicationDeadline,
//       status: status ?? this.status,
//       applicationsCount: applicationsCount ?? this.applicationsCount,
//       isRemote: isRemote ?? this.isRemote,
//       isUrgent: isUrgent ?? this.isUrgent,
//       category: category ?? this.category,
//     );
//   }
// }

// // 2. NEW Mock Hackathon Model (For requested CRUD features)
// class Hackathon {
//   final String id;
//   final String title;
//   final String theme;
//   final DateTime startDate;
//   final DateTime endDate;
//   final String status; // 'upcoming', 'ongoing', 'completed'
//   final int teamsRegistered;
//   final String prizePool;
//   final List<String> technologies;

//   Hackathon({
//     required this.id,
//     required this.title,
//     required this.theme,
//     required this.startDate,
//     required this.endDate,
//     required this.status,
//     required this.teamsRegistered,
//     required this.prizePool,
//     required this.technologies,
//   });

//   Hackathon copyWith({
//     String? id,
//     String? title,
//     String? theme,
//     DateTime? startDate,
//     DateTime? endDate,
//     String? status,
//     int? teamsRegistered,
//     String? prizePool,
//     List<String>? technologies,
//   }) {
//     return Hackathon(
//       id: id ?? this.id,
//       title: title ?? this.title,
//       theme: theme ?? this.theme,
//       startDate: startDate ?? this.startDate,
//       endDate: endDate ?? this.endDate,
//       status: status ?? this.status,
//       teamsRegistered: teamsRegistered ?? this.teamsRegistered,
//       prizePool: prizePool ?? this.prizePool,
//       technologies: technologies ?? this.technologies,
//     );
//   }
// }

// // 3. Mock AppTheme Placeholder
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple (Main)
//   static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)]; // Green (Active/Ongoing)
//   static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)]; // Orange (Draft/Upcoming)
//   static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)]; // Red (Closed/Completed)
//   static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)]; // Cyan/Blue (Info/Total)
// }

// // =======================================================
// // UTILITY WIDGETS (Shared)
// // =======================================================

// // ANIMATED CARD WRAPPER (Staggered List Entry)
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
//     final int msDelay = widget.delay.inMilliseconds * widget.index;
//     Future.delayed(Duration(milliseconds: msDelay), () {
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

// // STAT CARD (Fixed height for consistent layout)
// class StatCard extends StatelessWidget {
//   final String title;
//   final String value;
//   final IconData icon;
//   final List<Color> gradient;

//   const StatCard(this.title, this.value, this.icon, this.gradient, {super.key});

//   @override
//   Widget build(BuildContext context) {
//     // Using LayoutBuilder to determine size and ensure equal height for all cards.
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(colors: gradient),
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
//         // Use max lines or Expanded to prevent pixel overflow if text is too long,
//         // but for stat boxes, we mostly rely on a fixed height or equal expansion.
//         children: [
//           Icon(icon, color: Colors.white, size: 28),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             style: const TextStyle(
//                 color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900),
//           ),
//           Text(
//             title,
//             style: TextStyle(
//                 color: Colors.white.withOpacity(0.9),
//                 fontSize: 14,
//                 fontWeight: FontWeight.bold),
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ANIMATED WRAPPER for Quick Stats
// Widget _buildAnimatedStatCard(
//     AnimationController controller, Widget statCard, double delayFactor) {
//   final Animation<double> animation = CurvedAnimation(
//     parent: controller,
//     curve: Interval(
//       delayFactor,
//       min(1.0, delayFactor + 0.3),
//       curve: Curves.easeOutBack,
//     ),
//   );

//   return Expanded(
//     child: SizedBox(
//       // Use an explicit height or align the children inside the StatCard
//       // For Row with Expanded, the StatCard itself just needs to fill the Expanded space.
//       // The primary fix for height parity is wrapping StatCard in Expanded.
//       child: AnimatedBuilder(
//         animation: controller,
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
//     ),
//   );
// }

// // =======================================================
// // JOB MANAGEMENT SCREEN (Refactored for Scrolling Stats)
// // =======================================================

// class JobManagementScreen extends StatefulWidget {
//   const JobManagementScreen({super.key});

//   @override
//   State<JobManagementScreen> createState() => _JobManagementScreenState();
// }

// class _JobManagementScreenState extends State<JobManagementScreen>
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   final TextEditingController _searchController = TextEditingController();
//   String _selectedFilter = 'All';
//   List<Job> _jobs = [];
//   List<Job> _filteredJobs = [];

//   late AnimationController _statCardController;
//   final List<String> _jobTypes = ['Full-time', 'Part-time', 'Internship', 'Contract'];
//   final List<String> _jobLevels = ['Senior', 'Mid', 'Entry'];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _statCardController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );

//     _loadMockJobs();
//     _filterJobs();
//     _searchController.addListener(_filterJobs);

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

//   // --- Data and Filtering Logic ---

//   void _loadMockJobs() {
//     final random = Random();
//     final List<String> companies = [
//       'TechCorp Inc.',
//       'Design Studio',
//       'StartupXYZ',
//       'Fintech Global',
//       'EduFuture'
//     ];
//     final List<String> locations = [
//       'San Francisco, CA',
//       'New York, NY',
//       'Austin, TX',
//       'Remote',
//       'London, UK'
//     ];
//     final List<String> categories = [
//       'Engineering',
//       'Design',
//       'Finance',
//       'Marketing',
//       'HR'
//     ];
//     final List<String> statuses = ['active', 'draft', 'closed'];

//     // Reset jobs list to ensure only generated jobs and one set of mock jobs are present
//     _jobs = [];

//     _jobs.addAll([
//       Job(
//           id: '1',
//           title: 'Entry Finance Role',
//           company: 'Fintech Global',
//           companyId: 'comp1',
//           location: 'Remote',
//           type: 'Part-time',
//           level: 'Entry',
//           skills: ['Excel', 'Quickbooks'],
//           salaryRange: '\$20k - \$40k',
//           description: 'Remote role for finance support.',
//           requirements: [],
//           benefits: [],
//           datePosted: DateTime.now().subtract(const Duration(days: 10)),
//           applicationDeadline: DateTime.now().add(const Duration(days: 20)),
//           status: 'closed',
//           applicationsCount: 54,
//           isRemote: true,
//           isUrgent: false,
//           category: 'Finance'),
//       Job(
//           id: '2',
//           title: 'Mid HR Role',
//           company: 'Fintech Global',
//           companyId: 'comp2',
//           location: 'Remote',
//           type: 'Contract',
//           level: 'Mid',
//           skills: ['Recruitment', 'Onboarding'],
//           salaryRange: '\$53k - \$107k',
//           description: 'Mid-level HR position.',
//           requirements: [],
//           benefits: [],
//           datePosted: DateTime.now().subtract(const Duration(days: 22)),
//           applicationDeadline: DateTime.now().add(const Duration(days: 15)),
//           status: 'active',
//           applicationsCount: 39,
//           isRemote: true,
//           isUrgent: false,
//           category: 'HR'),
//       Job(
//           id: '3',
//           title: 'Mid Engineering Role',
//           company: 'EduFuture',
//           companyId: 'comp3',
//           location: 'Austin, TX',
//           type: 'Full-time',
//           level: 'Mid',
//           skills: ['Python', 'SQL', 'Cloud'],
//           salaryRange: '\$85k - \$114k',
//           description: 'Software engineering role.',
//           requirements: [],
//           benefits: [],
//           datePosted: DateTime.now().subtract(const Duration(days: 5)),
//           applicationDeadline: DateTime.now().add(const Duration(days: 25)),
//           status: 'draft',
//           applicationsCount: 12,
//           isRemote: false,
//           isUrgent: true,
//           category: 'Engineering'),
//     ]);

//     // Generate remaining jobs
//     for (int index = 4; index < 25; index++) {
//       final status = statuses[random.nextInt(statuses.length)];
//       final isRemote = random.nextBool();
//       final isUrgent = random.nextDouble() < 0.2;
//       final type = _jobTypes[random.nextInt(_jobTypes.length)];
//       final level = _jobLevels[random.nextInt(_jobLevels.length)];
//       final company = companies[random.nextInt(companies.length)];
//       final category = categories[random.nextInt(categories.length)];
//       final location =
//           isRemote ? 'Remote' : locations[random.nextInt(locations.length - 1)];

//       _jobs.add(
//         Job(
//           id: index.toString(),
//           title: '$level $category Role $index',
//           company: company,
//           companyId: 'comp$index',
//           location: location,
//           type: type,
//           level: level,
//           skills: ['Dart', 'Flutter', 'SQL', 'UI/UX', 'Cloud'],
//           salaryRange:
//               '\$${random.nextInt(80) + 50}k - \$${random.nextInt(50) + 100}k',
//           description: 'Dynamic role in a fast-paced environment.',
//           requirements: ['3+ years experience', 'Relevant degree'],
//           benefits: ['Health', '401k'],
//           datePosted:
//               DateTime.now().subtract(Duration(days: random.nextInt(30))),
//           applicationDeadline:
//               DateTime.now().add(Duration(days: random.nextInt(60))),
//           status: status,
//           applicationsCount: random.nextInt(100),
//           isRemote: isRemote,
//           isUrgent: isUrgent,
//           category: category,
//         ),
//       );
//     }

//     _filteredJobs = _jobs;
//   }

//   void _filterJobs() {
//     setState(() {
//       final searchQuery = _searchController.text.toLowerCase();

//       _filteredJobs = _jobs.where((job) {
//         final matchesSearch = job.title.toLowerCase().contains(searchQuery) ||
//             job.company.toLowerCase().contains(searchQuery) ||
//             job.skills.any((skill) => skill.toLowerCase().contains(searchQuery));

//         final matchesFilter = _selectedFilter == 'All' ||
//             job.type == _selectedFilter ||
//             job.level == _selectedFilter;

//         return matchesSearch && matchesFilter;
//       }).toList();

//       _statCardController.forward(from: 0.0);
//     });
//   }

//   void _updateJobs(Job updatedJob) {
//     setState(() {
//       final index = _jobs.indexWhere((j) => j.id == updatedJob.id);
//       if (index != -1) {
//         _jobs[index] = updatedJob;
//         _filterJobs();
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//           content: Text('${updatedJob.title} updated.'),
//           backgroundColor: AppTheme.infoGradient.first),
//     );
//   }

//   // 🌟 FIX: Updated to show a proper job creation form and add the job.
//   void _showAddJobDialog() {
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
//               const Text('Create New Job Posting',
//                   style: TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: AppTheme.primaryColor)),
//               const Divider(height: 30),
//               // Placeholder Form Fields
//               TextFormField(
//                 decoration: const InputDecoration(labelText: 'Job Title'),
//               ),
//               TextFormField(
//                 decoration: const InputDecoration(labelText: 'Company Name'),
//               ),
//               TextFormField(
//                 decoration:
//                     const InputDecoration(labelText: 'Salary Range (e.g., \$70k - \$100k)'),
//               ),
//               const SizedBox(height: 30),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   // Simulate job creation and add it as an active job
//                   final newJob = Job(
//                     id: DateTime.now().millisecondsSinceEpoch.toString(),
//                     title: 'New Custom Job Posting',
//                     company: 'Acme Corp',
//                     companyId: 'acme1',
//                     location: 'Remote',
//                     type: 'Full-time',
//                     level: 'Mid',
//                     skills: ['New', 'Dart', 'Flutter'],
//                     salaryRange: '\$70k - \$100k',
//                     description: 'A newly created job.',
//                     requirements: ['Must be awesome'],
//                     benefits: ['Free snacks'],
//                     datePosted: DateTime.now(),
//                     applicationDeadline:
//                         DateTime.now().add(const Duration(days: 30)),
//                     status: 'active', // Set to active immediately
//                     applicationsCount: 0,
//                     isRemote: true,
//                     isUrgent: false,
//                     category: 'Engineering',
//                   );

//                   setState(() {
//                     _jobs.add(newJob);
//                     _filterJobs();
//                   });
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text('${newJob.title} created successfully.'),
//                         backgroundColor: AppTheme.successGradient.first),
//                   );
//                 },
//                 icon: const Icon(Icons.check, color: Colors.white),
//                 label: const Text('Publish Job',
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

//   void _showJobDetails(Job job) {
//     // Existing detail modal implementation... (omitted for brevity)
//   }

//   void _handleJobAction(String action, Job job) {
//     switch (action) {
//       case 'edit':
//         // Simulate an edit: change title and applications count
//         final editedJob = job.copyWith(
//           title: '${job.title} (Edited)',
//           applicationsCount: job.applicationsCount + 5,
//         );
//         _updateJobs(editedJob);
//         break;
//       case 'duplicate':
//         // Simulate a duplicate: add new job as draft
//         final newJob = job.copyWith(
//           id: DateTime.now().millisecondsSinceEpoch.toString(),
//           title: 'Copy of ${job.title}',
//           status: 'draft',
//           applicationsCount: 0,
//           datePosted: DateTime.now(),
//         );
//         setState(() {
//           _jobs.add(newJob);
//           _filterJobs();
//         });
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//               content: Text('${newJob.title} duplicated as Draft.'),
//               backgroundColor: AppTheme.warningGradient.first),
//         );
//         break;
//       case 'delete':
//         // Deleting logic... (omitted for brevity)
//         break;
//     }
//   }

//   Widget _buildQuickStats() {
//     final currentStatusFilter = [
//       'all',
//       'active',
//       'draft',
//       'closed'
//     ][_tabController.index];

//     final currentList = _jobs.where((j) {
//       if (currentStatusFilter == 'all') return true;
//       return j.status == currentStatusFilter;
//     }).toList();

//     final total = currentList.length.toString();
//     final active =
//         currentList.where((j) => j.status == 'active').length.toString();
//     final totalApplications =
//         currentList.fold(0, (sum, job) => sum + job.applicationsCount).toString();

//     // FIX: Using StatCard directly
//     final totalCard =
//         StatCard('Jobs in View', total, Icons.work, AppTheme.primaryGradient);
//     final activeCard = StatCard(
//         'Active Jobs', active, Icons.trending_up, AppTheme.successGradient);
//     final applicationsCard = StatCard('Total Applications', totalApplications,
//         Icons.people, AppTheme.infoGradient);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // FIX: Ensure equal height by using Expanded and a common wrapper function
//           _buildAnimatedStatCard(_statCardController, totalCard, 0.0),
//           const SizedBox(width: 12),
//           _buildAnimatedStatCard(_statCardController, activeCard, 0.1),
//           const SizedBox(width: 12),
//           _buildAnimatedStatCard(_statCardController, applicationsCard, 0.2),
//         ],
//       ),
//     );
//   }

//   Widget _buildSearchAndFilters() {
//     final List<String> availableFilters = [
//       'All',
//       ..._jobTypes,
//       ..._jobLevels
//     ];

//     return Container(
//       color: Theme.of(context).scaffoldBackgroundColor,
//       padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       child: Column(
//         children: [
//           // FIX: Ensuring sufficient padding and background to prevent overlap
//           // The search bar itself looks fine, the overlap issue was likely in the card list below it.
//           TextField(
//             controller: _searchController,
//             onChanged: (_) => _filterJobs(),
//             decoration: InputDecoration(
//               hintText: 'Search jobs, companies, skills...',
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
//                         _filterJobs();
//                       });
//                     },
//                     backgroundColor: Colors.white,
//                     selectedColor: AppTheme.primaryColor.withOpacity(0.2),
//                     checkmarkColor: AppTheme.primaryColor,
//                     labelStyle: TextStyle(
//                         color: isSelected
//                             ? AppTheme.primaryColor
//                             : Colors.grey.shade700),
//                     shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(20),
//                         side: BorderSide(
//                             color: isSelected
//                                 ? AppTheme.primaryColor
//                                 : Colors.grey.shade300)),
//                   ),
//                 );
//               }).toList(),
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
//       case 'draft':
//         return Colors.orange.shade600;
//       case 'closed':
//         return Colors.red.shade600;
//       default:
//         return Colors.grey;
//     }
//   }

//   Widget _buildJobCard(Job job, int index) {
//     final statusColor = _getStatusColor(job.status);

//     return AnimatedEntryCard(
//       index: index,
//       child: Card(
//         elevation: 8,
//         // FIX: Improve shadow for better card distinction
//         shadowColor: AppTheme.primaryColor.withOpacity(0.15),
//         margin: const EdgeInsets.only(bottom: 16),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: Colors.grey.shade100, width: 1.5),
//         ),
//         child: InkWell(
//           onTap: () => _showJobDetails(job),
//           borderRadius: BorderRadius.circular(16),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Row: Title, Company, Urgent/Menu
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Container(
//                       width: 50,
//                       height: 50,
//                       decoration: BoxDecoration(
//                         gradient:
//                             LinearGradient(colors: AppTheme.primaryGradient),
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: const Icon(Icons.work, color: Colors.white, size: 24),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(job.title,
//                               style: const TextStyle(
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.bold,
//                                   color: AppTheme.primaryColor)),
//                           Text(job.company,
//                               style: TextStyle(
//                                   color: Colors.grey.shade600, fontSize: 14)),
//                         ],
//                       ),
//                     ),

//                     // Urgent Badge & Menu
//                     if (job.isUrgent)
//                       Padding(
//                         padding: const EdgeInsets.only(right: 8.0),
//                         child: Container(
//                           padding: const EdgeInsets.symmetric(
//                               horizontal: 8, vertical: 4),
//                           decoration: BoxDecoration(
//                               color: Colors.red.shade100,
//                               borderRadius: BorderRadius.circular(8)),
//                           child: Text('URGENT',
//                               style: TextStyle(
//                                   color: Colors.red.shade700,
//                                   fontSize: 10,
//                                   fontWeight: FontWeight.bold)),
//                         ),
//                       ),
//                     PopupMenuButton<String>(
//                       onSelected: (value) => _handleJobAction(value, job),
//                       itemBuilder: (context) => [
//                         const PopupMenuItem(value: 'edit', child: Text('Edit Job')),
//                         const PopupMenuItem(
//                             value: 'duplicate', child: Text('Duplicate to Draft')),
//                         const PopupMenuItem(
//                             value: 'delete',
//                             child:
//                                 Text('Delete Job', style: TextStyle(color: Colors.red))),
//                       ],
//                     ),
//                   ],
//                 ),

//                 const Divider(height: 20),

//                 // Middle Row: Status, Type, Level, Salary (potential pixel overflow fix)
//                 Row(
//                   // Using MainAxisAlignment.start or SpaceBetween combined with Expanded/Wrap is key to prevent overflow
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                           color: statusColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8)),
//                       child: Text(job.status.toUpperCase(),
//                           style: TextStyle(
//                               color: statusColor,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     // FIX: Add Spacer for better distribution and safety
//                     const Spacer(),
//                     _buildInfoChip(Icons.schedule, job.type),
//                     const SizedBox(width: 8),
//                     _buildInfoChip(Icons.trending_up, job.level),
//                     const SizedBox(width: 8),
//                     Text(
//                       job.salaryRange ?? 'Undisclosed',
//                       style: const TextStyle(
//                           color: AppTheme.primaryColor,
//                           fontWeight: FontWeight.bold),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 12),

//                 // Bottom Row: Location/Remote, Applications, Posted Date
//                 Row(
//                   children: [
//                     _buildInfoChip(
//                         job.isRemote ? Icons.laptop_mac : Icons.location_on,
//                         job.location),
//                     const SizedBox(width: 16),
//                     Icon(Icons.people, size: 16, color: Colors.grey.shade600),
//                     const SizedBox(width: 4),
//                     Text('${job.applicationsCount} applications',
//                         style: TextStyle(
//                             color: Colors.grey.shade600, fontSize: 14)),
//                     const Spacer(),
//                     Text(_getTimeAgo(job.datePosted),
//                         style:
//                             TextStyle(color: Colors.grey.shade500, fontSize: 12)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildJobsList(String filter) {
//     List<Job> jobs = _filteredJobs;
//     if (filter != 'all') {
//       jobs = jobs.where((job) => job.status == filter).toList();
//     }

//     if (jobs.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.work_off, size: 64, color: Colors.grey.shade400),
//             const SizedBox(height: 16),
//             Text('No jobs found',
//                 style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
//             const SizedBox(height: 8),
//             Text('Try adjusting your search or filters',
//                 style: TextStyle(color: Colors.grey.shade500)),
//           ],
//         ),
//       );
//     }

//     // Listviews inside NestedScrollView should use scroll: true or be simple ListViews.
//     return ListView.builder(
//       padding: const EdgeInsets.only(
//           top: 0, bottom: 80), // Added bottom padding for FAB clearance
//       itemCount: jobs.length,
//       itemBuilder: (context, index) {
//         final job = jobs[index];
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: _buildJobCard(job, index),
//         );
//       },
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
//             // FIX: Wrap text in Flexible/Expanded to prevent overflow
//             child: Text(
//               text,
//               style: TextStyle(
//                   color: AppTheme.primaryColor,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   String _getTimeAgo(DateTime dateTime) {
//     final difference = DateTime.now().difference(dateTime);
//     if (difference.inDays > 0) {
//       return '${difference.inDays}d ago';
//     } else if (difference.inHours > 0) {
//       return '${difference.inHours}h ago';
//     } else {
//       return '${difference.inMinutes}m ago';
//     }
//   }

//   // 🌟 FIX: Refactored to use NestedScrollView for scrolling stats
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddJobDialog(),
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text('Add Job', style: TextStyle(color: Colors.white)),
//         backgroundColor: AppTheme.primaryColor,
//       ),

//       // 🌟 Refactored to use NestedScrollView for scrolling header content
//       body: NestedScrollView(
//         headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
//           return <Widget>[
//             SliverAppBar(
//               title: const Text('Job Management'),
//               pinned: true, // Keep the AppBar pinned
//               floating: true, // Allow AppBar to reappear quickly
//               snap: true,
//               forceElevated: innerBoxIsScrolled,
//               backgroundColor: Colors.white,
//               foregroundColor: AppTheme.primaryColor,
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     Navigator.of(context).push(
//                         MaterialPageRoute(builder: (_) => const AdminHackathonScreen())); // Navigate to the Hackathon screen
//                   },
//                   child: const Text('Switch to Hackathons'),
//                 ),
//               ],
//               bottom: TabBar(
//                 controller: _tabController,
//                 indicatorColor: Theme.of(context).primaryColor,
//                 labelColor: Theme.of(context).primaryColor,
//                 unselectedLabelColor: Colors.grey,
//                 tabs: const [
//                   Tab(text: 'All Jobs'),
//                   Tab(text: 'Active'),
//                   Tab(text: 'Draft'),
//                   Tab(text: 'Closed'),
//                 ],
//               ),
//             ),

//             // 🌟 Sizing the content that should scroll (Search & Stats)
//             SliverList(
//               delegate: SliverChildListDelegate([
//                 // Global Search & Filter Chips (Now scrolls with content)
//                 _buildSearchAndFilters(),
//                 // Animated Quick Stats (Now scrolls with content)
//                 _buildQuickStats(),
//                 const Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 16.0),
//                   child: Divider(height: 1, thickness: 1),
//                 ),
//               ]),
//             ),
//           ];
//         },

//         // 🌟 TabBarView as the inner scrollable body
//         body: TabBarView(
//           controller: _tabController,
//           children: [
//             _buildJobsList('all'),
//             _buildJobsList('active'),
//             _buildJobsList('draft'),
//             _buildJobsList('closed'),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =======================================================
// // HACKATHON MANAGEMENT SCREEN (RENAMED to avoid conflict)
// // =======================================================

// class AdminHackathonScreen extends StatefulWidget { // RENAMED CLASS
//   const AdminHackathonScreen({super.key});

//   @override
//   State<AdminHackathonScreen> createState() =>
//       _AdminHackathonScreenState(); // RENAMED STATE
// }

// class _AdminHackathonScreenState extends State<AdminHackathonScreen> // RENAMED STATE
//     with TickerProviderStateMixin {
//   late TabController _tabController;
//   late AnimationController _statCardController;

//   List<Hackathon> _hackathons = [];

//   @override
//   void initState() {
//     super.initState();
//     _tabController = TabController(length: 4, vsync: this);
//     _statCardController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 700),
//     );
//     _loadMockHackathons();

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
//     _statCardController.dispose();
//     super.dispose();
//   }

//   void _loadMockHackathons() {
//     final random = Random();
//     final List<String> themes = [
//       'AI Innovation',
//       'Sustainable Tech',
//       'Fintech Future',
//       'Mobile Development'
//     ];
//     final List<String> statuses = ['upcoming', 'ongoing', 'completed', 'draft'];

//     _hackathons = List.generate(15, (index) {
//       final status = statuses[random.nextInt(statuses.length)];
//       final theme = themes[random.nextInt(themes.length)];
//       final teams = random.nextInt(50) + 10;
//       final prize = '\$${(random.nextInt(50) + 10) * 1000}';

//       return Hackathon(
//         id: (index + 1).toString(),
//         title: '$theme Hackathon ${index + 1}',
//         theme: theme,
//         startDate: DateTime.now().add(Duration(days: index * 5)),
//         endDate: DateTime.now().add(Duration(days: index * 5 + 3)),
//         status: status,
//         teamsRegistered: teams,
//         prizePool: prize,
//         technologies: ['Flutter', 'Python', 'AI/ML', 'Cloud'],
//       );
//     });

//     // Add distinct example cards
//     _hackathons.insert(
//         0,
//         Hackathon(
//           id: 'A',
//           title: 'AI Innovation Hackathon 10',
//           theme: 'Artificial Intelligence',
//           startDate: DateTime.now().add(const Duration(days: 10)),
//           endDate: DateTime.now().add(const Duration(days: 13)),
//           status: 'upcoming',
//           teamsRegistered: 120,
//           prizePool: '\$50,000',
//           technologies: ['TensorFlow', 'Dart', 'GPT'],
//         ));
//     _hackathons.insert(
//         1,
//         Hackathon(
//           id: 'B',
//           title: 'Sustainable Tech Hackathon',
//           theme: 'Green Energy',
//           startDate: DateTime.now().subtract(const Duration(days: 2)),
//           endDate: DateTime.now().add(const Duration(days: 1)),
//           status: 'ongoing',
//           teamsRegistered: 75,
//           prizePool: '\$20,000',
//           technologies: ['IoT', 'Cloud', 'Data Science'],
//         ));
//     setState(() {});
//   }

//   void _updateHackathon(Hackathon updatedHackathon) {
//     setState(() {
//       final index = _hackathons.indexWhere((h) => h.id == updatedHackathon.id);
//       if (index != -1) {
//         _hackathons[index] = updatedHackathon;
//       }
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//           content: Text('${updatedHackathon.title} updated!'),
//           backgroundColor: AppTheme.successGradient.first),
//     );
//   }

//   // --- CRUD Operations ---

//   void _showAddHackathonDialog({Hackathon? hackathon}) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       // FIX: DraggableScrollableSheet for dismiss on side click and flexible height
//       builder: (context) => DraggableScrollableSheet(
//         initialChildSize: 0.8,
//         minChildSize: 0.5,
//         maxChildSize: 0.95,
//         expand: false, // Ensure it doesn't take up the full screen height
//         builder: (_, scrollController) => Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             borderRadius:
//                 const BorderRadius.vertical(top: Radius.circular(25)),
//           ),
//           padding: const EdgeInsets.all(25),
//           child: ListView(
//             controller: scrollController,
//             children: [
//               Text(hackathon == null ? 'Create New Hackathon' : 'Edit Hackathon',
//                   style: const TextStyle(
//                       fontSize: 24,
//                       fontWeight: FontWeight.bold,
//                       color: AppTheme.primaryColor)),
//               const Divider(height: 30),
//               // Simplified Mock Form fields
//               TextFormField(
//                 initialValue: hackathon?.title ?? '',
//                 decoration: const InputDecoration(labelText: 'Title'),
//               ),
//               TextFormField(
//                 initialValue: hackathon?.prizePool ?? '\$10,000',
//                 decoration: const InputDecoration(labelText: 'Prize Pool'),
//               ),
//               const SizedBox(height: 30),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   // Simulate save logic
//                   final newHackathon = hackathon?.copyWith(
//                         title: hackathon.title.contains('(Edited)')
//                             ? hackathon.title
//                             : '${hackathon.title} (Edited)',
//                       ) ??
//                       Hackathon(
//                         id: DateTime.now().millisecondsSinceEpoch.toString(),
//                         title: 'New Draft Hackathon',
//                         theme: 'Draft',
//                         startDate: DateTime.now(),
//                         endDate: DateTime.now().add(const Duration(days: 3)),
//                         status: 'draft',
//                         teamsRegistered: 0,
//                         prizePool: '\$0',
//                         technologies: [],
//                       );

//                   if (hackathon == null) {
//                     setState(() => _hackathons.add(newHackathon));
//                   } else {
//                     _updateHackathon(newHackathon);
//                   }
//                   Navigator.pop(context);
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                         content: Text('${newHackathon.title} updated!'),
//                         backgroundColor: AppTheme.successGradient.first),
//                   );
//                 },
//                 icon: Icon(hackathon == null ? Icons.add : Icons.save,
//                     color: Colors.white),
//                 label: Text(
//                     hackathon == null ? 'Create Hackathon' : 'Save Changes',
//                     style: const TextStyle(color: Colors.white)),
//                 style: ElevatedButton.styleFrom(
//                     backgroundColor: AppTheme.successGradient.first),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   void _handleHackathonAction(String action, Hackathon hackathon) {
//     switch (action) {
//       case 'edit':
//         _showAddHackathonDialog(hackathon: hackathon);
//         break;
//       case 'delete':
//         _showDeleteConfirmation(hackathon);
//         break;
//     }
//   }

//   void _showDeleteConfirmation(Hackathon hackathon) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Hackathon'),
//         content: Text('Are you sure you want to delete "${hackathon.title}"?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               setState(() => _hackathons.removeWhere((h) => h.id == hackathon.id));
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(
//                     content: Text('Hackathon deleted successfully'),
//                     backgroundColor: Colors.red),
//               );
//             },
//             style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red, foregroundColor: Colors.white),
//             child: const Text('Delete'),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildQuickStats() {
//     final currentStatusFilter = [
//       'all',
//       'upcoming',
//       'ongoing',
//       'completed'
//     ][_tabController.index];

//     final currentList = _hackathons.where((h) {
//       if (currentStatusFilter == 'all') return true;
//       return h.status == currentStatusFilter;
//     }).toList();

//     final total = currentList.length.toString();
//     final upcoming =
//         currentList.where((h) => h.status == 'upcoming').length.toString();
//     final totalTeams =
//         currentList.fold(0, (sum, h) => sum + h.teamsRegistered).toString();

//     // FIX: Using StatCard directly
//     final totalCard = StatCard(
//         'Events in View', total, Icons.emoji_events, AppTheme.primaryGradient);
//     final upcomingCard = StatCard('Upcoming Events', upcoming,
//         Icons.calendar_today, AppTheme.warningGradient);
//     final teamsCard = StatCard(
//         'Total Teams', totalTeams, Icons.group, AppTheme.infoGradient);

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           // FIX: Ensure equal height by using Expanded
//           _buildAnimatedStatCard(_statCardController, totalCard, 0.0),
//           const SizedBox(width: 12),
//           _buildAnimatedStatCard(_statCardController, upcomingCard, 0.1),
//           const SizedBox(width: 12),
//           _buildAnimatedStatCard(_statCardController, teamsCard, 0.2),
//         ],
//       ),
//     );
//   }

//   Color _getStatusColor(String status) {
//     switch (status) {
//       case 'upcoming':
//         return Colors.blue.shade600;
//       case 'ongoing':
//         return Colors.green.shade600;
//       case 'completed':
//         return Colors.red.shade600;
//       default:
//         return Colors.grey;
//     }
//   }

//   Widget _buildHackathonCard(Hackathon hackathon, int index) {
//     final statusColor = _getStatusColor(hackathon.status);

//     // FIX: Using AnimatedEntryCard to make the boxes move along the list entry
//     return AnimatedEntryCard(
//       index: index,
//       child: Card(
//         elevation: 8,
//         shadowColor: AppTheme.primaryColor.withOpacity(0.15),
//         margin: const EdgeInsets.only(bottom: 16),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16),
//           side: BorderSide(color: Colors.grey.shade100, width: 1.5),
//         ),
//         child: InkWell(
//           onTap: () =>
//               _showAddHackathonDialog(hackathon: hackathon), // Tap to open edit/details
//           borderRadius: BorderRadius.circular(16),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Top Row: Title, Status, Menu
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: Text(hackathon.title,
//                           style: const TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.bold,
//                               color: AppTheme.primaryColor)),
//                     ),
//                     Container(
//                       padding: const EdgeInsets.symmetric(
//                           horizontal: 8, vertical: 4),
//                       decoration: BoxDecoration(
//                           color: statusColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(8)),
//                       child: Text(hackathon.status.toUpperCase(),
//                           style: TextStyle(
//                               color: statusColor,
//                               fontSize: 12,
//                               fontWeight: FontWeight.bold)),
//                     ),
//                     PopupMenuButton<String>(
//                       onSelected: (value) =>
//                           _handleHackathonAction(value, hackathon),
//                       itemBuilder: (context) => [
//                         const PopupMenuItem(
//                             value: 'edit', child: Text('Edit/View Details')),
//                         const PopupMenuItem(
//                             value: 'delete',
//                             child: Text('Delete Hackathon',
//                                 style: TextStyle(color: Colors.red))),
//                       ],
//                     ),
//                   ],
//                 ),

//                 const Divider(height: 20),

//                 // Middle Row: Theme, Prize Pool
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     _buildInfoChip(Icons.lightbulb_outline, hackathon.theme),
//                     _buildInfoChip(
//                         Icons.monetization_on, 'Prize: ${hackathon.prizePool}'),
//                   ],
//                 ),

//                 const SizedBox(height: 12),

//                 // Bottom Row: Dates, Teams Registered
//                 Row(
//                   children: [
//                     Icon(Icons.date_range,
//                         size: 16, color: Colors.grey.shade600),
//                     const SizedBox(width: 4),
//                     Text(_formatDate(hackathon.startDate),
//                         style: TextStyle(
//                             color: Colors.grey.shade600, fontSize: 14)),
//                     const Spacer(),
//                     Icon(Icons.group, size: 16, color: AppTheme.primaryColor),
//                     const SizedBox(width: 4),
//                     Text('${hackathon.teamsRegistered} teams',
//                         style: const TextStyle(
//                             color: AppTheme.primaryColor,
//                             fontWeight: FontWeight.bold)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   String _formatDate(DateTime date) {
//     return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}';
//   }

//   Widget _buildJobsList(String filter) {
//     List<Hackathon> list = _hackathons;
//     if (filter != 'all') {
//       list = list.where((h) => h.status == filter).toList();
//     }

//     if (list.isEmpty) {
//       return Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(Icons.cancel, size: 64, color: Colors.grey.shade400),
//             const SizedBox(height: 16),
//             Text('No hackathons found',
//                 style: TextStyle(fontSize: 18, color: Colors.grey.shade600)),
//           ],
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.only(top: 0, bottom: 80),
//       itemCount: list.length,
//       itemBuilder: (context, index) {
//         final hackathon = list[index];
//         return Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16.0),
//           child: _buildHackathonCard(hackathon, index),
//         );
//       },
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
//                   color: AppTheme.primaryColor,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500),
//               overflow: TextOverflow.ellipsis,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F7F7),
//       appBar: AppBar(
//         title: const Text('Hackathon Management'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         backgroundColor: Colors.white,
//         elevation: 1,
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Theme.of(context).primaryColor,
//           labelColor: Theme.of(context).primaryColor,
//           unselectedLabelColor: Colors.grey,
//           tabs: const [
//             Tab(text: 'All Events'),
//             Tab(text: 'Upcoming'),
//             Tab(text: 'Ongoing'),
//             Tab(text: 'Completed'),
//           ],
//         ),
//       ),
//       body: Column(
//         children: [
//           // Search and Filters (Simplified for Hackathons)
//           Container(
//             color: Theme.of(context).scaffoldBackgroundColor,
//             padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
//             child: const TextField(
//               decoration: InputDecoration(
//                 hintText: 'Search hackathons or themes...',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(
//                     borderRadius: BorderRadius.all(Radius.circular(12)),
//                     borderSide: BorderSide.none),
//                 filled: true,
//                 fillColor: Colors.white,
//               ),
//             ),
//           ),
//           // Animated Quick Stats
//           _buildQuickStats(),
//           const Padding(
//             padding: EdgeInsets.symmetric(horizontal: 16.0),
//             child: Divider(height: 1, thickness: 1),
//           ),
//           Expanded(
//             child: TabBarView(
//               controller: _tabController,
//               children: [
//                 _buildJobsList('all'),
//                 _buildJobsList('upcoming'),
//                 _buildJobsList('ongoing'),
//                 _buildJobsList('completed'),
//               ],
//             ),
//           ),
//         ],
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _showAddHackathonDialog(),
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text('Add Hackathon', style: TextStyle(color: Colors.white)),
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
//       title: 'Job Management App',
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
//       // Start on the original Job screen but allow navigating to the new Hackathon screen
//       home: const JobManagementScreen(),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dart:math';
import 'dart:async';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

// =======================================================
// MODELS & THEME
// =======================================================

// 1. Job Model (Updated for Firestore)
class Job {
  final String id;
  final String title;
  final String company;
  final String companyId;
  final String location;
  final String type; // Full-time, Internship, etc.
  final String level; // Senior, Mid, Entry
  final List<String> skills;
  final double? salary;
  final String? salaryRange;
  final String description;
  final List<String> requirements;
  final List<String> benefits;
  final DateTime datePosted;
  final DateTime applicationDeadline;
  final String status; // 'active', 'draft', 'closed'
  final int
  applicationsCount; // Estimated count, overwritten by service if live
  final bool isRemote;
  final bool isUrgent;
  final String category; // Engineering, Design, etc.

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.companyId,
    required this.location,
    required this.type,
    required this.level,
    required this.skills,
    this.salary,
    this.salaryRange,
    required this.description,
    required this.requirements,
    required this.benefits,
    required this.datePosted,
    required this.applicationDeadline,
    required this.status,
    required this.applicationsCount,
    required this.isRemote,
    required this.isUrgent,
    required this.category,
  });

  // Factory constructor for Firestore conversion
  factory Job.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data()!;
    final Timestamp datePostedTimestamp =
        data['datePosted'] is Timestamp ? data['datePosted'] : Timestamp.now();
    final Timestamp deadlineTimestamp =
        data['applicationDeadline'] is Timestamp
            ? data['applicationDeadline']
            : Timestamp.now();

    return Job(
      id: doc.id,
      title: data['title'] ?? 'Untitled Job',
      company: data['company'] ?? 'Unknown Company',
      companyId: data['companyId'] ?? 'unknown-id',
      location: data['location'] ?? 'Remote',
      type: data['type'] ?? 'Full-time',
      level: data['level'] ?? 'Entry',
      skills:
          List<String>.from(data['skills'] ?? []).whereType<String>().toList(),
      salary: (data['salary'] as num?)?.toDouble(),
      salaryRange: data['salaryRange'] ?? 'Undisclosed',
      description: data['description'] ?? 'No description provided.',
      requirements:
          List<String>.from(
            data['requirements'] ?? [],
          ).whereType<String>().toList(),
      benefits:
          List<String>.from(
            data['benefits'] ?? [],
          ).whereType<String>().toList(),
      datePosted: datePostedTimestamp.toDate(),
      applicationDeadline: deadlineTimestamp.toDate(),
      status: data['status'] ?? 'draft',
      applicationsCount:
          (data['applicationsCount'] as num?)?.toInt() ?? 0, // Cache count
      isRemote: data['isRemote'] ?? false,
      isUrgent: data['isUrgent'] ?? false,
      category: data['category'] ?? 'General',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'company': company,
      'companyId': companyId,
      'location': location,
      'type': type,
      'level': level,
      'skills': skills,
      'salary': salary,
      'salaryRange': salaryRange,
      'description': description,
      'requirements': requirements,
      'benefits': benefits,
      'datePosted': Timestamp.fromDate(datePosted),
      'applicationDeadline': Timestamp.fromDate(applicationDeadline),
      'status': status,
      'applicationsCount': applicationsCount,
      'isRemote': isRemote,
      'isUrgent': isUrgent,
      'category': category,
    };
  }

  Job copyWith({
    String? id,
    String? title,
    String? company,
    String? companyId,
    String? location,
    String? type,
    String? level,
    List<String>? skills,
    double? salary,
    String? salaryRange,
    String? description,
    List<String>? requirements,
    List<String>? benefits,
    DateTime? datePosted,
    DateTime? applicationDeadline,
    String? status,
    int? applicationsCount,
    bool? isRemote,
    bool? isUrgent,
    String? category,
  }) {
    return Job(
      id: id ?? this.id,
      title: title ?? this.title,
      company: company ?? this.company,
      companyId: companyId ?? this.companyId,
      location: location ?? this.location,
      type: type ?? this.type,
      level: level ?? this.level,
      skills: skills ?? this.skills,
      salary: salary ?? this.salary,
      salaryRange: salaryRange ?? this.salaryRange,
      description: description ?? this.description,
      requirements: requirements ?? this.requirements,
      benefits: benefits ?? this.benefits,
      datePosted: datePosted ?? this.datePosted,
      applicationDeadline: applicationDeadline ?? this.applicationDeadline,
      status: status ?? this.status,
      applicationsCount: applicationsCount ?? this.applicationsCount,
      isRemote: isRemote ?? this.isRemote,
      isUrgent: isUrgent ?? this.isUrgent,
      category: category ?? this.category,
    );
  }
}

// 2. Mock AppTheme Placeholder
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ]; // Blue/Purple (Main)
  static const successGradient = [
    Color(0xFF10B981),
    Color(0xFF06D6A0),
  ]; // Green (Active/Ongoing)
  static const warningGradient = [
    Color(0xFFF59E0B),
    Color(0xFFF97316),
  ]; // Orange (Draft/Upcoming)
  static const errorGradient = [
    Color(0xFFEF4444),
    Color(0xFFF97316),
  ]; // Red (Closed/Completed)
  static const infoGradient = [
    Color(0xFF3B82F6),
    Color(0xFF06B6D4),
  ]; // Cyan/Blue (Info/Total)
}

// =======================================================
// FIREBASE SERVICE LAYER
// =======================================================

class JobService {
  final CollectionReference<Map<String, dynamic>> _jobsCollection =
      FirebaseFirestore.instance.collection('jobs');
  final CollectionReference<Map<String, dynamic>> _applicationsCollection =
      FirebaseFirestore.instance.collection('job_applications');

  // 1. Fetches all jobs in real-time (Stream used for continuous updates)
  Stream<List<Job>> get allJobsStream {
    return _jobsCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Job.fromFirestore(doc)).toList();
    });
  }

  // 2. Fetches the total count of all applications (global stat card)
  Stream<int> get totalApplicationsStream {
    return _applicationsCollection.snapshots().map((snapshot) => snapshot.size);
  }

  // 3. Fetches the exact application count for a single job
  Future<int> getJobApplicationsCount(String jobId) async {
    if (jobId.isEmpty) return 0;

    final query = _applicationsCollection.where('jobId', isEqualTo: jobId);

    // Uses efficient count aggregation (requires Firebase 8.x+)
    final aggregateQuery = await query.count().get(
      source: AggregateSource.server,
    );
    return aggregateQuery.count?.toInt() ?? 0;
  }

  Future<void> addJob(Job job) async {
    await _jobsCollection.add(job.toMap());
  }

  Future<void> updateJob(Job job) async {
    if (job.id.isNotEmpty) {
      await _jobsCollection
          .doc(job.id)
          .set(job.toMap(), SetOptions(merge: true));
    } else {
      await addJob(job);
    }
  }

  Future<void> deleteJob(String id) async {
    await _jobsCollection.doc(id).delete();
  }
}

final JobService jobService = JobService();

// =======================================================
// UTILITY WIDGETS (Shared)
// =======================================================

// ANIMATED CARD WRAPPER (Staggered List Entry)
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
    final int msDelay = widget.delay.inMilliseconds * widget.index;
    Future.delayed(Duration(milliseconds: msDelay), () {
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
            // Slide up from 50 pixels below
            offset: Offset(0, 50 * (1 - _animation.value)),
            child: child,
          ),
        );
      },
    );
  }
}

// STAT CARD (Fixed height for consistent layout)
class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final List<Color> gradient;

  const StatCard(this.title, this.value, this.icon, this.gradient, {super.key});

  @override
  Widget build(BuildContext context) {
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
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

// ANIMATED WRAPPER for Quick Stats (Shared Logic)
Widget _buildAnimatedStatCard(
  AnimationController controller,
  Widget statCard,
  double delayFactor,
) {
  final Animation<double> animation = CurvedAnimation(
    parent: controller,
    curve: Interval(
      delayFactor,
      min(1.0, delayFactor + 0.3),
      curve: Curves.easeOutBack,
    ),
  );

  return Expanded(
    child: SizedBox(
      child: AnimatedBuilder(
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
      ),
    ),
  );
}

// =======================================================
// JOB MANAGEMENT SCREEN (JobManagementScreen)
// =======================================================

class JobManagementScreen extends StatefulWidget {
  const JobManagementScreen({super.key});

  @override
  State<JobManagementScreen> createState() => _JobManagementScreenState();
}

class _JobManagementScreenState extends State<JobManagementScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  String _selectedFilter = 'All';
  List<Job> _jobs = [];
  List<Job> _filteredJobs = [];

  late AnimationController _statCardController;
  final List<String> _jobTypes = [
    'Full-time',
    'Part-time',
    'Internship',
    'Contract',
  ];
  final List<String> _jobLevels = ['Senior', 'Mid', 'Entry'];

  late StreamSubscription<List<Job>> _jobSubscription;

  // Mock data lists kept for filtering dropdown values only
  final List<String> _mockCompanies = [
    'TechCorp Inc.',
    'Design Studio',
    'StartupXYZ',
  ];
  final List<String> _mockCategories = ['Engineering', 'Design', 'Finance'];

  // Key to force the SliverList to rebuild on manual refresh
  Key _listKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _statCardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    // 1. Subscribe to the real Firestore stream
    _jobSubscription = jobService.allJobsStream.listen((newJobs) {
      // Data is already parsed into Job objects
      _jobs = newJobs;
      _filterJobs();
    });

    _searchController.addListener(_filterJobs);

    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _filterJobs(); // Re-filter on tab change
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
    _jobSubscription
        .cancel(); // Cancel subscription to prevent memory leaks/errors
    super.dispose();
  }

  // --- Data and Filtering Logic ---

  // 🔥 CORE FIX: Manual refresh function (Used by the RefreshIndicator)
  Future<void> _onPullToRefresh() async {
    // 1. Get the latest data list (forcing a network fetch)
    // The .first getter waits for the first emission, which triggers a data fetch/refresh.
    final List<Job> latestJobs = await jobService.allJobsStream.first;

    // 2. Reset filters/search state (optional but good for refresh)
    _searchController.clear();
    _selectedFilter = 'All';

    // 3. Update the state and force UI refresh
    if (!mounted) return;
    setState(() {
      _jobs = latestJobs;
      _listKey =
          UniqueKey(); // Force list rebuild to re-run animations if needed
      _filterJobs();
      _statCardController.forward(from: 0.0);
    });
  }

  void _filterJobs() {
    setState(() {
      final searchQuery = _searchController.text.toLowerCase();

      // Filter the live data stream result (_jobs)
      _filteredJobs =
          _jobs.where((job) {
            final matchesSearch =
                job.title.toLowerCase().contains(searchQuery) ||
                job.company.toLowerCase().contains(searchQuery) ||
                job.skills.any(
                  (skill) => skill.toLowerCase().contains(searchQuery),
                );

            final matchesFilter =
                _selectedFilter == 'All' ||
                job.type == _selectedFilter ||
                job.level == _selectedFilter;

            return matchesSearch && matchesFilter;
          }).toList();

      _statCardController.forward(from: 0.0);
    });
  }

  void _showJobApplications(Job job) async {
    // Call the real Firestore aggregation query
    final actualCount = await jobService.getJobApplicationsCount(job.id);

    if (!mounted) return;

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('${job.title} Applications'),
            content: Text('$actualCount applications received.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showAddJobDialog({Job? jobToEdit}) {
    // Simplified placeholder form, but saves to Firestore
    final bool isEditing = jobToEdit != null;
    final TextEditingController titleController = TextEditingController(
      text: jobToEdit?.title ?? '',
    );
    final TextEditingController companyController = TextEditingController(
      text: jobToEdit?.company ?? '',
    );
    String currentStatus = jobToEdit?.status ?? 'draft';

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
                  builder: (context, setInnerState) {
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
                          Text(
                            isEditing
                                ? 'Edit Job Posting'
                                : 'Create New Job Posting',
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          const Divider(height: 30),
                          TextField(
                            controller: titleController,
                            decoration: const InputDecoration(
                              labelText: 'Job Title',
                            ),
                          ),
                          TextField(
                            controller: companyController,
                            decoration: const InputDecoration(
                              labelText: 'Company Name',
                            ),
                          ),
                          // Simple Status Dropdown
                          DropdownButtonFormField<String>(
                            value: currentStatus,
                            items:
                                const ['active', 'draft', 'closed']
                                    .map(
                                      (s) => DropdownMenuItem(
                                        value: s,
                                        child: Text(s.toUpperCase()),
                                      ),
                                    )
                                    .toList(),
                            onChanged: (value) {
                              if (value != null) {
                                setInnerState(() => currentStatus = value);
                              }
                            },
                          ),
                          const SizedBox(height: 30),
                          ElevatedButton.icon(
                            onPressed: () async {
                              final jobData = (isEditing
                                      ? jobToEdit!
                                      : Job(
                                        id: '',
                                        title: '',
                                        company: '',
                                        companyId: '',
                                        location: '',
                                        type: 'Full-time',
                                        level: 'Mid',
                                        skills: [],
                                        description: '',
                                        requirements: [],
                                        benefits: [],
                                        datePosted: DateTime.now(),
                                        applicationDeadline: DateTime.now().add(
                                          const Duration(days: 30),
                                        ),
                                        status: 'draft',
                                        applicationsCount: 0,
                                        isRemote: false,
                                        isUrgent: false,
                                        category: 'Engineering',
                                      ))
                                  .copyWith(
                                    title: titleController.text,
                                    company: companyController.text,
                                    status: currentStatus,
                                    id: isEditing ? jobToEdit.id : '',
                                  );

                              await jobService.updateJob(
                                jobData,
                              ); // Saves/Updates to Firestore

                              if (!mounted) return;

                              Navigator.pop(context);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    '${jobData.title} saved successfully.',
                                  ),
                                  backgroundColor:
                                      AppTheme.successGradient.first,
                                ),
                              );
                            },
                            icon: Icon(
                              isEditing ? Icons.save : Icons.add,
                              color: Colors.white,
                            ),
                            label: Text(
                              isEditing ? 'Save Changes' : 'Publish Job',
                              style: const TextStyle(color: Colors.white),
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

  void _handleJobAction(String action, Job job) async {
    switch (action) {
      case 'edit':
        _showAddJobDialog(jobToEdit: job);
        break;
      case 'view_applications':
        _showJobApplications(job);
        break;
      case 'duplicate':
        final newJob = job.copyWith(
          id: '', // Empty ID ensures a new document is created
          title: 'Copy of ${job.title}',
          status: 'draft',
          datePosted: DateTime.now(),
        );

        await jobService.addJob(newJob); // Add to Firestore

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${newJob.title} duplicated as Draft.'),
            backgroundColor: AppTheme.warningGradient.first,
          ),
        );
        break;
      case 'delete':
        await jobService.deleteJob(job.id); // Delete from Firestore

        if (!mounted) return;

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${job.title} deleted.'),
            backgroundColor: AppTheme.errorGradient.first,
          ),
        );
        break;
    }
  }

  Widget _buildQuickStats() {
    final currentStatusFilter =
        ['all', 'active', 'draft', 'closed'][_tabController.index];

    final currentList =
        _jobs.where((j) {
          if (currentStatusFilter == 'all') return true;
          return j.status == currentStatusFilter;
        }).toList();

    final total = currentList.length.toString();
    final active =
        currentList.where((j) => j.status == 'active').length.toString();

    final totalCard = StatCard(
      'Jobs in View',
      total,
      Icons.work,
      AppTheme.primaryGradient,
    );
    final activeCard = StatCard(
      'Active Jobs',
      active,
      Icons.trending_up,
      AppTheme.successGradient,
    );

    final applicationsCard = StreamBuilder<int>(
      // Accessing the real Firestore stream
      stream: jobService.totalApplicationsStream,
      initialData: 0,
      builder: (context, snapshot) {
        final totalApplications = snapshot.data?.toString() ?? '0';
        return StatCard(
          'Total Applications',
          totalApplications,
          Icons.people,
          AppTheme.infoGradient,
        );
      },
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildAnimatedStatCard(_statCardController, totalCard, 0.0),
          const SizedBox(width: 12),
          _buildAnimatedStatCard(_statCardController, activeCard, 0.1),
          const SizedBox(width: 12),
          _buildAnimatedStatCard(_statCardController, applicationsCard, 0.2),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters() {
    final List<String> availableFilters =
        [
          'All',
          ..._jobTypes,
          ..._jobLevels,
          ..._mockCompanies,
          ..._mockCategories,
        ].toSet().toList(); // Use Set to get unique values

    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          TextField(
            controller: _searchController,
            onChanged: (_) => _filterJobs(),
            decoration: InputDecoration(
              hintText: 'Search jobs, companies, skills...',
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
                            _filterJobs();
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

  Color _getStatusColor(String status) {
    switch (status) {
      case 'active':
        return Colors.green.shade600;
      case 'draft':
        return Colors.orange.shade600;
      case 'closed':
        return Colors.red.shade600;
      default:
        return Colors.grey;
    }
  }

  Widget _buildJobCard(Job job, int index) {
    final statusColor = _getStatusColor(job.status);

    return AnimatedEntryCard(
      key: ValueKey(
        job.id,
      ), // Use ValueKey for unique item identification on rebuild
      index: index,
      child: Card(
        elevation: 8,
        shadowColor: AppTheme.primaryColor.withOpacity(0.15),
        margin: const EdgeInsets.only(bottom: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.grey.shade100, width: 1.5),
        ),
        child: InkWell(
          onTap:
              () => _showAddJobDialog(
                jobToEdit: job,
              ), // Use showAddJobDialog for editing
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
                        gradient: const LinearGradient(
                          colors: AppTheme.primaryGradient,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.work,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            job.title,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                          Text(
                            job.company,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (job.isUrgent)
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.red.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'URGENT',
                            style: TextStyle(
                              color: Colors.red.shade700,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    PopupMenuButton<String>(
                      onSelected: (value) => _handleJobAction(value, job),
                      itemBuilder:
                          (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit Job'),
                            ),
                            const PopupMenuItem(
                              value: 'view_applications',
                              child: Text('View Live Applications'),
                            ),
                            const PopupMenuItem(
                              value: 'duplicate',
                              child: Text('Duplicate to Draft'),
                            ),
                            const PopupMenuItem(
                              value: 'delete',
                              child: Text(
                                'Delete Job',
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                    ),
                  ],
                ),

                const Divider(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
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
                        job.status.toUpperCase(),
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),
                    _buildInfoChip(Icons.schedule, job.type),
                    const SizedBox(width: 8),
                    _buildInfoChip(Icons.trending_up, job.level),
                    const SizedBox(width: 8),
                    Text(
                      job.salaryRange ?? 'Undisclosed',
                      style: const TextStyle(
                        color: AppTheme.primaryColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    _buildInfoChip(
                      job.isRemote ? Icons.laptop_mac : Icons.location_on,
                      job.location,
                    ),
                    const SizedBox(width: 16),
                    Icon(Icons.people, size: 16, color: Colors.grey.shade600),
                    const SizedBox(width: 4),
                    Text(
                      '${job.applicationsCount} applications',
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      _getTimeAgo(job.datePosted),
                      style: TextStyle(
                        color: Colors.grey.shade500,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Helper to build the job list as a SliverList
  Widget _buildSliverJobsList(String filter) {
    List<Job> jobs = _filteredJobs;
    if (filter != 'all') {
      jobs = jobs.where((job) => job.status == filter).toList();
    }

    if (jobs.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.work_off, size: 64, color: Colors.grey.shade400),
              const SizedBox(height: 16),
              Text(
                'No jobs found',
                style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              ),
              const SizedBox(height: 8),
              Text(
                'Try adjusting your search or filters',
                style: TextStyle(color: Colors.grey.shade500),
              ),
            ],
          ),
        ),
      );
    }

    return SliverList(
      key: _listKey, // Key forces the list to rebuild/re-animate after refresh
      delegate: SliverChildBuilderDelegate((context, index) {
        final job = jobs[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: _buildJobCard(job, index),
        );
      }, childCount: jobs.length),
    );
  }

  // Helper to build the full tab content (Search, Stats, List, wrapped in CustomScrollView for refresh)
  Widget _buildTabContent(String filter) {
    return RefreshIndicator(
      onRefresh: _onPullToRefresh, // <-- Pull-down trigger
      color: AppTheme.primaryColor,
      child: CustomScrollView(
        // AlwaysScrollableScrollPhysics is key to ensure the RefreshIndicator is reachable even if content is short
        physics: const AlwaysScrollableScrollPhysics(),
        key: PageStorageKey<String>('JobList_$filter'),
        slivers: [
          // Search and Filters Section (Fixed)
          SliverToBoxAdapter(child: _buildSearchAndFilters()),

          // Stats Section (Fixed)
          SliverToBoxAdapter(child: _buildQuickStats()),

          // Divider (Fixed)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Divider(height: 1, thickness: 1),
            ),
          ),

          // Job List (Sliver)
          _buildSliverJobsList(filter),

          // Bottom padding as a Sliver (to ensure FAB doesn't cover content)
          const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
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

  String _getTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else {
      return '${difference.inMinutes}m ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddJobDialog(),
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Job', style: TextStyle(color: Colors.white)),
        backgroundColor: AppTheme.primaryColor,
      ),

      // The header content is moved back into a standard AppBar
      // since the content below the tabs (Search/Stats) needs to scroll with the list.
      // We rely on the CustomScrollView inside each tab for the scrolling.
      appBar: AppBar(
        title: const Text('Job Management'),
        // pinned: true,
        backgroundColor: const Color(0xFF163968),
        foregroundColor: Colors.white,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey.shade400,
          tabs: const [
            Tab(text: 'All Jobs'),
            Tab(text: 'Active'),
            Tab(text: 'Draft'),
            Tab(text: 'Closed'),
          ],
        ),
      ),

      // The body directly contains the TabBarView, and the RefreshIndicator is inside _buildTabContent.
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTabContent('all'),
          _buildTabContent('active'),
          _buildTabContent('draft'),
          _buildTabContent('closed'),
        ],
      ),
    );
  }
}

// =======================================================
// Main function and App initialization
// =======================================================

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 🌟 Initialize Firebase
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Job Management App',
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
      home: const JobManagementScreen(),
    );
  }
}
