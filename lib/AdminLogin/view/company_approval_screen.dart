// import 'package:flutter/material.dart';
// // import 'dart:async';
// import 'dart:math';

// // Using the same theme color for consistency
// const Color sidebarColor = Color(
//   0xFF152A4A,
// ); // Deep Navy Blue (Used for contrast/card titles)
// const Color appBarColor = Color(
//   0xFF194073,
// ); // A slightly lighter, more vibrant blue for the AppBar

// const MaterialColor pendingColor = Colors.orange;
// const MaterialColor acceptedColor = Colors.green;
// const MaterialColor rejectedColor = Colors.red;

// /// A screen for the Admin to view documentation and approve/reject new company registrations.
// class CompanyApprovalScreen extends StatefulWidget {
//   const CompanyApprovalScreen({super.key});

//   @override
//   State<CompanyApprovalScreen> createState() => _CompanyApprovalScreenState();
// }

// class _CompanyApprovalScreenState extends State<CompanyApprovalScreen>
//     with TickerProviderStateMixin {
//   // Animation variables
//   late AnimationController _listAnimationController;
//   late TabController _tabController;

//   // Safety flag for initializing the TabController only once
//   bool _isInit = false;

//   // Mock Data Structure: Now separated into three lists
//   final List<Map<String, dynamic>> _pendingCompanies = [
//     {
//       'id': 'comp_001',
//       'name': 'Tech Solutions Inc.',
//       'contact': 'ravi@techsol.com',
//       'uploaded_docs': ['License.pdf', 'TaxID.pdf'],
//       'status': 'Pending',
//     },
//     {
//       'id': 'comp_002',
//       'name': 'Innovate Hub Ltd.',
//       'contact': 'ceo@innovatehub.org',
//       'uploaded_docs': ['Registration_Cert.pdf'],
//       'status': 'Pending',
//     },
//   ];
//   final List<Map<String, dynamic>> _acceptedCompanies = [
//     {
//       'id': 'comp_004',
//       'name': 'Future Works Co.',
//       'contact': 'contact@future.com',
//       'uploaded_docs': ['Approved_Doc.pdf'],
//       'status': 'Accepted',
//     },
//   ];
//   final List<Map<String, dynamic>> _rejectedCompanies = [
//     {
//       'id': 'comp_005',
//       'name': 'Old School Trades',
//       'contact': 'hello@oldtrades.net',
//       'uploaded_docs': ['Incomplete.pdf'],
//       'status': 'Rejected',
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();
//     // 1. Initialize List Animation Controller
//     _listAnimationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     );
//     _listAnimationController.forward();
//   }

//   @override
//   void didChangeDependencies() {
//     if (!_isInit) {
//       // 2. Initialize Tab Controller (3 tabs: Pending, Accepted, Rejected)
//       _tabController = TabController(length: 3, vsync: this);

//       // Set up the listener safely after initialization
//       _tabController.addListener(() {
//         if (!_tabController.indexIsChanging) {
//           // Reset and forward animation when a new tab is selected
//           _listAnimationController.reset();
//           _listAnimationController.forward();
//         }
//         // Force rebuild of AppBar title when tab changes
//         setState(() {});
//       });
//       _isInit = true;
//     }
//     super.didChangeDependencies();
//   }

//   @override
//   void dispose() {
//     _listAnimationController.dispose();
//     _tabController.dispose();
//     super.dispose();
//   }

//   // Helper method for staggered animation effect on each card
//   Widget _buildAnimatedCard({
//     required Widget child,
//     required int index,
//     required int itemCount,
//   }) {
//     const double delayFactor = 0.1; // Delay increment per item
//     final double startTime = index * delayFactor;

//     // Animate the card sequentially
//     final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _listAnimationController,
//         curve: Interval(
//           startTime,
//           min(1.0, startTime + 0.5),
//           curve: Curves.easeOutCubic,
//         ),
//       ),
//     );

//     return AnimatedBuilder(
//       animation: _listAnimationController,
//       builder: (context, childWidget) {
//         return Opacity(
//           opacity: animation.value,
//           child: Transform.translate(
//             // Slide up from the bottom (stronger effect with 60px)
//             offset: Offset(0, 60 * (1 - animation.value)),
//             child: childWidget,
//           ),
//         );
//       },
//       child: child,
//     );
//   }

//   void _updateCompanyStatus(String companyId, String newStatus) {
//     setState(() {
//       final pendingIndex = _pendingCompanies.indexWhere(
//         (c) => c['id'] == companyId,
//       );

//       if (pendingIndex != -1) {
//         final company = _pendingCompanies.removeAt(pendingIndex);
//         company['status'] = newStatus;

//         if (newStatus == 'Accepted') {
//           _acceptedCompanies.add(company);
//         } else if (newStatus == 'Rejected') {
//           _rejectedCompanies.add(company);
//         }

//         _listAnimationController.reset();
//         _listAnimationController.forward();

//         _tabController.animateTo(newStatus == 'Accepted' ? 1 : 2);
//       }
//     });

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(
//           'Company ID: $companyId has been $newStatus!',
//           style: const TextStyle(fontWeight: FontWeight.bold),
//         ),
//         backgroundColor:
//             newStatus == 'Accepted'
//                 ? acceptedColor.shade600
//                 : rejectedColor.shade600,
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   void _viewDocument(String docName) {
//     showDialog(
//       context: context,
//       builder:
//           (context) => AlertDialog(
//             title: Text('Viewing: $docName'),
//             content: const Text(
//               'This space would load a secure viewer for the document URL stored in Firebase Storage/Firestore.',
//               style: TextStyle(fontSize: 14),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.of(context).pop(),
//                 child: const Text('CLOSE'),
//               ),
//             ],
//           ),
//     );
//   }

//   Widget _buildCompanyCard(Map<String, dynamic> company) {
//     final String status = company['status'] as String;
//     MaterialColor statusColor;
//     IconData statusIcon;

//     if (status == 'Accepted') {
//       statusColor = acceptedColor;
//       statusIcon = Icons.check_circle;
//     } else if (status == 'Rejected') {
//       statusColor = rejectedColor;
//       statusIcon = Icons.cancel;
//     } else {
//       statusColor = pendingColor;
//       statusIcon = Icons.hourglass_top;
//     }

//     return Container(
//       margin: const EdgeInsets.only(bottom: 20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(15),
//         boxShadow: [
//           BoxShadow(
//             color: statusColor.withOpacity(0.3), // Shadow color based on status
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // 1. Status Bar (Visual Accent)
//           Container(
//             width: 8,
//             constraints: const BoxConstraints(minHeight: 180),
//             decoration: BoxDecoration(
//               color: statusColor,
//               borderRadius: const BorderRadius.only(
//                 topLeft: Radius.circular(15),
//                 bottomLeft: Radius.circular(15),
//               ),
//             ),
//           ),

//           // 2. Main Content Area
//           Expanded(
//             child: Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Header and Status Icon
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         company['name'].toString(),
//                         style: const TextStyle(
//                           fontSize: 20,
//                           fontWeight: FontWeight.w800,
//                           color:
//                               sidebarColor, // Using the deep navy for contrast
//                         ),
//                       ),
//                       Icon(statusIcon, color: statusColor, size: 28),
//                     ],
//                   ),
//                   const SizedBox(height: 4),
//                   Text(
//                     company['contact'].toString(),
//                     style: TextStyle(
//                       color: Colors.blueGrey.shade600,
//                       fontSize: 13,
//                     ),
//                   ),
//                   const SizedBox(height: 12),

//                   // Document Chips
//                   const Text(
//                     'Uploaded Documents:',
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 8),
//                   Wrap(
//                     spacing: 8.0,
//                     runSpacing: 8.0,
//                     children:
//                         (company['uploaded_docs'] as List<String>).map((doc) {
//                           return ActionChip(
//                             elevation: 2,
//                             backgroundColor: Colors.blue.shade50,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             label: Text(
//                               doc,
//                               style: TextStyle(color: Colors.blue.shade800),
//                             ),
//                             avatar: Icon(
//                               Icons.picture_as_pdf,
//                               size: 18,
//                               color: rejectedColor.shade700,
//                             ),
//                             onPressed: () => _viewDocument(doc),
//                           );
//                         }).toList(),
//                   ),

//                   // Action Buttons or Final Status
//                   if (status == 'Pending') ...[
//                     const Divider(height: 30),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         // Reject Button
//                         OutlinedButton.icon(
//                           icon: const Icon(Icons.close, size: 18),
//                           label: const Text('REJECT'),
//                           style: OutlinedButton.styleFrom(
//                             foregroundColor: rejectedColor.shade700,
//                             side: BorderSide(color: rejectedColor.shade300),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                           ),
//                           onPressed:
//                               () => _updateCompanyStatus(
//                                 company['id'],
//                                 'Rejected',
//                               ),
//                         ),
//                         const SizedBox(width: 15),

//                         // Approve Button
//                         ElevatedButton.icon(
//                           icon: const Icon(
//                             Icons.check_circle,
//                             color: Colors.white,
//                             size: 18,
//                           ),
//                           label: const Text('APPROVE'),
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: acceptedColor.shade600,
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(8),
//                             ),
//                             padding: const EdgeInsets.symmetric(
//                               horizontal: 16,
//                               vertical: 10,
//                             ),
//                           ),
//                           onPressed:
//                               () => _updateCompanyStatus(
//                                 company['id'],
//                                 'Accepted',
//                               ),
//                         ),
//                       ],
//                     ),
//                   ] else ...[
//                     // Finalized status text
//                     const SizedBox(height: 15),
//                     Row(
//                       children: [
//                         Text(
//                           'Decision taken by Admin.',
//                           style: TextStyle(
//                             color: Colors.grey.shade600,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // Helper widget to build the list content for a specific queue
//   Widget _buildCompanyList(
//     List<Map<String, dynamic>> companyList,
//     String emptyMessage,
//     IconData emptyIcon,
//   ) {
//     if (companyList.isEmpty) {
//       return Center(
//         child: Padding(
//           padding: const EdgeInsets.all(40.0),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(emptyIcon, size: 80, color: Colors.grey.shade400),
//               const SizedBox(height: 20),
//               Text(
//                 emptyMessage,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(fontSize: 18, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//       );
//     }

//     return ListView.builder(
//       padding: const EdgeInsets.all(20),
//       itemCount: companyList.length,
//       itemBuilder: (context, index) {
//         return _buildAnimatedCard(
//           child: _buildCompanyCard(companyList[index]),
//           index: index,
//           itemCount: companyList.length,
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Determine the current tab index and title for the AppBar
//     String currentTitle = 'Company Approval Management';

//     // Safety check: only update title if controller is initialized
//     if (_isInit) {
//       switch (_tabController.index) {
//         case 0:
//           currentTitle = 'Pending Requests';
//           break;
//         case 1:
//           currentTitle = 'Accepted Companies';
//           break;
//         case 2:
//           currentTitle = 'Rejected Companies';
//           break;
//       }
//     }

//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         // ENHANCEMENT: Use the new, brighter blue color
//         backgroundColor: appBarColor,
//         foregroundColor: Colors.white,
//         elevation: 4,

//         title: Text(
//           currentTitle,
//           style: const TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: Colors.white,
//           ),
//         ),

//         // --- TabBar in the AppBar bottom section ---
//         bottom: TabBar(
//           controller: _tabController,
//           indicatorColor: Colors.white,
//           indicatorWeight: 4,
//           labelColor: Colors.white,
//           unselectedLabelColor: Colors.white70,
//           tabs: [
//             Tab(text: 'Pending (${_pendingCompanies.length})'),
//             Tab(text: 'Accepted (${_acceptedCompanies.length})'),
//             Tab(text: 'Rejected (${_rejectedCompanies.length})'),
//           ],
//         ),
//         // --- End of TabBar ---
//       ),

//       // --- TabBarView in the body ---
//       body: TabBarView(
//         controller: _tabController,
//         children: [
//           // 1. Pending Requests Tab
//           _buildCompanyList(
//             _pendingCompanies,
//             'No companies are currently awaiting approval.',
//             Icons.hourglass_empty,
//           ),

//           // 2. Accepted Requests Tab
//           _buildCompanyList(
//             _acceptedCompanies,
//             'No accepted companies to show.',
//             Icons.thumb_up_alt,
//           ),

//           // 3. Rejected Requests Tab
//           _buildCompanyList(
//             _rejectedCompanies,
//             'No rejected companies to show.',
//             Icons.cancel_presentation_sharp,
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controller/admin_controller.dart'; // Import AdminController
import 'package:lucide_icons/lucide_icons.dart'; // For icons (used in original)
import 'dart:math'; // For animation timing
import 'dart:ui'; // For ImageFilter (if used in dialogs)

// ===>>> IMPORT URL LAUNCHER <<<===
import 'package:url_launcher/url_launcher.dart';
// ===================================

// --- Theme Colors (Copied from your file) ---
const Color sidebarColor = Color(0xFF152A4A);
const MaterialColor pendingColor = Colors.orange;
const MaterialColor acceptedColor = Colors.green;
const MaterialColor rejectedColor = Colors.red;
// ---------------------------------------------------

class CompanyApprovalScreen extends StatefulWidget {
  const CompanyApprovalScreen({super.key});

  @override
  State<CompanyApprovalScreen> createState() => _CompanyApprovalScreenState();
}

class _CompanyApprovalScreenState extends State<CompanyApprovalScreen>
    with TickerProviderStateMixin {
  late AnimationController _listAnimationController;
  late TabController _tabController;
  bool _isInit = false;
  AdminController? _adminController;

  @override
  void initState() {
    super.initState();
    _listAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_isInit) {
      _adminController = Provider.of<AdminController>(context, listen: false);
      _tabController = TabController(length: 3, vsync: this);

      _tabController.addListener(() {
        if (!_tabController.indexIsChanging) {
          _listAnimationController.reset();
          _listAnimationController.forward();
          if (_tabController.index == 1) {
            // TODO: Call _adminController.fetchAcceptedCompanies();
          } else if (_tabController.index == 2) {
            // TODO: Call _adminController.fetchRejectedCompanies();
          }
        }
        setState(() {}); // This is safe and ensures tab state is reflected
      });

      // Fetch initial data
      _adminController?.fetchPendingCompanies().then((_) {
        if (mounted) _listAnimationController.forward();
      });

      _isInit = true;
    }
  }

  @override
  void dispose() {
    _listAnimationController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  // Helper method for staggered animation (Keep as is)
  Widget _buildAnimatedCard({
    required Widget child,
    required int index,
    required int itemCount,
  }) {
    if (itemCount == 0) return child;
    const double delayFactor = 0.1;
    final double startTime = index * delayFactor;
    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _listAnimationController,
        curve: Interval(
          startTime,
          min(1.0, startTime + 0.5),
          curve: Curves.easeOutCubic,
        ),
      ),
    );
    return AnimatedBuilder(
      animation: _listAnimationController,
      builder: (context, childWidget) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 60 * (1 - animation.value)),
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }

  // ===>>> UPDATED _viewDocument FUNCTION <<<===
  // This function now uses url_launcher to open the document
  void _viewDocument(String docName, String? docUrl) async {
    if (docUrl == null || docUrl.isEmpty) {
      print("Document URL is null or empty for $docName.");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Document URL not found for $docName'),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }

    final Uri url = Uri.parse(docUrl);

    try {
      if (await canLaunchUrl(url)) {
        // Launch in external browser/app (e.g., PDF viewer, browser)
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        print('Could not launch $url');
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Could not open document: Invalid URL'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      print('Error launching URL: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('An error occurred: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
  // =============================================

  // --- Build Card Widget (No change) ---
  Widget _buildCompanyCard(PendingCompany company, AdminController controller) {
    return _StatefulCompanyCard(
      company: company,
      controller: controller,
      onViewDocument: (docName, docUrl) => _viewDocument(docName, docUrl),
    );
  }

  // --- Build List Widget (No change) ---
  Widget _buildCompanyList(AdminController controller, String statusType) {
    List<PendingCompany> companyList;
    String emptyMessage;
    IconData emptyIcon;

    switch (statusType) {
      case 'pending':
        companyList = controller.pendingCompanies;
        emptyMessage = 'No companies are currently awaiting approval.';
        emptyIcon = Icons.hourglass_empty_rounded;
        if (mounted && companyList.isNotEmpty) {
          _listAnimationController.forward(from: 0.0);
        }
        break;
      case 'accepted':
        companyList = []; // TODO: Fetch accepted
        emptyMessage = 'No accepted companies to show yet.';
        emptyIcon = Icons.check_circle_outline_rounded;
        break;
      case 'rejected':
        companyList = []; // TODO: Fetch rejected
        emptyMessage = 'No rejected companies to show yet.';
        emptyIcon = Icons.cancel_outlined;
        break;
      default:
        companyList = [];
        emptyMessage = 'Error';
        emptyIcon = Icons.error_outline;
    }
    if (controller.isLoading &&
        companyList.isEmpty &&
        statusType == 'pending') {
      return const Center(child: CircularProgressIndicator());
    }
    if (controller.errorMessage.isNotEmpty &&
        companyList.isEmpty &&
        statusType == 'pending') {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 60,
                color: Colors.red.shade400,
              ),
              const SizedBox(height: 20),
              Text(
                'Error: ${controller.errorMessage}\nPull down to refresh.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.red.shade700),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: controller.fetchPendingCompanies,
                child: const Text('Retry Fetch'),
              ),
            ],
          ),
        ),
      );
    }
    if (companyList.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(emptyIcon, size: 80, color: Colors.grey.shade400),
              const SizedBox(height: 20),
              Text(
                emptyMessage,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }
    return RefreshIndicator(
      onRefresh: () async {
        if (_tabController.index == 0) {
          await _adminController?.fetchPendingCompanies();
        }
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: companyList.length,
        itemBuilder: (context, index) {
          return _buildAnimatedCard(
            child: _buildCompanyCard(companyList[index], controller),
            index: index,
            itemCount: companyList.length,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // --- (No Scaffold, No AppBar here) ---
    return Consumer<AdminController>(
      builder: (context, controller, child) {
        if (!_isInit || _adminController == null) {
          return const Center(child: CircularProgressIndicator());
        }

        int pendingCount = controller.pendingCompanies.length;
        int acceptedCount = 0; // Placeholder
        int rejectedCount = 0; // Placeholder

        return Column(
          children: [
            // --- TabBar (as per your mock) ---
            Container(
              color: Colors.white,
              child: TabBar(
                controller: _tabController,
                indicatorColor: sidebarColor,
                indicatorWeight: 4,
                labelColor: sidebarColor,
                unselectedLabelColor: Colors.grey.shade600,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
                tabs: [
                  Tab(text: 'Pending ($pendingCount)'),
                  Tab(text: 'Accepted ($acceptedCount)'),
                  Tab(text: 'Rejected ($rejectedCount)'),
                ],
              ),
            ),
            // --- TabBarView ---
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildCompanyList(controller, 'pending'),
                  _buildCompanyList(controller, 'accepted'),
                  _buildCompanyList(controller, 'rejected'),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

// --- StatefulWidget for the Card (Manages its own state) ---
class _StatefulCompanyCard extends StatefulWidget {
  final PendingCompany company;
  final AdminController controller;
  final Function(String, String?) onViewDocument;

  const _StatefulCompanyCard({
    required this.company,
    required this.controller,
    required this.onViewDocument,
  });

  @override
  State<_StatefulCompanyCard> createState() => _StatefulCompanyCardState();
}

class _StatefulCompanyCardState extends State<_StatefulCompanyCard> {
  bool _isProcessing = false;

  Future<void> _approve() async {
    setState(() => _isProcessing = true);
    bool success = await widget.controller.approveCompany(widget.company.id);
    if (!success && mounted) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to approve: ${widget.controller.errorMessage}'),
          backgroundColor: rejectedColor,
        ),
      );
    }
  }

  Future<void> _reject() async {
    bool confirmReject =
        await showDialog<bool>(
          context: context,
          builder:
              (dialogContext) => AlertDialog(
                title: const Text('Confirm Rejection'),
                content: Text(
                  'Are you sure you want to reject ${widget.company.name}?',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext, false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    style: TextButton.styleFrom(foregroundColor: rejectedColor),
                    onPressed: () => Navigator.pop(dialogContext, true),
                    child: const Text('Reject'),
                  ),
                ],
              ),
        ) ??
        false;

    if (!confirmReject) return;

    setState(() => _isProcessing = true);
    bool success = await widget.controller.rejectCompany(widget.company.id);
    if (!success && mounted) {
      setState(() => _isProcessing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to reject: ${widget.controller.errorMessage}'),
          backgroundColor: rejectedColor,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const MaterialColor statusColor = pendingColor;
    const IconData statusIcon = Icons.hourglass_top_rounded;

    return Opacity(
      opacity: _isProcessing ? 0.5 : 1.0,
      child: IgnorePointer(
        ignoring: _isProcessing,
        child: Container(
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: statusColor.withOpacity(0.3),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Status Bar
              Container(
                width: 8,
                constraints: const BoxConstraints(minHeight: 180),
                decoration: const BoxDecoration(
                  color: statusColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                ),
              ),
              // 2. Main Content Area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header and Status Icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              widget.company.name,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: sidebarColor,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(statusIcon, color: statusColor, size: 28),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.company.email,
                        style: TextStyle(
                          color: Colors.blueGrey.shade700,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 12),

                      // Document Chips (NOW DYNAMIC)
                      const Text(
                        'Uploaded Documents:',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      widget.company.documentUrls.isEmpty
                          ? Text(
                            'No documents found in database.',
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontStyle: FontStyle.italic,
                              fontSize: 12,
                            ),
                          )
                          : Wrap(
                            spacing: 8.0,
                            runSpacing: 4.0,
                            children:
                                widget.company.documentUrls.entries.map((
                                  entry,
                                ) {
                                  final docName =
                                      entry
                                          .key; // e.g., "Registration Certificate"
                                  final docUrl =
                                      entry.value; // The Firebase Storage URL
                                  return ActionChip(
                                    elevation: 1,
                                    backgroundColor: Colors.blue.shade50,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    label: Text(
                                      docName,
                                      style: TextStyle(
                                        color: Colors.blue.shade800,
                                        fontSize: 12,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    avatar: Icon(
                                      docName.toLowerCase().endsWith('.pdf')
                                          ? Icons.picture_as_pdf_rounded
                                          : Icons.image_rounded,
                                      size: 16,
                                      color: Colors.blue.shade700,
                                    ),
                                    // ===>>> THIS NOW CALLS THE UPDATED FUNCTION <<<===
                                    onPressed:
                                        () => widget.onViewDocument(
                                          docName,
                                          docUrl,
                                        ),
                                  );
                                }).toList(),
                          ),

                      // Action Buttons
                      const Divider(height: 30),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Reject Button
                          OutlinedButton.icon(
                            icon:
                                _isProcessing
                                    ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                    : const Icon(Icons.close_rounded, size: 18),
                            label: const Text('REJECT'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: rejectedColor.shade700,
                              side: BorderSide(color: rejectedColor.shade300),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            onPressed: _reject,
                          ),

                          const SizedBox(width: 12),

                          // Approve Button
                          ElevatedButton.icon(
                            icon:
                                _isProcessing
                                    ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: Colors.white,
                                      ),
                                    )
                                    : const Icon(
                                      Icons.check_circle_outline_rounded,
                                      color: Colors.white,
                                      size: 18,
                                    ),
                            label: const Text('APPROVE'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: acceptedColor.shade600,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 10,
                              ),
                            ),
                            onPressed: _approve,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}