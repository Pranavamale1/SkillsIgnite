// // ignore_for_file: deprecated_member_use

// import 'dart:developer';

// import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
// import 'package:flutter/material.dart';
// // import 'package:educourse/view/hackathon_management_screen.dart ';

// // --------------------------------------------------------------------------
// // 1. UNSTOP COLOR THEME DEFINITIONS
// // --------------------------------------------------------------------------

// // Branding/Primary Color (Dark Navy/Unstop Blue) - Used for text, icons, primary buttons
// const Color unstopPrimaryDark = Color(0xFF163968);

// // Accent/Selected Item Color (Light Mint Green - from Internships card)
// const Color unstopAccentGreen = Color(0xFFB7E4C7);

// // General Background/Canvas
// const Color unstopBackgroundWhite = Color(0xFFFFFFFF);

// // Old sidebar color (kept for reference, but won't be used)
// // const Color sidebarColor = Color(0xFF152A4A);

// // --- DRAWER HELPER WIDGET ---

// class _DrawerItem extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//   final bool isSelected;

//   const _DrawerItem({
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     this.isSelected = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
//       decoration: BoxDecoration(
//         // Use the light green accent color for selected state
//         color:
//             isSelected
//                 ? unstopAccentGreen.withOpacity(0.8)
//                 : Colors.transparent,
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: ListTile(
//         selected: isSelected,
//         // Hover/focus colors should now be a light accent against the white drawer
//         hoverColor: unstopAccentGreen.withOpacity(0.5),
//         focusColor: unstopAccentGreen.withOpacity(0.5),

//         leading: Icon(
//           icon,
//           // Icons are dark blue, but the selected icon is the primary dark blue
//           color: isSelected ? unstopPrimaryDark : Colors.grey.shade700,
//           size: 24,
//         ),
//         title: Text(
//           title,
//           style: TextStyle(
//             // All text is the primary dark color
//             color: unstopPrimaryDark,
//             fontSize: 16,
//             fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
//           ),
//         ),
//         onTap: onTap,
//         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
//       ),
//     );
//   }
// }

// // --- ADMIN APP DRAWER COMPONENT (AdminDrawer) ---

// class AdminDrawer extends StatelessWidget {
//   final List<Map<String, dynamic>> drawerNavItems;
//   final String selectedRoute;
//   final Function(String) onItemTap;

//   const AdminDrawer({
//     super.key,
//     required this.drawerNavItems,
//     required this.selectedRoute,
//     required this.onItemTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Change Drawer background to solid White
//     return Drawer(
//       backgroundColor: unstopBackgroundWhite,
//       child: Container(
//         // Removed BackdropFilter and dark opacity color for a clean white look
//         color: unstopBackgroundWhite,
//         child: ListView(
//           padding: EdgeInsets.zero,
//           children: <Widget>[
//             // --- Drawer Header ---
//             Container(
//               height: 180,
//               padding: const EdgeInsets.only(
//                 left: 20,
//                 top: 40,
//                 bottom: 20,
//                 right: 20,
//               ),
//               // Use solid dark blue for the header
//               decoration: const BoxDecoration(
//                 color: unstopPrimaryDark,
//                 border: Border(
//                   bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
//                 ),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.end,
//                 children: [
//                   CircleAvatar(
//                     radius: 30,
//                     // Use the accent color for the avatar background
//                     backgroundColor: unstopAccentGreen,
//                     // Icon color is the primary dark blue
//                     child: Icon(
//                       Icons.shield,
//                       color: unstopPrimaryDark,
//                       size: 36,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   const Text(
//                     'Admin Portal',
//                     style: TextStyle(
//                       color: Colors.white, // Keep text white against dark blue
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   const Text(
//                     'Quick Access Menu',
//                     style: TextStyle(color: Colors.white70, fontSize: 12),
//                   ),
//                 ],
//               ),
//             ),

//             // --- Menu Items ---
//             ...drawerNavItems.map((item) {
//               final isLogout = item['route'] == 'Logout';
//               final isSelected = selectedRoute == item['route'];

//               Widget drawerItem = _DrawerItem(
//                 icon: item['icon'] as IconData,
//                 title: item['route'] as String,
//                 isSelected: isSelected,
//                 onTap: () => onItemTap(item['route']),
//               );

//               if (isLogout) {
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Divider(
//                       // Use a light gray divider on a white background
//                       color: Color(0xFFE0E0E0),
//                       indent: 20,
//                       endIndent: 20,
//                     ),
//                     drawerItem,
//                   ],
//                 );
//               }
//               return drawerItem;
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

// // =======================================================
// // ADMIN DASHBOARD HOST SCREEN (Color Theme Applied)
// // =======================================================

// class AdminDashboardHostScreen extends StatefulWidget {
//   const AdminDashboardHostScreen({super.key});

//   @override
//   State<AdminDashboardHostScreen> createState() =>
//       _AdminDashboardHostScreenState();
// }

// class _AdminDashboardHostScreenState extends State<AdminDashboardHostScreen> {
//   String _currentScreen = 'Dashboard';

//   final List<Map<String, dynamic>> _drawerNavItems = const [
//     {'icon': Icons.work, 'route': 'Jobs'},
//     {'icon': Icons.emoji_events, 'route': 'Hackathons'},
//     {'icon': Icons.chat, 'route': 'Queries'},
//     {'icon': Icons.bar_chart, 'route': 'Reports'},
//     {'icon': Icons.settings, 'route': 'Settings'},
//     // Add Logout item to test divider logic
//     {'icon': Icons.logout, 'route': 'Logout'},
//   ];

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
//     } else if (route == 'Logout') {
//       log("logout Button Pressed");
//       // Handle actual logout logic here, e.g., show dialog or navigate to login
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(const SnackBar(content: Text('Logging out...')));
//       setState(() {
//         _currentScreen = 'Dashboard'; // Reset to Dashboard after 'logout'
//       });
//     } else {
//       setState(() {
//         _currentScreen = route;
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Switched to $route content')));
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: unstopBackgroundWhite, // Set main background to white
//       appBar: AppBar(
//         title: Text(
//           'Admin Portal: $_currentScreen',
//           // Title is dark blue
//           style: const TextStyle(color: unstopPrimaryDark),
//         ),
//         backgroundColor: unstopBackgroundWhite, // AppBar is white
//         foregroundColor: unstopPrimaryDark, // Icons/Drawer button are dark blue
//         elevation: 0.5, // Subtle shadow for the app bar
//       ),
//       drawer: AdminDrawer(
//         drawerNavItems: _drawerNavItems,
//         selectedRoute: _currentScreen,
//         onItemTap: _handleDrawerTap,
//       ),
//       body: Center(
//         child: Text(
//           'Current Dashboard Content: $_currentScreen',
//           style: const TextStyle(color: unstopPrimaryDark),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: deprecated_member_use
// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// --------------------------------------------------------------------------
// 1. UNSTOP COLOR THEME DEFINITIONS
// --------------------------------------------------------------------------

const Color unstopPrimaryDark = Color(0xFF163968);
const Color unstopAccentGreen = Color(0xFFB7E4C7);
const Color unstopBackgroundWhite = Color(0xFFFFFFFF);
const Color unstopHoverGray = Color(0xFFF5F5F5);
const Color unstopBorderGray = Color(0xFFE8E8E8);
const Color unstopDanger = Color(0xFFD32F2F);

// --- DRAWER HELPER WIDGET ---

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isSelected;
  final bool isDanger;

  const _DrawerItem({
    required this.icon,
    required this.title,
    required this.onTap,
    this.isSelected = false,
    this.isDanger = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: BoxDecoration(
        color:
            isSelected
                ? unstopAccentGreen.withOpacity(0.8)
                : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        selected: isSelected,
        hoverColor: unstopAccentGreen.withOpacity(0.5),
        focusColor: unstopAccentGreen.withOpacity(0.5),
        leading: Icon(
          icon,
          color:
              isDanger
                  ? unstopDanger
                  : isSelected
                  ? unstopPrimaryDark
                  : Colors.grey.shade700,
          size: 24,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: unstopPrimaryDark,
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
      ),
    );
  }
}

// --- ADMIN APP DRAWER COMPONENT (AdminDrawer) ---

class AdminDrawer extends StatelessWidget {
  final List<Map<String, dynamic>> drawerNavItems;
  final String selectedRoute;
  final Function(String) onItemTap;

  const AdminDrawer({
    super.key,
    required this.drawerNavItems,
    required this.selectedRoute,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: unstopBackgroundWhite,
      child: Container(
        color: unstopBackgroundWhite,
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            // Drawer Header
            Container(
              height: 180,
              padding: const EdgeInsets.only(
                left: 20,
                top: 40,
                bottom: 20,
                right: 20,
              ),
              decoration: const BoxDecoration(
                color: unstopPrimaryDark,
                border: Border(
                  bottom: BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: unstopAccentGreen,
                    child: Icon(
                      Icons.shield,
                      color: unstopPrimaryDark,
                      size: 36,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Admin Portal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'Quick Access Menu',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),

            // Separator line after header
            Container(
              height: 1,
              color: unstopBorderGray,
              margin: const EdgeInsets.symmetric(horizontal: 12),
            ),

            // Menu Items with separator before Logout and About Us
            ...drawerNavItems.map((item) {
              final isLogout = item['route'] == 'Logout';
              final isAboutUs = item['route'] == 'About Us';
              final isSelected = selectedRoute == item['route'];

              if (isLogout || isAboutUs) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 1,
                      color: unstopBorderGray,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                    ),
                    _DrawerItem(
                      icon: item['icon'] as IconData,
                      title: item['route'] as String,
                      isSelected: isSelected,
                      isDanger: isLogout,
                      onTap: () => onItemTap(item['route']),
                    ),
                  ],
                );
              }

              return _DrawerItem(
                icon: item['icon'] as IconData,
                title: item['route'] as String,
                isSelected: isSelected,
                onTap: () => onItemTap(item['route']),
              );
            }).toList(),

            const SizedBox(height: 12),

            // Version display at bottom
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                decoration: BoxDecoration(
                  color: unstopAccentGreen.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: unstopAccentGreen.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: unstopPrimaryDark,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Version 1.0.0',
                        style: GoogleFonts.poppins(
                          color: unstopPrimaryDark,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// ADMIN DASHBOARD HOST SCREEN
// =======================================================

class AdminDashboardHostScreen extends StatefulWidget {
  const AdminDashboardHostScreen({super.key});

  @override
  State<AdminDashboardHostScreen> createState() =>
      _AdminDashboardHostScreenState();
}

class _AdminDashboardHostScreenState extends State<AdminDashboardHostScreen> {
  String _currentScreen = 'Dashboard';

  final List<Map<String, dynamic>> _drawerNavItems = const [
    {'icon': Icons.work, 'route': 'Jobs'},
    {'icon': Icons.emoji_events, 'route': 'Hackathons'},
    {'icon': Icons.chat, 'route': 'Queries'},
    {'icon': Icons.bar_chart, 'route': 'Reports'},
    {'icon': Icons.settings, 'route': 'Settings'},
    {'icon': Icons.info_outline, 'route': 'About Us'}, // Added About Us
    {'icon': Icons.logout, 'route': 'Logout'}, // Added Logout
  ];

  void _handleDrawerTap(String route) {
    Navigator.pop(context);

    if (route == 'Hackathons') {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const HackathonManagementScreen(),
        ),
      );

      setState(() {
        _currentScreen = route;
      });
    } else if (route == 'About Us') {
      log("About Us Button Pressed");
      _showAboutUsDialog();
    } else if (route == 'Logout') {
      log("logout Button Pressed");
      _showLogoutConfirmDialog();
    } else {
      setState(() {
        _currentScreen = route;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Switched to $route content')));
      });
    }
  }

  void _showAboutUsDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('About Us'),
            content: const Text(
              'Educourse Admin Portal: A platform to securely manage jobs, hackathons, queries and reports.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
    );
  }

  void _showLogoutConfirmDialog() {
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Logout'),
            content: const Text('Are you sure you want to logout?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Logging out...')),
                  );
                  // TODO: add actual logout logic here
                },
                child: const Text('Logout'),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: unstopBackgroundWhite,
      appBar: AppBar(
        title: Text(
          'Admin Portal: $_currentScreen',
          style: const TextStyle(color: unstopPrimaryDark),
        ),
        backgroundColor: unstopBackgroundWhite,
        foregroundColor: unstopPrimaryDark,
        elevation: 0.5,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: unstopBorderGray),
        ),
        iconTheme: const IconThemeData(color: unstopPrimaryDark),
      ),
      drawer: AdminDrawer(
        drawerNavItems: _drawerNavItems,
        selectedRoute: _currentScreen,
        onItemTap: _handleDrawerTap,
      ),
      body: Center(
        child: Text(
          'Current Dashboard Content: $_currentScreen',
          style: const TextStyle(color: unstopPrimaryDark),
        ),
      ),
    );
  }
}
