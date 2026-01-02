// import 'dart:async';
// import 'dart:math';

// import 'package:educourse/AdminLogin/view/adminSetting_Screen.dart';
// import 'package:educourse/AdminLogin/view/freeLancering_platfrom.dart';
// import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
// import 'package:educourse/AdminLogin/view/student_management.dart';
// import 'package:educourse/AdminLogin/view/total_companies_screen.dart';
// import 'package:educourse/AdminLogin/view/total_freelancingProject_screen.dart';
// import 'package:educourse/AdminLogin/view/total_hackathons_screen.dart';
// import 'package:educourse/AdminLogin/view/total_student_view.dart.dart';
// import 'package:flutter/material.dart';

// const Color sidebarColor = Color(0xFF152A4A); // Deep Navy Blue
// const MaterialColor primaryColor = Colors.blue;

// /// A dedicated widget for displaying the main content of the Dashboard Overview section.
// class DashboardOverviewContent extends StatefulWidget {
//   const DashboardOverviewContent({super.key});

//   @override
//   State<DashboardOverviewContent> createState() =>
//       _DashboardOverviewContentState();
// }

// class _DashboardOverviewContentState extends State<DashboardOverviewContent>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _animationController;
//   late Animation<double> _fadeAnimation;
//   late PageController _pageController;
//   Timer? _bannerTimer;
//   int _currentPage = 0;

//   final List<Map<String, String>> _bannerMessages = const [
//     {
//       'title': 'Welcome Back, Admin! 👋',
//       'subtitle': 'Review system health and key metrics below.',
//       'color1': '0xFF95B9F0',
//       'color2': '0xFF4373A2',
//     },
//     {
//       'title': 'Hackathon Alert! 🚀',
//       'subtitle': 'The "AI Challenge" ends in 48 hours. Check submissions now.',
//       'color1': '0xFFFF7043',
//       'color2': '0xFFF4511E',
//     },
//     {
//       'title': 'User Growth Strong 💪',
//       'subtitle': 'Enrollment up 4% since last month. Monitor success!',
//       'color1': '0xFF66BB6A',
//       'color2': '0xFF388E3C',
//     },
//   ];

//   @override
//   void initState() {
//     super.initState();

//     _animationController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 2000),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _animationController,
//       curve: Curves.easeOut,
//     );
//     _animationController.forward(from: 0.0);

//     _pageController = PageController(initialPage: 0);

//     _bannerTimer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
//       if (!mounted || !_pageController.hasClients) {
//         return;
//       }
//       if (_currentPage < _bannerMessages.length - 1) {
//         _currentPage++;
//       } else {
//         _currentPage = 0;
//       }
//       _pageController.animateToPage(
//         _currentPage,
//         duration: const Duration(milliseconds: 900),
//         curve: Curves.easeOutCubic,
//       );
//     });
//   }

//   // FIXED: Corrected function signature and logic to use routeName
//   void _quickNavigation(String routeName) {
//     switch (routeName) {
//       case 'Manage Students':
//         Navigator.of(context).push(
//           MaterialPageRoute(
//             builder: (context) => const StudentManagementScreen(),
//           ),
//         );
//         break;

//       case 'New Hackathon':
//         // Assuming this should go to the Hackathon creation/management screen
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const HackathonManagementScreen()),
//         );
//         break;

//       case 'View Projects':
//         // Mapped to the Freelance platform management screen
//         Navigator.of(context).push(
//           MaterialPageRoute(
//             builder: (context) => const FreelanceManagementScreen(),
//           ),
//         );
//         break;

//       case 'Settings':
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const AdminSettingsScreen()),
//         );
//         break;

//       default:
//         setState(() {
//           ScaffoldMessenger.of(
//             context,
//           ).showSnackBar(SnackBar(content: Text('Switched to $routeName content')));
//         });
//         break;
//     }
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _pageController.dispose();
//     _bannerTimer?.cancel();
//     super.dispose();
//   }

//   Widget _buildAnimatedSection({
//     required Widget child,
//     required double delayFactor,
//   }) {
//     final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _animationController,
//         curve: Interval(
//           delayFactor,
//           min(1.0, delayFactor + 0.5),
//           curve: Curves.easeOutCubic,
//         ),
//       ),
//     );

//     return AnimatedBuilder(
//       animation: _animationController,
//       builder: (context, childWidget) {
//         return Opacity(
//           opacity: animation.value,
//           child: Transform.translate(
//             offset: Offset(0, 100 * (1 - animation.value)),
//             child: childWidget,
//           ),
//         );
//       },
//       child: child,
//     );
//   }

//   Widget _buildBannerIndicator() {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.center,
//       children:
//           _bannerMessages.asMap().entries.map((entry) {
//             bool isCurrent = entry.key == _currentPage;
//             return AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               width: isCurrent ? 18.0 : 8.0,
//               height: 8.0,
//               margin: const EdgeInsets.symmetric(horizontal: 4.0),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(4),
//                 color: isCurrent ? sidebarColor : Colors.grey.shade400,
//               ),
//             );
//           }).toList(),
//     );
//   }

//   // --- MODIFIED _buildStatCard to use solid color background and white text ---
//   Widget _buildStatCard(
//     String title,
//     String count,
//     IconData icon,
//     Color color,
//     BuildContext context,
//   ) {
//     // Define the color scheme for the card:
//     final Color backgroundColor = color;
//     const Color foregroundColor = Colors.white;
//     final Color fadedForegroundColor = foregroundColor.withOpacity(0.8);
//     final Color lastMonthColor = foregroundColor.withOpacity(0.7);

//     return Card(
//       elevation: 8,
//       shadowColor: backgroundColor.withOpacity(0.3),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//       child: InkWell(
//         onTap: () {
//           switch (title) {
//             case "Total Students":
//               print('Navigating to Students Report Screen...');
//               Navigator.of(context).push(
//                 MaterialPageRoute(builder: (context) => TotalStudentsScreen()),
//               );
//               break;
//             case "Total Companies":
//               Navigator.of(context).push(
//                 MaterialPageRoute(builder: (context) => TotalCompaniesScreen()),
//               );
//               break;
//             case "Active Hackathons":
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (context) => TotalHackathonsScreen(),
//                 ),
//               );
//               break;
//             case "Freelance Projects":
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (context) => FreelancingProjectReportScreen(),
//                 ),
//               );
//               break;
//             default:
//               print('Card tapped: $title (No specific action)');
//               break;
//           }
//         },
//         borderRadius: BorderRadius.circular(20),
//         child: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [
//                 backgroundColor,
//                 backgroundColor.withOpacity(0.8),
//               ],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//             borderRadius: BorderRadius.circular(20),
//           ),
//           padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                         color:
//                             fadedForegroundColor,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   Icon(
//                     icon,
//                     color: fadedForegroundColor,
//                     size: 28,
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 count,
//                 style: const TextStyle(
//                   fontSize: 42,
//                   fontWeight: FontWeight.w900,
//                   color: foregroundColor,
//                   letterSpacing: -1.5,
//                 ),
//               ),
//               Text(
//                 '+4% since last month',
//                 style: TextStyle(
//                   fontSize: 12,
//                   color:
//                       lastMonthColor,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//   // --- END OF MODIFIED _buildStatCard ---

//   Widget _buildQuickLinks() {
//     final List<Map<String, dynamic>> links = [
//       {
//         'title': 'Manage Students',
//         'icon': Icons.school,
//         'color': Colors.indigo,
//       },
//       {
//         'title': 'New Hackathon',
//         'icon': Icons.rocket_launch,
//         'color': Colors.redAccent,
//       },
//       {
//         'title': 'View Projects',
//         'icon': Icons.folder_open,
//         'color': Colors.teal,
//       },
//       {'title': 'Settings', 'icon': Icons.settings, 'color': Colors.grey},
//     ];
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Quick Navigation",
//           style: TextStyle(
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//             color: sidebarColor,
//           ),
//         ),
//         const SizedBox(height: 15),
//         SizedBox(
//           height: 110,
//           child: ListView.builder(
//             scrollDirection: Axis.horizontal,
//             itemCount: links.length,
//             itemBuilder: (context, index) {
//               final link = links[index];
//               return Padding(
//                 padding: EdgeInsets.only(
//                   right: index == links.length - 1 ? 0 : 15,
//                 ),
//                 child: InkWell(
//                   // FIXED: Passing the correct 'title' string to the navigation function
//                   onTap: () {
//                     _quickNavigation(link['title'].toString());
//                   },
//                   borderRadius: BorderRadius.circular(16),
//                   child: Container(
//                     width: 140,
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(16),
//                       boxShadow: [
//                         BoxShadow(
//                           color: (link['color'] as Color).withOpacity(0.1),
//                           blurRadius: 10,
//                           offset: const Offset(0, 5),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(
//                           link['icon'] as IconData,
//                           color: link['color'] as Color,
//                           size: 30,
//                         ),
//                         const SizedBox(height: 8),
//                         Text(
//                           link['title'].toString(),
//                           textAlign: TextAlign.center,
//                           style: const TextStyle(
//                             fontWeight: FontWeight.w600,
//                             fontSize: 14,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildUpcomingEvents() {
//     final List<Map<String, dynamic>> events = [
//       {
//         'title': 'Q4 Budget Review',
//         'date': 'Oct 15',
//         'type': 'Admin',
//         'color': Colors.red,
//       },
//       {
//         'title': 'Student Placement Drive',
//         'date': 'Oct 20',
//         'type': 'HR',
//         'color': Colors.green,
//       },
//       {
//         'title': 'AI Challenge Submission',
//         'date': 'Nov 05',
//         'type': 'Hackathon',
//         'color': Colors.orange,
//       },
//     ];
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: const Color(0xFFF7F9FC),
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Upcoming Deadlines & Events 📅",
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: sidebarColor,
//             ),
//           ),
//           const Divider(height: 20),
//           ...events.map(
//             (event) => Padding(
//               padding: const EdgeInsets.symmetric(vertical: 8.0),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: event['color'] as Color,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   const SizedBox(width: 12),
//                   Expanded(
//                     child: Text(
//                       event['title'].toString(),
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w500,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 4,
//                     ),
//                     decoration: BoxDecoration(
//                       color: (event['color'] as Color).withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: Text(
//                       event['date'].toString(),
//                       style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.bold,
//                         color: event['color'] as Color,
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildMockBarChart() {
//     final List<Map<String, dynamic>> monthlyData = [
//       {'month': 'Jan', 'value': 40},
//       {'month': 'Feb', 'value': 70},
//       {'month': 'Mar', 'value': 90},
//       {'month': 'Apr', 'value': 110},
//       {'month': 'May', 'value': 150},
//       {'month': 'Jun', 'value': 180},
//     ];
//     const maxValue = 220.0;
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Student Enrollment Growth (Last 6 Months) 📈",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: sidebarColor,
//             ),
//           ),
//           const SizedBox(height: 30),
//           SizedBox(
//             height: 200,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               crossAxisAlignment: CrossAxisAlignment.end,
//               children:
//                   monthlyData.map((data) {
//                     final heightFactor = data['value'] / maxValue;
//                     return Expanded(
//                       child: Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.end,
//                           children: [
//                             Text(
//                               '${data['value']}',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.bold,
//                                 color: primaryColor.withOpacity(0.9),
//                               ),
//                             ),
//                             const SizedBox(height: 5),
//                             Expanded(
//                               child: Align(
//                                 alignment: Alignment.bottomCenter,
//                                 child: AnimatedContainer(
//                                   duration: const Duration(milliseconds: 800),
//                                   curve: Curves.fastOutSlowIn,
//                                   height: heightFactor * 170,
//                                   width: double.infinity,
//                                   decoration: BoxDecoration(
//                                     gradient: LinearGradient(
//                                       begin: Alignment.bottomCenter,
//                                       end: Alignment.topCenter,
//                                       colors: [
//                                         primaryColor.shade700,
//                                         primaryColor.shade400,
//                                       ],
//                                     ),
//                                     borderRadius: const BorderRadius.vertical(
//                                       top: Radius.circular(6),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 8),
//                             Text(
//                               data['month'].toString(),
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w600,
//                                 color: Colors.black54,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   }).toList(),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildRecentActionsList() {
//     final List<Map<String, dynamic>> activities = [
//       {
//         'action': 'New student registered',
//         'user': 'Suresh K.',
//         'time': '5 mins ago',
//         'icon': Icons.person_add_alt_1,
//         'color': Colors.green.shade600,
//       },
//       {
//         'action': 'Hackathon "AI Challenge" launched',
//         'user': 'System',
//         'time': '1 hour ago',
//         'icon': Icons.emoji_events_sharp,
//         'color': Colors.orange.shade700,
//       },
//       {
//         'action': 'Company profile updated',
//         'user': 'Infosys Admin',
//         'time': '3 hours ago',
//         'icon': Icons.business_center,
//         'color': Colors.blue.shade600,
//       },
//       {
//         'action': 'Report generated: Q3 Analytics',
//         'user': 'Admin',
//         'time': 'Yesterday',
//         'icon': Icons.bar_chart_sharp,
//         'color': Colors.purple.shade600,
//       },
//       {
//         'action': 'Freelance project confirmed',
//         'user': 'Project X',
//         'time': '2 days ago',
//         'icon': Icons.work_history,
//         'color': Colors.teal.shade600,
//       },
//     ];
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.08),
//             blurRadius: 20,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           const Text(
//             "Latest Administrative Actions ⚙️",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: sidebarColor,
//             ),
//           ),
//           const Divider(height: 30),
//           SizedBox(
//             height: activities.length * 65.0,
//             child: ListView.builder(
//               physics: const NeverScrollableScrollPhysics(),
//               itemCount: activities.length,
//               itemBuilder: (context, index) {
//                 final activity = activities[index];
//                 return Padding(
//                   padding: const EdgeInsets.symmetric(vertical: 8.0),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: (activity['color'] as Color).withOpacity(0.1),
//                           shape: BoxShape.circle,
//                         ),
//                         child: Icon(
//                           activity['icon'] as IconData,
//                           color: activity['color'] as Color,
//                           size: 20,
//                         ),
//                       ),
//                       const SizedBox(width: 15),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               activity['action'].toString(),
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.w600,
//                                 fontSize: 15,
//                                 color: Colors.black87,
//                               ),
//                             ),
//                             Text(
//                               'By: ${activity['user']}',
//                               style: const TextStyle(
//                                 color: Colors.black54,
//                                 fontSize: 13,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Text(
//                         activity['time'].toString(),
//                         style: const TextStyle(
//                           color: Colors.grey,
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildScrollingBanner(BuildContext context) {
//     final double bannerHeight =
//         MediaQuery.of(context).size.width > 600 ? 120 : 100;
//     return Column(
//       children: [
//         Container(
//           height: bannerHeight,
//           margin: const EdgeInsets.only(bottom: 10),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(16),
//             child: PageView.builder(
//               controller: _pageController,
//               itemCount: _bannerMessages.length,
//               onPageChanged: (int index) {
//                 setState(() {
//                   _currentPage = index;
//                 });
//               },
//               itemBuilder: (context, index) {
//                 final msg = _bannerMessages[index];
//                 return Container(
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(18),
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       colors: [
//                         Color(int.parse(msg['color1']!)),
//                         Color(int.parse(msg['color2']!)),
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: primaryColor.withOpacity(0.3),
//                         blurRadius: 15,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         msg['title']!,
//                         style: const TextStyle(
//                           fontSize: 22,
//                           fontWeight: FontWeight.w900,
//                           color: Colors.white,
//                         ),
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         msg['subtitle']!,
//                         style: const TextStyle(
//                           fontSize: 14,
//                           color: Colors.white70,
//                         ),
//                         maxLines: 1,
//                         overflow: TextOverflow.ellipsis,
//                       ),
//                     ],
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         _buildBannerIndicator(),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     List<Widget> sections = [];
//     double currentDelay = 0.0;
//     const double delayIncrement = 0.15;

//     sections.add(
//       _buildAnimatedSection(
//         child: _buildScrollingBanner(context),
//         delayFactor: currentDelay,
//       ),
//     );
//     currentDelay += delayIncrement;

//     sections.add(
//       _buildAnimatedSection(
//         child: const Padding(
//           padding: EdgeInsets.only(top: 10),
//           child: Text(
//             "System Overview",
//             style: TextStyle(
//               fontSize: 22,
//               fontWeight: FontWeight.bold,
//               color: sidebarColor,
//             ),
//           ),
//         ),
//         delayFactor: currentDelay,
//       ),
//     );
//     sections.add(const SizedBox(height: 20));
//     currentDelay += delayIncrement;

//     final screenWidth = MediaQuery.of(context).size.width;
//     final crossAxisCount =
//         screenWidth > 1200
//             ? 4
//             : screenWidth > 600
//                 ? 2
//                 : 1;
//     const double cardHeight = 185.0;
//     const double gridSpacing = 20.0;
//     final isDesktop = screenWidth >= 900;

//     Widget statsGrid = SizedBox(
//       height:
//           (4 / crossAxisCount).ceil() * cardHeight +
//           ((4 / crossAxisCount).ceil() - 1) * gridSpacing,
//       child: GridView.count(
//         crossAxisCount: crossAxisCount,
//         crossAxisSpacing: gridSpacing,
//         mainAxisSpacing: gridSpacing,
//         childAspectRatio: (screenWidth / crossAxisCount) / cardHeight,
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         children: [
//           _buildStatCard(
//             "Total Students",
//             "1,240",
//             Icons.people_alt,
//             Colors.blue,
//             context,
//           ),
//           _buildStatCard(
//             "Total Companies",
//             "112",
//             Icons.business,
//             Colors.green,
//             context,
//           ),
//           _buildStatCard(
//             "Active Hackathons",
//             "8",
//             Icons.emoji_events,
//             Colors.orange,
//             context,
//           ),
//           _buildStatCard(
//             "Freelance Projects",
//             "25",
//             Icons.work,
//             Colors.purple,
//             context,
//           ),
//         ],
//       ),
//     );
//     sections.add(
//       _buildAnimatedSection(child: statsGrid, delayFactor: currentDelay),
//     );
//     sections.add(const SizedBox(height: 40));
//     currentDelay += delayIncrement;

//     Widget quickLinksAndEvents = Wrap(
//       spacing: 25,
//       runSpacing: 25,
//       children: [
//         SizedBox(
//           width: screenWidth >= 600 ? screenWidth * 0.45 : double.infinity,
//           child: _buildQuickLinks(),
//         ),
//         SizedBox(
//           width: screenWidth >= 600 ? screenWidth * 0.45 : double.infinity,
//           child: _buildUpcomingEvents(),
//         ),
//       ],
//     );
//     sections.add(
//       _buildAnimatedSection(
//         child: quickLinksAndEvents,
//         delayFactor: currentDelay,
//       ),
//     );
//     sections.add(const SizedBox(height: 40));
//     currentDelay += delayIncrement;

//     Widget analyticsRow = Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Expanded(flex: isDesktop ? 3 : 100, child: _buildMockBarChart()),
//         if (isDesktop) const SizedBox(width: 25),
//         if (isDesktop) Expanded(flex: 2, child: _buildRecentActionsList()),
//       ],
//     );
//     sections.add(
//       _buildAnimatedSection(child: analyticsRow, delayFactor: currentDelay),
//     );

//     if (!isDesktop) {
//       currentDelay += delayIncrement;
//       sections.add(const SizedBox(height: 25));
//       sections.add(
//         _buildAnimatedSection(
//           child: _buildRecentActionsList(),
//           delayFactor: currentDelay,
//         ),
//       );
//     }
//     sections.add(const SizedBox(height: 20));

//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: FadeTransition(
//         opacity: _fadeAnimation,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: sections,
//         ),
//       ),
//     );
//   }
// }

import 'dart:async';
import 'dart:math';

// 1. ---- YEH IMPORT ADD KIYA GAYA HAI ----
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:educourse/AdminLogin/view/adminSetting_Screen.dart';
import 'package:educourse/AdminLogin/view/freeLancering_platfrom.dart';
import 'package:educourse/AdminLogin/view/hackathon_management_screen.dart';
import 'package:educourse/AdminLogin/view/student_management.dart';
import 'package:educourse/AdminLogin/view/total_companies_screen.dart';
import 'package:educourse/AdminLogin/view/total_freelancingProject_screen.dart';
import 'package:educourse/AdminLogin/view/total_hackathons_screen.dart';
import 'package:educourse/AdminLogin/view/total_student_view.dart.dart';
import 'package:flutter/material.dart';

const Color sidebarColor = Color(0xFF152A4A); // Deep Navy Blue
const MaterialColor primaryColor = Colors.blue;

/// A dedicated widget for displaying the main content of the Dashboard Overview section.
class DashboardOverviewContent extends StatefulWidget {
  const DashboardOverviewContent({super.key});

  @override
  State<DashboardOverviewContent> createState() =>
      _DashboardOverviewContentState();
}

class _DashboardOverviewContentState extends State<DashboardOverviewContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late PageController _pageController;
  Timer? _bannerTimer;
  int _currentPage = 0;

  final List<Map<String, String>> _bannerMessages = const [
    {
      'title': 'Welcome Back, Admin! 👋',
      'subtitle': 'Review system health and key metrics below.',
      'color1': '0xFF95B9F0',
      'color2': '0xFF4373A2',
    },
    {
      'title': 'Hackathon Alert! 🚀',
      'subtitle': 'The "AI Challenge" ends in 48 hours. Check submissions now.',
      'color1': '0xFFFF7043',
      'color2': '0xFFF4511E',
    },
    {
      'title': 'User Growth Strong 💪',
      'subtitle': 'Enrollment up 4% since last month. Monitor success!',
      'color1': '0xFF66BB6A',
      'color2': '0xFF388E3C',
    },
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOut,
    );
    _animationController.forward(from: 0.0);

    _pageController = PageController(initialPage: 0);

    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (Timer timer) {
      if (!mounted || !_pageController.hasClients) {
        return;
      }
      if (_currentPage < _bannerMessages.length - 1) {
        _currentPage++;
      } else {
        _currentPage = 0;
      }
      _pageController.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 900),
        curve: Curves.easeOutCubic,
      );
    });
  }

  // FIXED: Corrected function signature and logic to use routeName
  void _quickNavigation(String routeName) {
    switch (routeName) {
      case 'Manage Students':
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const StudentManagementScreen(),
          ),
        );
        break;

      case 'New Hackathon':
        // Assuming this should go to the Hackathon creation/management screen
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const HackathonManagementScreen(),
          ),
        );
        break;

      case 'View Projects':
        // Mapped to the Freelance platform management screen
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const FreelanceManagementScreen(),
          ),
        );
        break;

      case 'Settings':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const AdminSettingsScreen()),
        );
        break;

      default:
        setState(() {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Switched to $routeName content')),
          );
        });
        break;
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _pageController.dispose();
    _bannerTimer?.cancel();
    super.dispose();
  }

  Widget _buildAnimatedSection({
    required Widget child,
    required double delayFactor,
  }) {
    final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Interval(
          delayFactor,
          min(1.0, delayFactor + 0.5),
          curve: Curves.easeOutCubic,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, childWidget) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 100 * (1 - animation.value)),
            child: childWidget,
          ),
        );
      },
      child: child,
    );
  }

  Widget _buildBannerIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children:
          _bannerMessages.asMap().entries.map((entry) {
            bool isCurrent = entry.key == _currentPage;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: isCurrent ? 18.0 : 8.0,
              height: 8.0,
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: isCurrent ? sidebarColor : Colors.grey.shade400,
              ),
            );
          }).toList(),
    );
  }

  // --- MODIFIED _buildStatCard to use solid color background and white text ---
  Widget _buildStatCard(
    String title,
    String count,
    IconData icon,
    Color color,
    BuildContext context,
  ) {
    // Define the color scheme for the card:
    final Color backgroundColor = color;
    const Color foregroundColor = Colors.white;
    final Color fadedForegroundColor = foregroundColor.withOpacity(0.8);
    final Color lastMonthColor = foregroundColor.withOpacity(0.7);

    return Card(
      elevation: 8,
      shadowColor: backgroundColor.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        onTap: () {
          switch (title) {
            case "Total Students":
              print('Navigating to Students Report Screen...');
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => TotalStudentsScreen()),
              );
              break;
            case "Total Companies":
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => TotalCompaniesScreen()),
              );
              break;
            case "Active Hackathons":
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => TotalHackathonsScreen(),
                ),
              );
              break;
            case "Freelance Projects":
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => FreelancingProjectReportScreen(),
                ),
              );
              break;
            default:
              print('Card tapped: $title (No specific action)');
              break;
          }
        },
        borderRadius: BorderRadius.circular(20),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [backgroundColor, backgroundColor.withOpacity(0.8)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: fadedForegroundColor,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(icon, color: fadedForegroundColor, size: 28),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                count,
                style: const TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.w900,
                  color: foregroundColor,
                  letterSpacing: -1.5,
                ),
              ),
              Text(
                '+4% since last month',
                style: TextStyle(
                  fontSize: 12,
                  color: lastMonthColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  // --- END OF MODIFIED _buildStatCard ---

  Widget _buildQuickLinks() {
    final List<Map<String, dynamic>> links = [
      {
        'title': 'Manage Students',
        'icon': Icons.school,
        'color': Colors.indigo,
      },
      {
        'title': 'New Hackathon',
        'icon': Icons.rocket_launch,
        'color': Colors.redAccent,
      },
      {
        'title': 'View Projects',
        'icon': Icons.folder_open,
        'color': Colors.teal,
      },
      {'title': 'Settings', 'icon': Icons.settings, 'color': Colors.grey},
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Quick Navigation",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: sidebarColor,
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: links.length,
            itemBuilder: (context, index) {
              final link = links[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: index == links.length - 1 ? 0 : 15,
                ),
                child: InkWell(
                  // FIXED: Passing the correct 'title' string to the navigation function
                  onTap: () {
                    _quickNavigation(link['title'].toString());
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: 140,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: (link['color'] as Color).withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          link['icon'] as IconData,
                          color: link['color'] as Color,
                          size: 30,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          link['title'].toString(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingEvents() {
    final List<Map<String, dynamic>> events = [
      {
        'title': 'Q4 Budget Review',
        'date': 'Oct 15',
        'type': 'Admin',
        'color': Colors.red,
      },
      {
        'title': 'Student Placement Drive',
        'date': 'Oct 20',
        'type': 'HR',
        'color': Colors.green,
      },
      {
        'title': 'AI Challenge Submission',
        'date': 'Nov 05',
        'type': 'Hackathon',
        'color': Colors.orange,
      },
    ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FC),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Upcoming Deadlines & Events 📅",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: sidebarColor,
            ),
          ),
          const Divider(height: 20),
          ...events.map(
            (event) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: event['color'] as Color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      event['title'].toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: (event['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      event['date'].toString(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: event['color'] as Color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMockBarChart() {
    final List<Map<String, dynamic>> monthlyData = [
      {'month': 'Jan', 'value': 40},
      {'month': 'Feb', 'value': 70},
      {'month': 'Mar', 'value': 90},
      {'month': 'Apr', 'value': 110},
      {'month': 'May', 'value': 150},
      {'month': 'Jun', 'value': 180},
    ];
    const maxValue = 220.0;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Student Enrollment Growth (Last 6 Months) 📈",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: sidebarColor,
            ),
          ),
          const SizedBox(height: 30),
          SizedBox(
            height: 200,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.end,
              children:
                  monthlyData.map((data) {
                    final heightFactor = data['value'] / maxValue;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              '${data['value']}',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: primaryColor.withOpacity(0.9),
                              ),
                            ),
                            const SizedBox(height: 5),
                            Expanded(
                              child: Align(
                                alignment: Alignment.bottomCenter,
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 800),
                                  curve: Curves.fastOutSlowIn,
                                  height: heightFactor * 170,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [
                                        primaryColor.shade700,
                                        primaryColor.shade400,
                                      ],
                                    ),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(6),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              data['month'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Colors.black54,
                                fontSize: 14,
                              ),
                            ),
                          ],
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

  Widget _buildRecentActionsList() {
    final List<Map<String, dynamic>> activities = [
      {
        'action': 'New student registered',
        'user': 'Suresh K.',
        'time': '5 mins ago',
        'icon': Icons.person_add_alt_1,
        'color': Colors.green.shade600,
      },
      {
        'action': 'Hackathon "AI Challenge" launched',
        'user': 'System',
        'time': '1 hour ago',
        'icon': Icons.emoji_events_sharp,
        'color': Colors.orange.shade700,
      },
      {
        'action': 'Company profile updated',
        'user': 'Infosys Admin',
        'time': '3 hours ago',
        'icon': Icons.business_center,
        'color': Colors.blue.shade600,
      },
      {
        'action': 'Report generated: Q3 Analytics',
        'user': 'Admin',
        'time': 'Yesterday',
        'icon': Icons.bar_chart_sharp,
        'color': Colors.purple.shade600,
      },
      {
        'action': 'Freelance project confirmed',
        'user': 'Project X',
        'time': '2 days ago',
        'icon': Icons.work_history,
        'color': Colors.teal.shade600,
      },
    ];
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Latest Administrative Actions ⚙",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: sidebarColor,
            ),
          ),
          const Divider(height: 30),
          SizedBox(
            height: activities.length * 65.0,
            child: ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final activity = activities[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: (activity['color'] as Color).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          activity['icon'] as IconData,
                          color: activity['color'] as Color,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              activity['action'].toString(),
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 15,
                                color: Colors.black87,
                              ),
                            ),
                            Text(
                              'By: ${activity['user']}',
                              style: const TextStyle(
                                color: Colors.black54,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        activity['time'].toString(),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollingBanner(BuildContext context) {
    final double bannerHeight =
        MediaQuery.of(context).size.width > 600 ? 120 : 100;
    return Column(
      children: [
        Container(
          height: bannerHeight,
          margin: const EdgeInsets.only(bottom: 10),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: PageView.builder(
              controller: _pageController,
              itemCount: _bannerMessages.length,
              onPageChanged: (int index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                final msg = _bannerMessages[index];
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(int.parse(msg['color1']!)),
                        Color(int.parse(msg['color2']!)),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: primaryColor.withOpacity(0.3),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        msg['title']!,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        msg['subtitle']!,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white70,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ),
        _buildBannerIndicator(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> sections = [];
    double currentDelay = 0.0;
    const double delayIncrement = 0.15;

    sections.add(
      _buildAnimatedSection(
        child: _buildScrollingBanner(context),
        delayFactor: currentDelay,
      ),
    );
    currentDelay += delayIncrement;

    sections.add(
      _buildAnimatedSection(
        child: const Padding(
          padding: EdgeInsets.only(top: 10),
          child: Text(
            "System Overview",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: sidebarColor,
            ),
          ),
        ),
        delayFactor: currentDelay,
      ),
    );
    sections.add(const SizedBox(height: 20));
    currentDelay += delayIncrement;

    final screenWidth = MediaQuery.of(context).size.width;
    final crossAxisCount =
        screenWidth > 1200
            ? 4
            : screenWidth > 600
            ? 2
            : 1;
    const double cardHeight = 185.0;
    const double gridSpacing = 20.0;
    final isDesktop = screenWidth >= 900;

    // 2. ---- YEH POORA WIDGET UPDATE KIYA GAYA HAI ----
    Widget statsGrid = SizedBox(
      height:
          (4 / crossAxisCount).ceil() * cardHeight +
          ((4 / crossAxisCount).ceil() - 1) * gridSpacing,
      child: GridView.count(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: gridSpacing,
        mainAxisSpacing: gridSpacing,
        childAspectRatio: (screenWidth / crossAxisCount) / cardHeight,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          // ---- START: TOTAL STUDENTS CARD (MODIFIED) ----
          StreamBuilder<QuerySnapshot>(
            // Yahaan 'users' collection ko listen karein
            stream: FirebaseFirestore.instance.collection('users').snapshots(),
            builder: (context, snapshot) {
              // 'snapshot' variable ab in braces { } ke andar defined hai
              final studentCount = snapshot.data?.size ?? 0;
              // State 1: Jab data load ho raha hai
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildStatCard(
                  "Total Students",
                  studentCount.toString(), // Loading indicator
                  Icons.people_alt,
                  Colors.blue,
                  context,
                );
              }

              // State 2: Agar koi error aa jaye
              if (snapshot.hasError) {
                return _buildStatCard(
                  "Total Students",
                  "Error", // Error message
                  Icons.error_outline, // Error icon
                  Colors.red,
                  context,
                );
              }

              // State 3: Jab data successfully aa jaye
              // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
              //final studentCount = snapshot.data?.size ?? 0;

              return _buildStatCard(
                "Total Students",
                studentCount.toString(), // <-- LIVE COUNT YAHAN AAYEGA
                Icons.people_alt,
                Colors.blue,
                context,
              );
            },
          ),
          // ---- END: TOTAL STUDENTS CARD ----

          // Baaki cards jaise the waise hi rahenge (aap inke liye bhi StreamBuilder use kar sakte hain)
          // _buildStatCard(
          //   "Total Companies",
          //   "112", // Yeh abhi bhi hardcoded hai
          //   Icons.business,
          //   Colors.green,
          //   context,
          // ),
          ///artifacts/1:289857891939:android:ff0fb5edc1b69c3e659256/public/data/companies/
          //const String appDocId = '1:289857891939:android:ff0fb5edc1b69c3e659256';
          StreamBuilder<QuerySnapshot>(
            // Yahaan 'users' collection ko listen karein
            stream:
                FirebaseFirestore.instance
                    .collection('artifacts')
                    .doc('1:289857891939:android:ff0fb5edc1b69c3e659256')
                    .collection('public')
                    .doc('data')
                    .collection('companies')
                    .snapshots(),
            builder: (context, snapshot) {
              // 'snapshot' variable ab in braces { } ke andar defined hai
              final studentCount = snapshot.data?.size ?? 0;

              // State 1: Jab data load ho raha hai
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildStatCard(
                  "Total Companies",
                  studentCount.toString(), // Loading indicator
                  Icons.people_alt,
                  Colors.green,
                  context,
                );
              }

              // State 2: Agar koi error aa jaye
              if (snapshot.hasError) {
                return _buildStatCard(
                  "Total Companies",
                  "Error", // Error message
                  Icons.error_outline, // Error icon
                  Colors.green,
                  context,
                );
              }

              // State 3: Jab data successfully aa jaye
              // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
              // final studentCount = snapshot.data?.size ?? 0;

              return _buildStatCard(
                "Total Companies",
                studentCount.toString(), // <-- LIVE COUNT YAHAN AAYEGA
                Icons.people_alt,
                Colors.green,
                context,
              );
            },
          ),

          // _buildStatCard(
          //   "Active Hackathons",
          //   "8", // Yeh abhi bhi hardcoded hai
          //   Icons.emoji_events,
          //   Colors.orange,
          //   context,
          // ),
          StreamBuilder<QuerySnapshot>(
            // Yahaan 'users' collection ko listen karein
            stream:
                FirebaseFirestore.instance.collection('hackathons').snapshots(),
            builder: (context, snapshot) {
              // 'snapshot' variable ab in braces { } ke andar defined hai
              final studentCount = snapshot.data?.size ?? 0;
              // State 1: Jab data load ho raha hai
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildStatCard(
                  "Active Hackathons",
                  studentCount.toString(), // Loading indicator
                  Icons.people_alt,
                  Colors.orange,
                  context,
                );
              }

              // State 2: Agar koi error aa jaye
              if (snapshot.hasError) {
                return _buildStatCard(
                  "Active Hackathons",
                  "Error", // Error message
                  Icons.error_outline, // Error icon
                  Colors.red,
                  context,
                );
              }

              // State 3: Jab data successfully aa jaye
              // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
              // final studentCount = snapshot.data?.size ?? 0;

              return _buildStatCard(
                "Active Hackathons",
                studentCount.toString(), // <-- LIVE COUNT YAHAN AAYEGA
                Icons.people_alt,
                Colors.orange,
                context,
              );
            },
          ),

          // _buildStatCard(
          //   "Freelance Projects",
          //   "25", // Yeh abhi bhi hardcoded hai
          //   Icons.work,
          //   Colors.purple,
          //   context,
          // ),
          StreamBuilder<QuerySnapshot>(
            // Yahaan 'users' collection ko listen karein
            stream:
                FirebaseFirestore.instance
                    .collection('freelance_opportunities')
                    .snapshots(),
            builder: (context, snapshot) {
              // 'snapshot' variable ab in braces { } ke andar defined hai
              final studentCount = snapshot.data?.size ?? 0;

              // State 1: Jab data load ho raha hai
              if (snapshot.connectionState == ConnectionState.waiting) {
                return _buildStatCard(
                  "Freelance Projects",
                  studentCount.toString(), // Loading indicator
                  Icons.people_alt,
                  Colors.purple,
                  context,
                );
              }

              // State 2: Agar koi error aa jaye
              if (snapshot.hasError) {
                return _buildStatCard(
                  "Freelance Projects",
                  "Error", // Error message
                  Icons.error_outline, // Error icon
                  Colors.red,
                  context,
                );
              }

              // State 3: Jab data successfully aa jaye
              // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
              // final studentCount = snapshot.data?.size ?? 0;

              return _buildStatCard(
                "Freelance Projects",
                studentCount.toString(), // <-- LIVE COUNT YAHAN AAYEGA
                Icons.people_alt,
                Colors.purple,
                context,
              );
            },
          ),
        ],
      ),
    );
    // --------------------------------------------------

    sections.add(
      _buildAnimatedSection(child: statsGrid, delayFactor: currentDelay),
    );
    sections.add(const SizedBox(height: 40));
    currentDelay += delayIncrement;

    Widget quickLinksAndEvents = Wrap(
      spacing: 25,
      runSpacing: 25,
      children: [
        SizedBox(
          width: screenWidth >= 600 ? screenWidth * 0.45 : double.infinity,
          child: _buildQuickLinks(),
        ),
        SizedBox(
          width: screenWidth >= 600 ? screenWidth * 0.45 : double.infinity,
          child: _buildUpcomingEvents(),
        ),
      ],
    );
    sections.add(
      _buildAnimatedSection(
        child: quickLinksAndEvents,
        delayFactor: currentDelay,
      ),
    );
    sections.add(const SizedBox(height: 40));
    currentDelay += delayIncrement;

    Widget analyticsRow = Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: isDesktop ? 3 : 100, child: _buildMockBarChart()),
        if (isDesktop) const SizedBox(width: 25),
        if (isDesktop) Expanded(flex: 2, child: _buildRecentActionsList()),
      ],
    );
    sections.add(
      _buildAnimatedSection(child: analyticsRow, delayFactor: currentDelay),
    );

    if (!isDesktop) {
      currentDelay += delayIncrement;
      sections.add(const SizedBox(height: 25));
      sections.add(
        _buildAnimatedSection(
          child: _buildRecentActionsList(),
          delayFactor: currentDelay,
        ),
      );
    }
    sections.add(const SizedBox(height: 20));

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: sections,
        ),
      ),
    );
  }
}
