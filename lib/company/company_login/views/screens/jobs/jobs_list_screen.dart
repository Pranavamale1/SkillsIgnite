import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../controllers/jobs_controller.dart';
import '../../../models/job.dart';
// Note: JobDetailScreen is now designed to launch the bottom sheet
import 'job_detail_screen.dart'; 
import 'job_posting_screen.dart';

// --- NEW COLOR CONSTANT ---
const Color _newPrimaryDarkBlue = Color(0xFF163968); 
// --- RICH ADMIN THEME COLORS (Aliased from AppTheme for this file) ---
const Color _adminPrimaryColor = _newPrimaryDarkBlue; // Using the new dark blue for primary elements
const Color _adminAccentColor = Color(0xFF6366F1);
const Color _backgroundColor = Color(0xFFF1F5F9); 
const Color _primaryTextColor = Color(0xFF1F2937); 
const Color _secondaryTextColor = Color(0xFF6B7280); 
const Color _cardBackgroundColor = Colors.white; 

class JobsListScreen extends StatefulWidget {
  const JobsListScreen({super.key});

  @override
  State<JobsListScreen> createState() => _JobsListScreenState();
}

class _JobsListScreenState extends State<JobsListScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Job> _getFilteredJobs(JobsController controller, String status) {
    if (status == 'All') return controller.jobs;
    try {
      final filterStatus = JobStatus.values.firstWhere(
        (e) => e.toString().split('.').last == status.toLowerCase(),
      );
      return controller.jobs.where((job) => job.status == filterStatus).toList();
    } catch (e) {
      return []; 
    }
  }

  @override
  Widget build(BuildContext context) {
    final jobsController = Provider.of<JobsController>(context);
    final activeJobs = _getFilteredJobs(jobsController, 'Active');
    final draftJobs = _getFilteredJobs(jobsController, 'Draft');
    final closedJobs = _getFilteredJobs(jobsController, 'Closed');
    final allJobs = _getFilteredJobs(jobsController, 'All');

    final tabs = [
      {'title': 'Active', 'jobs': activeJobs},
      {'title': 'Draft', 'jobs': draftJobs},
      {'title': 'Closed', 'jobs': closedJobs},
      {'title': 'All', 'jobs': allJobs},
    ];

    return Scaffold(
      backgroundColor: _backgroundColor,
      appBar: AppBar(
        // 🔥 EDITED: AppBar background color applied
        backgroundColor: _newPrimaryDarkBlue, 
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Job Openings',
          style: TextStyle(
            color: Colors.white, // Text color changed to white for contrast
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          isScrollable: false,
          labelColor: Colors.white, // Active tab label is white
          unselectedLabelColor: Colors.white70, // Inactive tabs are lighter white
          indicatorColor: _adminAccentColor, // Keep accent color for indicator
          indicatorSize: TabBarIndicatorSize.tab,
          tabs:
              tabs
                  .map(
                    (tab) => Tab(
                      text: '${tab['title']} (${(tab['jobs'] as List).length})',
                    ),
                  )
                  .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children:
            tabs
                .map((tab) => _JobList(jobs: tab['jobs'] as List<Job>))
                .toList(),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const JobPostingScreen()),
            ),
        icon: const Icon(LucideIcons.plus),
        label: const Text('Post Job'),
        // 🔥 EDITED: FAB background color applied
        backgroundColor: _newPrimaryDarkBlue, 
        foregroundColor: Colors.white,
      ),
    );
  }
}

class _JobList extends StatelessWidget {
  final List<Job> jobs;
  const _JobList({required this.jobs});

  @override
  Widget build(BuildContext context) {
    if (jobs.isEmpty) {
      return const Center(
          child: Text(
        'No jobs found in this category.',
        style: TextStyle(color: _secondaryTextColor),
      ));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
      itemCount: jobs.length,
      itemBuilder: (context, index) => _JobCard(job: jobs[index]),
    );
  }
}

// ---------------------------------------------
// --- UPDATED JOB CARD TO MATCH VIDEO LIST ITEM ---
// ---------------------------------------------
class _JobCard extends StatelessWidget {
  final Job job;
  const _JobCard({required this.job});

  // Helper function to launch the bottom sheet directly
  void _launchDetailsSheet(BuildContext context, String jobId) {
    // We launch the JobDetailScreen route, which is now designed to immediately
    // pop itself and display the modal bottom sheet over the previous screen (JobsListScreen).
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => JobDetailScreen(jobId: jobId)),
    );
  }
  
  // Function to handle navigation and options based on the video flow
  void _handleAction(BuildContext context, String value, Job job) {
    switch (value) {
      case 'viewDetails':
        // ACTION: Use the local helper function to launch the sheet route
        _launchDetailsSheet(context, job.id);
        break;
      case 'edit':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => JobPostingScreen(editingJob: job)),
        );
        break;
      case 'share':
        final text = '🚀 Job Alert: ${job.title} | ${job.workType} | Salary: ₹${job.minSalary} - ₹₹{job.maxSalary}';
        Share.share(text, subject: job.title);
        break;
      case 'delete':
        // Logic to show delete dialog (similar to JobDetailScreen)
        final jobsController = Provider.of<JobsController>(context, listen: false);
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Delete Job'),
            content: Text('Are you sure you want to delete "${job.title}"?'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
              TextButton(
                onPressed: () {
                  jobsController.deleteJob(job.id);
                  Navigator.pop(context); 
                },
                style: TextButton.styleFrom(foregroundColor: const Color(0xFF991B1B)),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Base Container styled like a white card with subtle shadow
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: _cardBackgroundColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: _adminPrimaryColor.withOpacity(0.1), 
            spreadRadius: 0,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        child: Column(
          children: [
            // ROW 1: Icon, Title, Menu
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Icon (Using a simple icon circle like the video)
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _adminAccentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(LucideIcons.briefcase, color: _adminAccentColor, size: 20),
                ),
                const SizedBox(width: 12),

                // Title and Creator (Using a mock 'Admin User' for consistency)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        job.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: _primaryTextColor,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'by Admin User', // Mocked creator/company name
                        style: TextStyle(
                          fontSize: 12,
                          color: _secondaryTextColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // Menu (Vertical Ellipsis)
                PopupMenuButton<String>(
                  onSelected: (value) => _handleAction(context, value, job),
                  icon: const Icon(LucideIcons.moreVertical, color: _secondaryTextColor, size: 20),
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: 'viewDetails',
                      child: Text('View Details'), // Primary Action
                    ),
                    const PopupMenuItem<String>(
                      value: 'edit',
                      child: Text('Edit Job'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'share',
                      child: Text('Share Job'),
                    ),
                    const PopupMenuItem<String>(
                      value: 'delete',
                      child: Text('Delete Job', style: TextStyle(color: Color(0xFF991B1B))), // Red text for destructive action
                    ),
                  ],
                ),
              ],
            ),
            
            const SizedBox(height: 12),
            
            // ROW 2: Meta Info and Progress (Mimics the bottom line of the video card)
            Row(
              children: [
                // Date/Location/Type
                _SimpleMetaChip(icon: LucideIcons.calendar, text: '2 days ago'),
                const SizedBox(width: 12),
                _SimpleMetaChip(icon: LucideIcons.mapPin, text: job.workType),
                const Spacer(),
                
                // Applicants Count (Simplified progress indicator)
                Text(
                  '${job.applicants}/100 applicants', // Mocked max applicants at 100
                  style: TextStyle(
                    fontSize: 12,
                    color: _secondaryTextColor,
                    fontWeight: FontWeight.w500
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}


// ---------------------------------------------
// --- NEW/UPDATED HELPER WIDGETS ---
// ---------------------------------------------

class _SimpleMetaChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _SimpleMetaChip({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Using the primary dark blue color for the icon for consistency
        Icon(icon, color: _adminPrimaryColor, size: 14), 
        const SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: _adminPrimaryColor, // Using the primary dark blue color for text
            fontWeight: FontWeight.w500,
            fontSize: 12, 
          ),
        ),
      ],
    );
  }
}
