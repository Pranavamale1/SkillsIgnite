import 'package:educourse/AdminLogin/view/dashboard_overview_content_screen.dart';
import 'package:flutter/material.dart';


// --------------------------------------------------------------------------
// 1. UNSTOP COLOR THEME DEFINITIONS
// --------------------------------------------------------------------------

// Branding/Primary Color (Dark Navy/Unstop Blue) - Used for text, icons, and primary accents
const Color unstopPrimaryDark = Color(0xFF000B4D);

// Accent/Selected Item Color (Bright Blue/Branding Accent - used on the bottom bar)
const Color unstopBottomBarAccent = Color(0xFF007BFF); // A clear, distinct blue for selected icons

// Accent Color from previous response (Internships card color)
const Color unstopAccentGreen = Color(0xFFB7E4C7); 

// General Background/Canvas
const Color unstopBackgroundWhite = Color(0xFFFFFFFF);

// -----------------------------------------------------------------------------
// --- REUSABLE BOTTOM NAVIGATION BAR COMPONENT (Themed) ---
// -----------------------------------------------------------------------------
class BottomNavigationBarComponent extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<Map<String, dynamic>> navItems;

  const BottomNavigationBarComponent({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.navItems, required Color sidebarColor,
  });

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      // Selected items use the dark primary color for a clean, branded look
      selectedItemColor: unstopPrimaryDark, 
      // Unselected icons use a standard gray
      unselectedItemColor: Colors.grey.shade600,
      // Font size of labels
      selectedFontSize: 12,
      unselectedFontSize: 12,
      // Bar background is white
      backgroundColor: unstopBackgroundWhite,
      type: BottomNavigationBarType.fixed,
      items: navItems.map((item) {
        return BottomNavigationBarItem(
          icon: Icon(item['icon'] as IconData),
          label: item['label'] as String,
        );
      }).toList(),
    );
  }
}

// -----------------------------------------------------------------------------
// --- MAIN APPLICATION WIDGET (Themed) ---
// -----------------------------------------------------------------------------

final List<Map<String, dynamic>> _adminNavItems = [
  {
    'route': 'Unstop', // Renamed route to match branding
    'icon': Icons.home_filled, // Changed icon to home
    'label': 'Unstop',
    'body': const DashboardOverviewContent(), 
  },
  {
    'route': 'Internships',
    'icon': Icons.work_outline_rounded,
    'label': 'Internships',
    'body': const Center(child: Text("Internships Screen", style: TextStyle(fontSize: 24))),
  },
  {
    'route': 'Jobs',
    'icon': Icons.business_center_rounded,
    'label': 'Jobs',
    'body': const Center(child: Text("Jobs Screen", style: TextStyle(fontSize: 24))),
  },
  {
    'route': 'Competitions',
    'icon': Icons.emoji_events_rounded,
    'label': 'Competitions',
    'body': const Center(child: Text("Competitions Screen", style: TextStyle(fontSize: 24))),
  },
  // Adding the fifth item from the original image bottom bar
  {
    'route': 'Mentorships',
    'icon': Icons.people_alt_rounded,
    'label': 'Mentorships',
    'body': const Center(child: Text("Mentorships Screen", style: TextStyle(fontSize: 24))),
  },
];


class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Unstop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Set primary swatch to the dark blue for consistent default colors
        primarySwatch: MaterialColor(unstopPrimaryDark.value, {
          50: unstopPrimaryDark.withOpacity(0.1),
          100: unstopPrimaryDark.withOpacity(0.2),
          500: unstopPrimaryDark,
          900: unstopPrimaryDark,
        }),
        scaffoldBackgroundColor: unstopBackgroundWhite, // Light background for content
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0; 

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentRoute = _adminNavItems[_selectedIndex]['route'] as String;
    final currentBody = _adminNavItems[_selectedIndex]['body'] as Widget;

    final bottomNavItems = _adminNavItems.map((item) => {
      'icon': item['icon'], 
      'label': item['label']
    }).toList();

    return Scaffold(
      // Main background is white
      backgroundColor: unstopBackgroundWhite,
      appBar: AppBar(
        // Title text uses the brand's dark color
        title: Text(
          currentRoute, 
          style: const TextStyle(color: unstopPrimaryDark, fontWeight: FontWeight.w600),
        ),
        // AppBar is pure white
        backgroundColor: unstopBackgroundWhite,
        // Icons and buttons use the brand's dark color
        foregroundColor: unstopPrimaryDark,
        // Remove shadow for a flatter, cleaner look
        elevation: 0.0, 
        // Add a search bar placeholder consistent with the image
        actions: [
          IconButton(
            icon: const Icon(Icons.search), 
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          // User profile icon placeholder
          const CircleAvatar(
            backgroundColor: unstopAccentGreen,
            radius: 16,
            child: Icon(Icons.person, size: 20, color: unstopPrimaryDark),
          ),
          const SizedBox(width: 16),
        ]
      ),
      // The body changes based on the selected index
      body: currentBody, 
      
      // Themed Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBarComponent(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        navItems: bottomNavItems, sidebarColor:unstopPrimaryDark,
      ),
    );
  }
}