// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../../controllers/freelancing_controller.dart';
// import '../../../theme/app_theme.dart';
// import '../../widgets/top_app_bar.dart';
// import '../../widgets/status_chip.dart';
// import 'freelancing_detail_screen.dart';
// import 'freelancing_creation_screen.dart';

// class FreelancingListScreen extends StatefulWidget {
//   const FreelancingListScreen({super.key});

//   @override
//   State<FreelancingListScreen> createState() => _FreelancingListScreenState();
// }

// class _FreelancingListScreenState extends State<FreelancingListScreen> {
//   late Stream<QuerySnapshot> _opportunitiesStream;

//   @override
//   void initState() {
//     super.initState();
//     _opportunitiesStream = FirebaseFirestore.instance
//         .collection('freelance_opportunities')
//         .orderBy('postedDate', descending: true)
//         .snapshots();
//   }

//   Future<void> _onRefresh() async {
//     setState(() {
//       _opportunitiesStream = FirebaseFirestore.instance
//           .collection('freelance_opportunities')
//           .orderBy('postedDate', descending: true)
//           .snapshots();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: const TopAppBar(
//         centerTitle: true,
//         title: 'Freelancing',
//         backgroundColor: Color.fromARGB(255, 21, 58, 105),
//         titleColor: Colors.white,
//         iconColor: Colors.white,
//       ),
//       body: RefreshIndicator(
//         onRefresh: _onRefresh,
//         color: AppTheme.primaryColor,
//         child: StreamBuilder<QuerySnapshot>(
//           stream: _opportunitiesStream,
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(
//                 child: CircularProgressIndicator(color: AppTheme.primaryColor),
//               );
//             }

//             if (snapshot.hasError) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(LucideIcons.alertCircle, size: 48, color: Colors.red),
//                     const SizedBox(height: 12),
//                     Text('Error loading data', style: TextStyle(color: AppTheme.mutedForeground)),
//                     const SizedBox(height: 8),
//                     ElevatedButton(
//                       onPressed: _onRefresh,
//                       child: const Text('Retry'),
//                     ),
//                   ],
//                 ),
//               );
//             }

//             final docs = snapshot.data!.docs;

//             if (docs.isEmpty) {
//               return Center(
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       LucideIcons.dollarSign,
//                       size: 64,
//                       color: AppTheme.mutedForeground,
//                     ),
//                     const SizedBox(height: 16),
//                     Text(
//                       'No freelancing opportunities yet',
//                       style: TextStyle(fontSize: 18, color: AppTheme.mutedForeground),
//                     ),
//                     const SizedBox(height: 8),
//                     Text(
//                       'Create your first opportunity',
//                       style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
//                     ),
//                   ],
//                 ),
//               );
//             }

//             return ListView.builder(
//               padding: const EdgeInsets.all(16),
//               itemCount: docs.length,
//               itemBuilder: (context, index) {
//                 final data = docs[index].data() as Map<String, dynamic>;
//                 final opportunityId = docs[index].id;

//                 return _FreelanceCard(
//                   opportunity: data,
//                   opportunityId: opportunityId,
//                 );
//               },
//             );
//           },
//         ),
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const FreelancingCreationScreen()),
//           );
//         },
//         backgroundColor: AppTheme.primaryColor,
//         icon: const Icon(LucideIcons.plus, color: Colors.white),
//         label: const Text('Post Opportunity', style: TextStyle(color: Colors.white)),
//       ),
//     );
//   }
// }

// class _FreelanceCard extends StatelessWidget {
//   final Map<String, dynamic> opportunity;
//   final String opportunityId;

//   const _FreelanceCard({required this.opportunity, required this.opportunityId});

//   Color _getStatusColor(String status) {
//     switch (status.toLowerCase()) {
//       case 'active':
//         return const Color(0xFF4CAF50);
//       case 'closed':
//         return const Color(0xFFEF5350);
//       case 'draft':
//         return AppTheme.mutedForeground;
//       default:
//         return AppTheme.primaryColor;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final companyName = opportunity['companyInfo']?['name'] ?? 'Unknown';
//     final category = opportunity['category'] ?? 'Uncategorized';
//     final title = opportunity['title'] ?? 'No Title';
//     final description = opportunity['description'] ?? '';
//     final paymentType = opportunity['payment']?['type'] ?? 'Fixed';
//     final paymentAmount = opportunity['payment']?['amount'] ?? 'N/A';
//     final workType = opportunity['workType'] ?? 'Remote';
//     final applicants = opportunity['applicants'] ?? 0;
//     final hoursPerWeek = opportunity['timeline']?['hoursPerWeek'] ?? 0;
//     final status = opportunity['status'] ?? 'draft';
//     final skills = List<String>.from(opportunity['skills'] ?? []);

//     return Card(
//       margin: const EdgeInsets.only(bottom: 16),
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//       child: InkWell(
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => FreelancingDetailScreen(opportunityId: opportunityId),
//             ),
//           );
//         },
//         borderRadius: BorderRadius.circular(16),
//         child: Container(
//           decoration: BoxDecoration(
//             borderRadius: BorderRadius.circular(16),
//             gradient: LinearGradient(
//               colors: [
//                 AppTheme.secondaryColor.withOpacity(0.05),
//                 AppTheme.primaryColor.withOpacity(0.05),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     // Company Logo
//                     Container(
//                       width: 48,
//                       height: 48,
//                       decoration: BoxDecoration(
//                         gradient: AppTheme.purpleTealGradient,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: Center(
//                         child: Text(
//                           companyName.isNotEmpty ? companyName[0].toUpperCase() : '?',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     // Company Info
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             companyName,
//                             style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
//                           ),
//                           const SizedBox(height: 2),
//                           Text(
//                             category,
//                             style: TextStyle(fontSize: 12, color: AppTheme.mutedForeground),
//                           ),
//                         ],
//                       ),
//                     ),
//                     StatusChip(
//                       text: status.toString().toUpperCase(),
//                       color: _getStatusColor(status),
//                       fontSize: 10,
//                       backgroundColor: Colors.transparent,
//                       borderColor: Colors.white,
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 16),
//                 Text(
//                   title,
//                   style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   description,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
//                 ),
//                 const SizedBox(height: 16),
//                 // Payment and Type
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: AppTheme.secondaryColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: AppTheme.secondaryColor.withOpacity(0.3)),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(LucideIcons.dollarSign, size: 18, color: AppTheme.secondaryColor),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     paymentType,
//                                     style: TextStyle(fontSize: 11, color: AppTheme.mutedForeground),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     paymentAmount,
//                                     style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.secondaryColor),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: AppTheme.primaryColor.withOpacity(0.1),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(LucideIcons.briefcase, size: 18, color: AppTheme.primaryColor),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     'Type',
//                                     style: TextStyle(fontSize: 11, color: AppTheme.mutedForeground),
//                                   ),
//                                   const SizedBox(height: 2),
//                                   Text(
//                                     workType,
//                                     style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: AppTheme.primaryColor),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 // Skills
//                 Wrap(
//                   spacing: 8,
//                   runSpacing: 8,
//                   children: skills.take(3).map<Widget>((skill) {
//                     return Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: AppTheme.mutedColor,
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: Text(skill, style: const TextStyle(fontSize: 12)),
//                     );
//                   }).toList(),
//                 ),
//                 const SizedBox(height: 12),
//                 // Footer
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Row(
//                       children: [
//                         Icon(LucideIcons.users, size: 16, color: AppTheme.mutedForeground),
//                         const SizedBox(width: 4),
//                         Text(
//                           '$applicants applicants',
//                           style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Icon(LucideIcons.clock, size: 16, color: AppTheme.mutedForeground),
//                         const SizedBox(width: 4),
//                         Text(
//                           '$hoursPerWeek h/week',
//                           style: TextStyle(fontSize: 14, color: AppTheme.mutedForeground),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

// ============================================================
// 1. MODEL – FreelanceOpportunity
// ============================================================
class FreelanceOpportunity {
  final String id;
  String title;
  String description;
  double budget;
  String status;
  String skillsRequired;
  DateTime? deadline;
  final DateTime postedAt;

  FreelanceOpportunity({
    required this.id,
    required this.title,
    required this.description,
    required this.budget,
    required this.status,
    required this.skillsRequired,
    this.deadline,
    required this.postedAt,
  });

  factory FreelanceOpportunity.fromFirestore(
    Map<String, dynamic> json,
    String docId,
  ) {
    final Timestamp? deadlineTs = json['deadline'] as Timestamp?;
    final Timestamp postedTs =
        json['postedAt'] as Timestamp? ?? Timestamp.now();

    return FreelanceOpportunity(
      id: docId,
      title: json['title'] ?? 'Untitled',
      description: json['description'] ?? '',
      budget: (json['budget'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] ?? 'Draft',
      skillsRequired: json['skillsRequired'] ?? '',
      deadline: deadlineTs?.toDate(),
      postedAt: postedTs.toDate(),
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'description': description,
      'budget': budget,
      'status': status,
      'skillsRequired': skillsRequired,
      'deadline': deadline != null ? Timestamp.fromDate(deadline!) : null,
      'postedAt':
          id.isEmpty
              ? FieldValue.serverTimestamp()
              : Timestamp.fromDate(postedAt),
    };
  }
}

// ============================================================
// 2. SERVICE – FirestoreService
// ============================================================
class FirestoreService {
  final CollectionReference _col = FirebaseFirestore.instance.collection(
    'freelance_opportunities',
  );

  Stream<List<FreelanceOpportunity>> getOpportunities(String filter) {
    Query query = _col.orderBy('postedAt', descending: true);

    if (filter == 'Active') {
      query = query.where('status', isEqualTo: 'Open');
    } else if (filter == 'Draft') {
      query = query.where('status', isEqualTo: 'Draft');
    } else if (filter == 'Closed') {
      query = query.where('status', whereIn: ['Closed', 'Filled']);
    }

    return query.snapshots().map((snapshot) {
      return snapshot.docs
          .map(
            (doc) => FreelanceOpportunity.fromFirestore(
              doc.data() as Map<String, dynamic>,
              doc.id,
            ),
          )
          .toList();
    });
  }

  Future<void> saveOpportunity(FreelanceOpportunity opp) async {
    final data = opp.toFirestore();
    if (opp.id.isEmpty) {
      await _col.add(data);
    } else {
      await _col.doc(opp.id).set(data, SetOptions(merge: true));
    }
  }

  Future<void> deleteOpportunity(String id) => _col.doc(id).delete();
}

// ============================================================
// 3. VIEW – OpportunitiesScreen
// ============================================================
class OpportunitiesScreen extends StatefulWidget {
  const OpportunitiesScreen({super.key});

  @override
  State<OpportunitiesScreen> createState() => _OpportunitiesScreenState();
}

class _OpportunitiesScreenState extends State<OpportunitiesScreen>
    with TickerProviderStateMixin {
  final FirestoreService _service = FirestoreService();
  late TabController _tabController;
  final List<String> _filters = ['All Jobs', 'Active', 'Draft', 'Closed'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _filters.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _confirmDelete(String id) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Delete?'),
            content: const Text('This cannot be undone.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () async {
                  await _service.deleteOpportunity(id);
                  if (mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(const SnackBar(content: Text('Deleted!')));
                  }
                },
                child: const Text('Delete'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filter = _filters[_tabController.index];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Freelancing platform',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF192A56),
        foregroundColor: Colors.white,

        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: TabBar(
            controller: _tabController,
            isScrollable: true,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            indicatorColor: Colors.white,
            onTap: (_) => setState(() {}),
            tabs:
                _filters
                    .map(
                      (f) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Tab(text: f),
                      ),
                    )
                    .toList(),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed:
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const OpportunityFormScreen()),
            ),
        backgroundColor: Colors.black,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Create', style: TextStyle(color: Colors.white)),
      ),
      body: StreamBuilder<List<FreelanceOpportunity>>(
        stream: _service.getOpportunities(filter),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final opps = snapshot.data ?? [];
          if (opps.isEmpty) {
            return Center(child: Text('No $filter opportunities.'));
          }

          return ListView.builder(
            padding: const EdgeInsets.only(top: 10, bottom: 80),
            itemCount: opps.length,
            itemBuilder: (_, i) {
              final opp = opps[i];
              return InteractiveJobCard(
                key: ValueKey(opp.id),
                opportunity: opp,
                onTap:
                    () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OpportunityFormScreen(opportunity: opp),
                      ),
                    ),
                onDelete: () => _confirmDelete(opp.id),
                buildTag: _buildTag,
                getStatusColor: _getStatusColor,
              );
            },
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'open':
        return Colors.green.shade100;
      case 'filled':
      case 'completed':
        return Colors.blue.shade100;
      default:
        return Colors.red.shade100;
    }
  }

  Widget _buildTag(String text, Color color) {
    final textColor =
        color.computeLuminance() > 0.5 ? Colors.black87 : Colors.white;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }
}

// ============================================================
// INTERACTIVE CARD
// ============================================================
class InteractiveJobCard extends StatefulWidget {
  final FreelanceOpportunity opportunity;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final Function(String, Color) buildTag;
  final Function(String) getStatusColor;

  const InteractiveJobCard({
    super.key,
    required this.opportunity,
    required this.onTap,
    required this.onDelete,
    required this.buildTag,
    required this.getStatusColor,
  });

  @override
  State<InteractiveJobCard> createState() => _InteractiveJobCardState();
}

class _InteractiveJobCardState extends State<InteractiveJobCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scale = Tween<double>(
      begin: 1.0,
      end: 0.98,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _tapDown(_) => _ctrl.forward();
  void _tapUp(_) {
    _ctrl.reverse();
    widget.onTap();
  }

  void _showMenu() {
    showModalBottomSheet(
      context: context,
      builder:
          (_) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text('Edit'),
                onTap: () {
                  Navigator.pop(context);
                  widget.onTap();
                },
              ),
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text(
                  'Delete',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(context);
                  widget.onDelete();
                },
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.opportunity;
    final deadline =
        o.deadline != null ? DateFormat('dd/MM').format(o.deadline!) : 'N/A';
    final difficulty = o.budget > 10000 ? 'ADVANCED' : 'BEGINNER';
    final diffColor =
        difficulty == 'ADVANCED' ? Colors.red.shade100 : Colors.green.shade100;

    return GestureDetector(
      onTapDown: _tapDown,
      onTapUp: _tapUp,
      onTapCancel: _ctrl.reverse,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder:
            (_, __) => Transform.scale(
              scale: _scale.value,
              child: Card(
                elevation: 6,
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.psychology_outlined,
                              color: Colors.deepPurple,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  o.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                Text(
                                  'by Admin User',
                                  style: TextStyle(
                                    color: Colors.grey.shade600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: _showMenu,
                            child: const Icon(Icons.more_vert),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                deadline,
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(width: 12),
                              const Icon(Icons.location_on_outlined, size: 16),
                              const SizedBox(width: 4),
                              const Text(
                                'Online',
                                style: TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                          widget.buildTag(difficulty, diffColor),
                          const SizedBox(width: 12),
                          Text(
                            '\$${o.budget.toStringAsFixed(0)}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.people_alt_outlined,
                                size: 16,
                                color: Colors.grey,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Skills: ${o.skillsRequired.split(',').take(2).join(', ')}...',
                                style: TextStyle(
                                  color: Colors.grey.shade600,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.blue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.access_time_filled,
                                  size: 14,
                                  color: Colors.blue.shade800,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  o.status.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue.shade800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
      ),
    );
  }
}

// ============================================================
// FORM SCREEN
// ============================================================
class OpportunityFormScreen extends StatefulWidget {
  final FreelanceOpportunity? opportunity;
  const OpportunityFormScreen({super.key, this.opportunity});

  @override
  State<OpportunityFormScreen> createState() => _OpportunityFormScreenState();
}

class _OpportunityFormScreenState extends State<OpportunityFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _budgetCtrl = TextEditingController();
  final _skillsCtrl = TextEditingController();

  DateTime? _deadline;
  String _status = 'Open';
  // final _statuses = ['Open', 'Filled', 'Closed', 'Draft'];
  final _service = FirestoreService();

  @override
  void initState() {
    super.initState();
    final o = widget.opportunity;
    if (o != null) {
      _titleCtrl.text = o.title;
      _descCtrl.text = o.description;
      _budgetCtrl.text = o.budget.toStringAsFixed(0);
      _skillsCtrl.text = o.skillsRequired;
      _status = o.status;
      _deadline = o.deadline;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _budgetCtrl.dispose();
    _skillsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
    );
    if (picked != null) setState(() => _deadline = picked);
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;

    final opp = FreelanceOpportunity(
      id: widget.opportunity?.id ?? '',
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      budget: double.tryParse(_budgetCtrl.text.trim()) ?? 0.0,
      status: _status,
      skillsRequired: _skillsCtrl.text.trim(),
      deadline: _deadline,
      postedAt: widget.opportunity?.postedAt ?? DateTime.now(),
    );

    try {
      await _service.saveOpportunity(opp);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(opp.id.isEmpty ? 'Created!' : 'Updated!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.opportunity == null ? 'Create' : 'Edit'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _skillsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Skills (comma separated)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 2,
                validator: (v) => v!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _budgetCtrl,
                decoration: const InputDecoration(
                  labelText: 'Budget',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator:
                    (v) =>
                        double.tryParse(v!) == null ? 'Invalid number' : null,
              ),
              const SizedBox(height: 16),
              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: const InputDecoration(
                    labelText: 'Deadline',
                    border: OutlineInputBorder(),
                    suffixIcon: Icon(Icons.calendar_today),
                  ),
                  child: Text(
                    _deadline == null
                        ? 'Pick date'
                        : DateFormat('MMM dd, yyyy').format(_deadline!),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // DropdownButtonFormField<String>(
              //   value: _status,
              //   decoration: const InputDecoration(labelText: 'Status', border: OutlineInputBorder()),
              //   // items: _statuses.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
              //   onChanged: (v) => setState(() => _status = v!),
              // ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: _save,
                icon: const Icon(Icons.save),
                label: Text(widget.opportunity == null ? 'CREATE' : 'UPDATE'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
