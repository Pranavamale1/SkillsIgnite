// // import 'dart:io';

// // import 'package:educourse/view/profile.dart';
// // import 'package:educourse/view/adminSetting_Screen.dart';
// // import 'package:educourse/view/job_management_screen.dart';
// // import 'package:educourse/view/queries_management_screen.dart';
// // import 'package:educourse/view/report_screen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:educourse/view/hackathon_management_screen.dart ';
// // import 'package:educourse/view/admin_app_drawer.dart';
// // import 'package:educourse/view/company_management_screen.dart';
// // import 'package:educourse/view/dashboard_overview_content_screen.dart';
// // import 'package:educourse/view/freeLancering_platfrom.dart';
// // import 'package:educourse/view/admin_dashboard_view.dart';
// // import 'package:educourse/view/company_approval_screen.dart';
// // import 'package:educourse/view/notification_screen.dart';
// // import 'package:educourse/view/student_management.dart';
// // import 'package:image_picker/image_picker.dart';

// // // Add FirebaseAuth for current user email
// // import 'package:firebase_auth/firebase_auth.dart';

// // const Color sidebarColor = Color(0xFF152A4A); // Deep Navy Blue
// // const MaterialColor primaryColor = Colors.blue;

// // class DashboardView extends StatefulWidget {
// //   const DashboardView({super.key});

// //   @override
// //   State<DashboardView> createState() => _DashboardViewState();
// // }

// // class _DashboardViewState extends State<DashboardView> {
// //   String _currentScreen = 'Dashboard';
// //   ImagePicker imagePicker = ImagePicker();
// //   XFile? selectedImageFile;

// //   final List<Map<String, dynamic>> _drawerNavItems = const [
// //     {
// //       'route': 'Jobs',
// //       'icon': Icons.work_rounded,
// //       'title': [Color(0xFF8B5CF6), Color(0xFFEC4899)],
// //     },
// //     {
// //       'route': 'Hackathons',
// //       'icon': Icons.emoji_events_rounded,
// //       'title': [Color(0xFFF59E0B), Color(0xFFF97316)],
// //     },
// //     {
// //       'route': 'Queries',
// //       'icon': Icons.chat_rounded,
// //       'title': [Color(0xFFEF4444), Color(0xFFF97316)],
// //     },
// //     {
// //       'route': 'Reports',
// //       'icon': Icons.analytics_rounded,
// //       'title': [Color(0xFF6366F1), Color(0xFF3B82F6)],
// //     },
// //     {
// //       'route': 'Settings',
// //       'icon': Icons.settings_rounded,
// //       'title': [Color(0xFF64748B), Color(0xFF475569)],
// //     },
// //   ];

// //   final List<Map<String, dynamic>> _bottomNavItems = const [
// //     {'route': 'Overview', 'icon': Icons.dashboard, 'label': 'Dashboard'},
// //     {
// //       'route': 'Student Management',
// //       'icon': Icons.school_outlined,
// //       'label': 'Student',
// //     },
// //     {
// //       'route': 'Company Approvals',
// //       'icon': Icons.verified_user,
// //       'label': 'Approvals',
// //     },
// //     {
// //       'route': 'Company Management',
// //       'icon': Icons.business,
// //       'label': 'Companies',
// //     },
// //     {
// //       'route': 'freelancing',
// //       'icon': Icons.attach_money_outlined,
// //       'label': 'freelancing',
// //     },
// //   ];

// //   String _selectedRoute = 'Overview';

// //   void _onDrawerItemTap(String route) {
// //     Navigator.pop(context);
// //     if (_bottomNavItems.any((item) => item['route'] == route)) {
// //       setState(() {
// //         _selectedRoute = route;
// //       });
// //     } else {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(
// //           content: Text(
// //             'Drawer Action: Executing separate function for $route',
// //           ),
// //         ),
// //       );
// //     }
// //   }

// //   void _onBottomBarItemTap(int index) {
// //     setState(() {
// //       _selectedRoute = _bottomNavItems[index]['route'];
// //     });
// //   }

// //   Widget _getScreenContent() {
// //     switch (_selectedRoute) {
// //       case 'Overview':
// //         return const DashboardOverviewContent(key: ValueKey('Overview'));
// //       case 'Student Management':
// //         return const StudentManagementScreen();
// //       case 'Company Approvals':
// //         return const CompanyApprovalScreen();
// //       case 'Company Management':
// //         return const CompanyManagementScreen();
// //       case 'freelancing':
// //         return const FreelanceManagementScreen();
// //       case 'Settings':
// //         return const Center(
// //           child: Text("Settings Panel (WIP)", style: TextStyle(fontSize: 24)),
// //         );
// //       default:
// //         return const DashboardOverviewContent(key: ValueKey('Overview'));
// //     }
// //   }

// //   int get _currentIndex {
// //     final route = _selectedRoute;
// //     final index = _bottomNavItems.indexWhere((item) => item['route'] == route);
// //     return index >= 0 ? index : 0;
// //   }

// //   void _handleDrawerTap(String route) {
// //     Navigator.pop(context);
// //     if (route == 'Hackathons') {
// //       Navigator.of(context).push(
// //         MaterialPageRoute(
// //           builder: (context) => const HackathonManagementScreen(),
// //         ),
// //       );
// //       setState(() {
// //         _currentScreen = route;
// //       });
// //     } else if (route == 'Jobs') {
// //       Navigator.of(context).push(
// //         MaterialPageRoute(builder: (context) => const JobManagementScreen()),
// //       );
// //     } else if (route == 'Queries') {
// //       Navigator.of(context).push(
// //         MaterialPageRoute(
// //           builder: (context) => const QueriesManagementScreen(),
// //         ),
// //       );
// //     } else if (route == 'Reports') {
// //       Navigator.of(context).push(
// //         MaterialPageRoute(builder: (context) => const QueriesReportScreen()),
// //       );
// //     } else if (route == 'Settings') {
// //       Navigator.of(context).push(
// //         MaterialPageRoute(builder: (context) => const AdminSettingsScreen()),
// //       );
// //     } else {
// //       setState(() {
// //         _currentScreen = route;
// //         ScaffoldMessenger.of(
// //           context,
// //         ).showSnackBar(SnackBar(content: Text('Switched to $route content')));
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final bool showBottomBar = MediaQuery.of(context).size.width < 600;

// //     return Scaffold(
// //       backgroundColor: Colors.grey.shade100,
// //       appBar: AppBar(
// //         title: Text(
// //           _selectedRoute,
// //           style: const TextStyle(
// //             color: Colors.white,
// //             fontWeight: FontWeight.bold,
// //             fontSize: 24,
// //           ),
// //         ),
// //         backgroundColor: sidebarColor,
// //         foregroundColor: Colors.white,
// //         elevation: 0,
// //         actions: [
// //           IconButton(
// //             icon: const Icon(
// //               Icons.notifications,
// //               color: Colors.white,
// //               size: 30,
// //             ),
// //             onPressed: () {
// //               Navigator.push(
// //                 context,
// //                 MaterialPageRoute(
// //                   builder: (context) => const NotificationsScreen(),
// //                 ),
// //               );
// //             },
// //           ),
// //           Container(
// //             // ignore: sort_child_properties_last
// //             child: GestureDetector(
// //               onTap: () async {
// //                 String currentUserEmail =
// //                     FirebaseAuth.instance.currentUser?.email ?? '';

// //                 final updatedImage = await Navigator.push(
// //                   context,
// //                   MaterialPageRoute(
// //                     builder:
// //                         (context) =>
// //                             AdminProfileScreen(userEmail: currentUserEmail),
// //                   ),
// //                 );

// //                 if (updatedImage != null) {
// //                   setState(() {
// //                     selectedImageFile = updatedImage;
// //                   });
// //                 }
// //               },
// //               child: ClipRRect(
// //                 borderRadius: BorderRadius.circular(30),
// //                 child:
// //                     (selectedImageFile == null)
// //                         ? Image.asset(
// //                           "assets/admin_avtar_images/profile_pic_avter.webp",
// //                           fit: BoxFit.cover,
// //                         )
// //                         : Image.file(
// //                           File(selectedImageFile!.path),
// //                           fit: BoxFit.cover,
// //                         ),
// //               ),
// //             ),
// //             height: 42,
// //             width: 42,
// //           ),
// //           const SizedBox(width: 20),
// //         ],
// //       ),
// //       drawer: AdminDrawer(
// //         drawerNavItems: _drawerNavItems,
// //         selectedRoute: _selectedRoute,
// //         onItemTap: _handleDrawerTap,
// //       ),
// //       body: _getScreenContent(),
// //       bottomNavigationBar:
// //           showBottomBar
// //               ? BottomNavigationBarComponent(
// //                 currentIndex: _currentIndex,
// //                 onTap: _onBottomBarItemTap,
// //                 navItems: _bottomNavItems,
// //                 sidebarColor: sidebarColor,
// //               )
// //               : null,
// //     );
// //   }
// // }

// import 'dart:developer';
// import 'dart:io';

// import 'package:educourse/AdminLogin/view/profile.dart';
// import 'package:educourse/AdminLogin/view/adminSetting_Screen.dart';
// import 'package:educourse/AdminLogin/view/job_management_screen.dart';
// import 'package:educourse/AdminLogin/view/queries_management_screen.dart';
// import 'package:educourse/AdminLogin/view/report_screen.dart';
// import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
// import 'package:educourse/AdminLogin/view/admin_app_drawer.dart';
// import 'package:educourse/AdminLogin/view/company_management_screen.dart';
// import 'package:educourse/AdminLogin/view/dashboard_overview_content_screen.dart';
// import 'package:educourse/AdminLogin/view/freeLancering_platfrom.dart';
// import 'package:educourse/AdminLogin/view/admin_dashboard_view.dart';
// import 'package:educourse/AdminLogin/view/company_approval_screen.dart';
// import 'package:educourse/AdminLogin/view/notification_screen.dart';
// import 'package:educourse/AdminLogin/view/student_management.dart';
// import 'package:image_picker/image_picker.dart';

// // Add FirebaseAuth for current user email
// import 'package:firebase_auth/firebase_auth.dart';

// const Color sidebarColor = Color(0xFF152A4A); // Deep Navy Blue
// const MaterialColor primaryColor = Colors.blue;

// class DashboardView extends StatefulWidget {
//   const DashboardView({super.key});

//   @override
//   State<DashboardView> createState() => _DashboardViewState();
// }

// class _DashboardViewState extends State<DashboardView> {
//   String _currentScreen = 'Dashboard';
//   String? profileImageUrl; // store Firebase Storage download URL of profile pic

//   final List<Map<String, dynamic>> _drawerNavItems = const [
//     {
//       'route': 'Jobs',
//       'icon': Icons.work_rounded,
//       'title': [Color(0xFF8B5CF6), Color(0xFFEC4899)],
//     },
//     {
//       'route': 'Hackathons',
//       'icon': Icons.emoji_events_rounded,
//       'title': [Color(0xFFF59E0B), Color(0xFFF97316)],
//     },
//     {
//       'route': 'Queries',
//       'icon': Icons.chat_rounded,
//       'title': [Color(0xFFEF4444), Color(0xFFF97316)],
//     },
//     {
//       'route': 'Reports',
//       'icon': Icons.analytics_rounded,
//       'title': [Color(0xFF6366F1), Color(0xFF3B82F6)],
//     },
//     {
//       'route': 'Settings',
//       'icon': Icons.settings_rounded,
//       'title': [Color(0xFF64748B), Color(0xFF475569)],
//     },
//   ];

//   final List<Map<String, dynamic>> _bottomNavItems = const [
//     {'route': 'Overview', 'icon': Icons.dashboard, 'label': 'Dashboard'},
//     {
//       'route': 'Student Management',
//       'icon': Icons.school_outlined,
//       'label': 'Student',
//     },
//     {
//       'route': 'Company Approvals',
//       'icon': Icons.verified_user,
//       'label': 'Approvals',
//     },
//     {
//       'route': 'Company Management',
//       'icon': Icons.business,
//       'label': 'Companies',
//     },
//     {
//       'route': 'freelancing',
//       'icon': Icons.attach_money_outlined,
//       'label': 'freelancing',
//     },
//   ];

//   String _selectedRoute = 'Overview';

//   void _onDrawerItemTap(String route) {
//     Navigator.pop(context);
//     if (_bottomNavItems.any((item) => item['route'] == route)) {
//       setState(() {
//         _selectedRoute = route;
//       });
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             'Drawer Action: Executing separate function for $route',
//           ),
//         ),
//       );
//     }
//   }

//   void _onBottomBarItemTap(int index) {
//     setState(() {
//       _selectedRoute = _bottomNavItems[index]['route'];
//     });
//   }

//   Widget _getScreenContent() {
//     switch (_selectedRoute) {
//       case 'Overview':
//         return const DashboardOverviewContent(key: ValueKey('Overview'));
//       case 'Student Management':
//         return const StudentManagementScreen();
//       case 'Company Approvals':
//         return const CompanyApprovalScreen();
//       case 'Company Management':
//         return const CompanyManagementScreen();
//       case 'freelancing':
//         return const FreelanceManagementScreen();
//       case 'Settings':
//         return const Center(
//           child: Text("Settings Panel (WIP)", style: TextStyle(fontSize: 24)),
//         );
//       default:
//         return const DashboardOverviewContent(key: ValueKey('Overview'));
//     }
//   }

//   int get _currentIndex {
//     final route = _selectedRoute;
//     final index = _bottomNavItems.indexWhere((item) => item['route'] == route);
//     return index >= 0 ? index : 0;
//   }

//   void _handleDrawerTap(String route) {
//     Navigator.pop(context);
//     if (route == 'Hackathons') {
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) => const HackathonManagementScreen(),
//         ),
//       );
//       setState(() {
//         _currentScreen = route;
//       });
//     } else if (route == 'Jobs') {
//       Navigator.of(context).push(
//         MaterialPageRoute(builder: (context) => const JobManagementScreen()),
//       );
//     } else if (route == 'Queries') {
//       Navigator.of(context).push(
//         MaterialPageRoute(
//           builder: (context) => const QueriesManagementScreen(),
//         ),
//       );
//     } else if (route == 'Reports') {
//       Navigator.of(context).push(
//         MaterialPageRoute(builder: (context) => const QueriesReportScreen()),
//       );
//     } else if (route == 'Settings') {
//       Navigator.of(context).push(
//         MaterialPageRoute(builder: (context) => const AdminSettingsScreen()),
//       );
//     } else {
//       setState(() {
//         _currentScreen = route;
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Switched to $route content')));
//       });
//     }
//   }

//   // @override
//   // void initState() {
//   //   super.initState();
//   //   fetchProfileImageUrl();
//   // }

//   // void fetchProfileImageUrl() async {
//   //   final String email = "karan@gmail.com"; // or get from FirebaseAuth
//   //   final String imagePath = "profile_pictures/$email.jpg";
//   //   try {
//   //     String url =
//   //         await FirebaseStorage.instance
//   //             .ref()
//   //             .child(imagePath)
//   //             .getDownloadURL();
//   //     setState(() {
//   //       profileImageUrl = url;
//   //     });
//   //   } catch (e) {
//   //     print("No image found or access denied: $e");
//   //     // Optionally set to null or show default image
//   //     setState(() {
//   //       profileImageUrl = null;
//   //     });
//   //   }
//   // }
//   // String profileImageUrl = "";
//   @override
//   void initState() {
//     super.initState();
//     fetchProfileImageUrl();
//   }

//   void fetchProfileImageUrl() async {
//     final User? user = FirebaseAuth.instance.currentUser;
//     if (user == null) return;

//     final String email = user.email!;
//     final String imagePath = "profile_pictures/$email.jpg";
//     try {
//       String url =
//           await FirebaseStorage.instance
//               .ref()
//               .child(imagePath)
//               .getDownloadURL();
//       setState(() {
//         profileImageUrl = url;
//       });
//     } catch (e) {
//       print("No image found or access denied: $e");
//       setState(() {
//         profileImageUrl = null;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final bool showBottomBar = MediaQuery.of(context).size.width < 600;

//     return Scaffold(
//       backgroundColor: Colors.grey.shade100,
//       appBar: AppBar(
//         title: Text(
//           _selectedRoute,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 24,
//           ),
//         ),
//         backgroundColor: sidebarColor,
//         foregroundColor: Colors.white,
//         elevation: 0,
//         actions: [
//           IconButton(
//             icon: const Icon(
//               Icons.notifications,
//               color: Colors.white,
//               size: 30,
//             ),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const NotificationsScreen(),
//                 ),
//               );
//             },
//           ),
//           Container(
//             // ignore: sort_child_properties_last
//             child: GestureDetector(
//               onTap: () async {
//                 String currentUserEmail =
//                     FirebaseAuth.instance.currentUser?.email ?? '';

//                 final updatedImageUrl = await Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder:
//                         (context) =>
//                             AdminProfileScreen(userEmail: currentUserEmail),
//                   ),
//                 );

//                 log("UPDATED IMAGE URL: $updatedImageUrl");

//                 if (updatedImageUrl != null && updatedImageUrl is String) {
//                   setState(() {
//                     // Append timestamp to bust cache and force reload
//                     profileImageUrl =
//                         "$updatedImageUrl?${DateTime.now().millisecondsSinceEpoch}";
//                   });
//                 }
//               },
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(30),
//                 child:
//                     profileImageUrl == null
//                         ? Image.asset(
//                           "assets/admin_avtar_images/profile_pic_avter.webp",
//                           fit: BoxFit.cover,
//                         )
//                         : Image.network(
//                           profileImageUrl!,
//                           fit: BoxFit.cover,
//                           errorBuilder:
//                               (context, error, stackTrace) => Image.asset(
//                                 "assets/admin_avtar_images/profile_pic_avter.webp",
//                               ),
//                         ),
//               ),
//             ),
//             height: 42,
//             width: 42,
//           ),
//           const SizedBox(width: 20),
//         ],
//       ),
//       drawer: AdminDrawer(
//         drawerNavItems: _drawerNavItems,
//         selectedRoute: _selectedRoute,
//         onItemTap: _handleDrawerTap,
//       ),
//       body: _getScreenContent(),
//       bottomNavigationBar:
//           showBottomBar
//               ? BottomNavigationBarComponent(
//                 currentIndex: _currentIndex,
//                 onTap: _onBottomBarItemTap,
//                 navItems: _bottomNavItems,
//                 sidebarColor: sidebarColor,
//               )
//               : null,
//     );
//   }
// }

import 'dart:developer';
import 'package:educourse/AdminLogin/view/about_us.dart';
import 'package:educourse/AdminLogin/view/profile.dart';
import 'package:educourse/AdminLogin/view/adminSetting_Screen.dart';
import 'package:educourse/AdminLogin/view/job_management_screen.dart';
import 'package:educourse/AdminLogin/view/queries_management_screen.dart';
import 'package:educourse/AdminLogin/view/report_screen.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
import 'package:educourse/AdminLogin/view/admin_app_drawer.dart';
import 'package:educourse/AdminLogin/view/company_management_screen.dart';
import 'package:educourse/AdminLogin/view/dashboard_overview_content_screen.dart';
import 'package:educourse/AdminLogin/view/freeLancering_platfrom.dart';
import 'package:educourse/AdminLogin/view/company_approval_screen.dart';
import 'package:educourse/AdminLogin/view/notification_screen.dart';
import 'package:educourse/AdminLogin/view/student_management.dart';
import 'package:firebase_auth/firebase_auth.dart';

const Color sidebarColor = Color(0xFF152A4A);
const MaterialColor primaryColor = Colors.blue;

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});
  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  String? profileImageUrl;

  final List<Map<String, dynamic>> _drawerNavItems = const [
    {
      'route': 'Jobs',
      'icon': Icons.work_rounded,
      'title': [Color(0xFF8B5CF6), Color(0xFFEC4899)],
    },
    {
      'route': 'Hackathons',
      'icon': Icons.emoji_events_rounded,
      'title': [Color(0xFFF59E0B), Color(0xFFF97316)],
    },
    {
      'route': 'Queries',
      'icon': Icons.chat_rounded,
      'title': [Color(0xFFEF4444), Color(0xFFF97316)],
    },
    {
      'route': 'Reports',
      'icon': Icons.analytics_rounded,
      'title': [Color(0xFF6366F1), Color(0xFF3B82F6)],
    },
    {
      'route': 'Settings',
      'icon': Icons.settings_rounded,
      'title': [Color(0xFF64748B), Color(0xFF475569)],
    },
    {
      'route': 'AboutUs',
      'icon': Icons.handshake,
      'title': [Color(0xFF64748B), Color(0xFF475569)],
    },
  ];

  final List<Map<String, dynamic>> _bottomNavItems = const [
    {'route': 'Overview', 'icon': Icons.dashboard, 'label': 'Dashboard'},
    {
      'route': 'Student Management',
      'icon': Icons.school_outlined,
      'label': 'Student',
    },
    {
      'route': 'Company Approvals',
      'icon': Icons.verified_user,
      'label': 'Approvals',
    },
    {
      'route': 'Company Management',
      'icon': Icons.business,
      'label': 'Companies',
    },
    {
      'route': 'freelancing',
      'icon': Icons.attach_money_outlined,
      'label': 'freelancing',
    },
  ];

  String _selectedRoute = 'Overview';

  void _onBottomBarItemTap(int index) {
    setState(() {
      _selectedRoute = _bottomNavItems[index]['route'];
    });
  }

  Widget _getScreenContent() {
    switch (_selectedRoute) {
      case 'Overview':
        return const DashboardOverviewContent(key: ValueKey('Overview'));
      case 'Student Management':
        return const StudentManagementScreen();
      case 'Company Approvals':
        return const CompanyApprovalScreen();
      case 'Company Management':
        return const CompanyManagementScreen();
      case 'freelancing':
        return const FreelanceManagementScreen();
      case 'Settings':
        return const Center(
          child: Text("Settings Panel (WIP)", style: TextStyle(fontSize: 24)),
        );
      case 'AboutUs':
        return AboutUsPage();
      default:
        return const DashboardOverviewContent(key: ValueKey('Overview'));
    }
  }

  int get _currentIndex {
    final route = _selectedRoute;
    final index = _bottomNavItems.indexWhere((item) => item['route'] == route);
    return index >= 0 ? index : 0;
  }

  void _handleDrawerTap(String route) {
    Navigator.pop(context);
    if (_bottomNavItems.any((item) => item['route'] == route)) {
      setState(() {
        _selectedRoute = route;
      });
    } else {
      if (route == 'Hackathons') {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const HackathonManagementScreen(),
          ),
        );
      } else if (route == 'Jobs') {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const JobManagementScreen()),
        );
      } else if (route == 'Queries') {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const QueriesManagementScreen(),
          ),
        );
      } else if (route == 'Reports') {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const QueriesReportScreen()),
        );
      } else if (route == 'Settings') {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const AdminSettingsScreen()),
        );
      } else if (route == 'AboutUs') {
        Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (context) => AboutUsPage()));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Navigation to $route not fully implemented')),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fetchProfileImageUrl();
  }

  void fetchProfileImageUrl() async {
    final User? user = FirebaseAuth.instance.currentUser;
    if (user == null || user.email == null) {
      print("User not logged in or email is null.");
      return;
    }
    final String email = user.email!;
    final String imagePath = "profile_pictures/$email.jpg";
    try {
      String url =
          await FirebaseStorage.instance.ref(imagePath).getDownloadURL();
      if (mounted) {
        setState(() {
          profileImageUrl = url;
        });
      }
    } catch (e) {
      print("Error fetching profile image ($imagePath): $e");
      if (mounted) {
        setState(() {
          profileImageUrl = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool showBottomBar = MediaQuery.of(context).size.width < 600;
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          _selectedRoute,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: sidebarColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.notifications,
              color: Colors.white,
              size: 30,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NotificationsScreen(),
                ),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
            child: GestureDetector(
              onTap: () async {
                String currentUserEmail =
                    FirebaseAuth.instance.currentUser?.email ?? '';
                final updatedImageUrl = await Navigator.push<String?>(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            AdminProfileScreen(userEmail: currentUserEmail),
                  ),
                );
                if (mounted &&
                    updatedImageUrl != null &&
                    updatedImageUrl.isNotEmpty) {
                  setState(() {
                    profileImageUrl =
                        "$updatedImageUrl?t=${DateTime.now().millisecondsSinceEpoch}";
                    log(
                      "Profile image URL updated in Dashboard: $profileImageUrl",
                    );
                  });
                } else if (mounted && updatedImageUrl == '') {
                  setState(() {
                    profileImageUrl = null;
                  });
                  log("Profile image removed in Dashboard.");
                }
              },
              child: CircleAvatar(
                radius: 21,
                backgroundColor: Colors.white.withOpacity(0.2),
                backgroundImage:
                    (profileImageUrl != null && profileImageUrl!.isNotEmpty)
                        ? NetworkImage(profileImageUrl!)
                        : null,
                child:
                    (profileImageUrl == null || profileImageUrl!.isEmpty)
                        ? Image.asset(
                          "assets/admin_avtar_images/profile_pic_avter.webp",
                          fit: BoxFit.cover,
                        )
                        : null,
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      drawer: AdminDrawer(
        drawerNavItems: _drawerNavItems,
        selectedRoute: _selectedRoute,
        onItemTap: _handleDrawerTap,
      ),
      body: _getScreenContent(),
      bottomNavigationBar:
          showBottomBar
              ? BottomNavigationBarComponent(
                currentIndex: _currentIndex,
                onTap: _onBottomBarItemTap,
                navItems: _bottomNavItems,
                sidebarColor: sidebarColor,
              )
              : null,
    );
  }
}

class BottomNavigationBarComponent extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<Map<String, dynamic>> navItems;
  final Color sidebarColor;

  const BottomNavigationBarComponent({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.navItems,
    required this.sidebarColor,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      selectedItemColor: sidebarColor,
      unselectedItemColor: Colors.grey.shade600,
      selectedFontSize: 12,
      unselectedFontSize: 12,
      backgroundColor: Colors.white,
      type: BottomNavigationBarType.fixed,
      items:
          navItems
              .map(
                (item) => BottomNavigationBarItem(
                  icon: Icon(item['icon'] as IconData),
                  label: item['label'] as String,
                ),
              )
              .toList(),
    );
  }
}
