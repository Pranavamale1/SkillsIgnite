// // import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// // import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// // import 'package:educourse/student_login/view/book_app.dart';
// // import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// // import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// // import 'package:educourse/student_login/view/road_map_service.dart';
// // import 'package:educourse/student_login/view/student_job_screen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:educourse/student_login/view/student_notes.dart';
// // import 'package:provider/provider.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// // class HomePage extends StatefulWidget {
// //   final Function(String) onNavigate;

// //   const HomePage({super.key, required this.onNavigate});

// //   @override
// //   _HomePageState createState() => _HomePageState();
// // }

// // class _HomePageState extends State<HomePage> {
// //   int _selectedIndex = 0;

// //   void _onNavBarTap(int index) {
// //     setState(() {
// //       _selectedIndex = index;
// //     });
// //     switch (index) {
// //       case 0:
// //         Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(
// //             builder: (context) => HomePage(onNavigate: widget.onNavigate),
// //           ),
// //           (route) => false, // removes all previous routes
// //         );
// //         break;
// //       case 1:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentNotes())),
// //         );
// //         break;
// //       case 2:
// //         widget.onNavigate('reels');
// //         break;
// //       case 3:
// //         // widget.onNavigate('community');
// //         Navigator.of(context).push(
// //           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
// //         );
// //         break;
// //       case 4:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
// //         );
// //         break;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final features = [
// //       FeatureCard(
// //         id: 'roadmaps',
// //         title: 'Career Roadmaps',
// //         subtitle: 'Personalized Guidance',
// //         icon: Icons.map,
// //         color: Colors.blue.shade400,
// //         textColor: Colors.blue.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'job_preperation',
// //         title: 'Start Job Preperation',
// //         subtitle: 'ATS-Friendly Templates',
// //         icon: Icons.description,
// //         color: Colors.purple.shade300,
// //         textColor: Colors.purple.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'jobs',
// //         title: 'Jobs',
// //         subtitle: 'Find Opportunities',
// //         icon: Icons.work,
// //         color: Colors.cyan.shade300,
// //         textColor: Colors.cyan.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'aptitude',
// //         title: 'Aptitude Tests',
// //         subtitle: 'Practice & Analytics',
// //         icon: Icons.school,
// //         color: Colors.pink.shade300,
// //         textColor: Colors.pink.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'hackathons', // changed id accordingly
// //         title: 'Hackathons', // changed title from Mock Interviews to Hackathons
// //         subtitle: 'AI-Driven Feedback',
// //         icon: Icons.videocam,
// //         color: Colors.teal.shade400,
// //         textColor: Colors.teal.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'innovation',
// //         title: 'Enterprenuer Hub',
// //         subtitle: 'Innovation Platform',
// //         icon: Icons.lightbulb,
// //         color: Colors.amber.shade300,
// //         textColor: Colors.amber.shade900,
// //       ),
// //     ];

// //     const darkGradient = LinearGradient(
// //       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
// //     );

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF9FAFB),
// //       appBar: _buildAppBar(context, darkGradient),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             Container(
// //               decoration: const BoxDecoration(
// //                 gradient: darkGradient,
// //                 borderRadius: BorderRadius.only(
// //                   bottomLeft: Radius.circular(24),
// //                   bottomRight: Radius.circular(24),
// //                 ),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text(
// //                       'Hi,',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const Text(
// //                       'Unlock Your Career',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 16),
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         color: Colors.white,
// //                         borderRadius: BorderRadius.circular(24),
// //                       ),
// //                       child: TextField(
// //                         decoration: InputDecoration(
// //                           hintText: 'Search Opportunities',
// //                           prefixIcon: Icon(
// //                             Icons.search,
// //                             color: Colors.grey.shade400,
// //                           ),
// //                           border: InputBorder.none,
// //                           contentPadding: const EdgeInsets.symmetric(
// //                             horizontal: 20,
// //                             vertical: 12,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.all(24),
// //               child: GridView.builder(
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                   crossAxisCount: 2,
// //                   crossAxisSpacing: 16,
// //                   mainAxisSpacing: 16,
// //                   childAspectRatio: 1,
// //                 ),
// //                 itemCount: features.length,
// //                 itemBuilder: (context, index) {
// //                   final feature = features[index];
// //                   return _buildFeatureCard(feature, context);
// //                 },
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   const Text(
// //                     'Who\'s using Student Hub?',
// //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Students and Professionals',
// //                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
// //                     Colors.blue.shade100,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Companies and Recruiters',
// //                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
// //                     Colors.purple.shade100,
// //                   ),
// //                   const SizedBox(height: 80),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       bottomNavigationBar: BottomNavigationBar(
// //         currentIndex: _selectedIndex,
// //         onTap: _onNavBarTap,
// //         type: BottomNavigationBarType.fixed,
// //         backgroundColor: Colors.white,
// //         selectedItemColor: Colors.blueAccent,
// //         unselectedItemColor: Colors.grey,
// //         elevation: 10,
// //         items: const [
// //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// //           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
// //           BottomNavigationBarItem(
// //             icon: Icon(Icons.play_circle_fill),
// //             label: 'Reels',
// //           ),
// //           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
// //           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
// //         ],
// //       ),
// //     );
// //   }

// //   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
// //     return AppBar(
// //       automaticallyImplyLeading: false,
// //       backgroundColor: Colors.transparent,
// //       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
// //       titleSpacing: 0,
// //       title: Padding(
// //         padding: const EdgeInsets.only(left: 24.0),
// //         child: Row(
// //           children: [
// //             Container(
// //               width: 40,
// //               height: 40,
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 shape: BoxShape.circle,
// //               ),
// //               child: Icon(
// //                 Icons.school,
// //                 color: Colors.blueGrey.shade700,
// //                 size: 24,
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             const Text(
// //               'Student Hub',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 20,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       actions: [
// //         const SizedBox(width: 12),
// //         const Icon(Icons.notifications, color: Colors.white),
// //         const SizedBox(width: 12),
// //         InkWell(
// //           onTap: () {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (context) => const BookApp()),
// //             );
// //           },
// //           borderRadius: BorderRadius.circular(50),
// //           child: const Icon(Icons.shopping_bag, color: Colors.white),
// //         ),
// //         SizedBox(width: 20),
// //       ],
// //     );
// //   }

// //   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
// //     return GestureDetector(
// //       onTap: () {
// //         if (feature.id == 'hackathons') {
// //           // Navigate to Hackathons page on click
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //               builder: (context) => const StudentHackathonListScreen(),
// //             ),
// //           );
// //         } else if (feature.id == 'jobs') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder: (context) {
// //                 return StudentJobListScreen();
// //               },
// //             ),
// //           );
// //         } else if (feature.id == 'roadmaps') {
// //           // // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> RoadmapService()))
// //           // runApp(
// //           //   ChangeNotifierProvider(
// //           //     create: (_) => RoadmapService(),
// //           //     child: const AiRoadmapApp(),
// //           //   ),
// //           // );
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder:
// //                   (context) => ChangeNotifierProvider(
// //                     create: (_) => RoadmapService(),
// //                     child: const AiRoadmapApp(),
// //                   ),
// //             ),
// //           );
// //         } else if (feature.id == 'job_preperation') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
// //           );
// //         } else {
// //           widget.onNavigate(feature.id);
// //         }
// //       },
// //       child: Container(
// //         decoration: BoxDecoration(
// //           color: feature.color,
// //           borderRadius: BorderRadius.circular(16),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.05),
// //               blurRadius: 4,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Icon(feature.icon, size: 28, color: feature.textColor),
// //             Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   feature.title,
// //                   style: TextStyle(
// //                     color: feature.textColor,
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 4),
// //                 Text(
// //                   feature.subtitle,
// //                   style: TextStyle(
// //                     color: feature.textColor.withOpacity(0.8),
// //                     fontSize: 12,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildUserCard(String title, String description, Color bgColor) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 4,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       padding: const EdgeInsets.all(20),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   description,
// //                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Container(
// //             width: 64,
// //             height: 64,
// //             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class FeatureCard {
// //   final String id;
// //   final String title;
// //   final String subtitle;
// //   final IconData icon;
// //   final Color color;
// //   final Color textColor;

// //   FeatureCard({
// //     required this.id,
// //     required this.title,
// //     required this.subtitle,
// //     required this.icon,
// //     required this.color,
// //     required this.textColor,
// //   });
// // }
// /********************* this is the final code********************************* */

// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:educourse/innovation_start_up/models/user_model.dart'
// //     as ModuleUser;
// // import 'package:educourse/innovation_start_up/providers/app_provider.dart'
// //     as ModuleProvider;
// // import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
// // import 'package:educourse/innovation_start_up/utils/constants.dart';
// // import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// // import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// // import 'package:educourse/student_login/view/book_app.dart';
// // import 'package:educourse/student_login/view/code_runner_screen.dart';
// // import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// // import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// // import 'package:educourse/student_login/view/road_map_service.dart';
// // import 'package:educourse/student_login/view/student_job_screen.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:flutter/material.dart';
// // import 'package:educourse/student_login/view/student_notes.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:provider/provider.dart';
// // // import 'package:educourse/startup_pitch/student/student_pitch_tabs.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// // class HomePage extends StatefulWidget {
// //   final Function(String) onNavigate;

// //   const HomePage({super.key, required this.onNavigate});

// //   @override
// //   _HomePageState createState() => _HomePageState();
// // }

// // class _HomePageState extends State<HomePage> {
// //   int _selectedIndex = 0;

// //   void _onNavBarTap(int index) {
// //     setState(() {
// //       _selectedIndex = index;
// //     });
// //     switch (index) {
// //       case 0:
// //         Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(
// //             builder: (context) => HomePage(onNavigate: widget.onNavigate),
// //           ),
// //           (route) => false, // removes all previous routes
// //         );
// //         break;
// //       case 1:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentNotes())),
// //         );
// //         break;
// //       case 2:
// //         widget.onNavigate('reels');
// //         break;
// //       case 3:
// //         // widget.onNavigate('community');
// //         Navigator.of(context).push(
// //           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
// //         );
// //         break;
// //       case 4:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
// //         );
// //         break;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final features = [
// //       FeatureCard(
// //         id: 'roadmaps',
// //         title: 'Career Roadmaps',
// //         subtitle: 'Personalized Guidance',
// //         icon: Icons.map,
// //         color: Colors.blue.shade400,
// //         textColor: Colors.blue.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'job_preperation',
// //         title: 'Start Job Preperation',
// //         subtitle: 'ATS-Friendly Templates',
// //         icon: Icons.description,
// //         color: Colors.purple.shade300,
// //         textColor: Colors.purple.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'jobs',
// //         title: 'Jobs',
// //         subtitle: 'Find Opportunities',
// //         icon: Icons.work,
// //         color: Colors.cyan.shade300,
// //         textColor: Colors.cyan.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'aptitude',
// //         title: 'Aptitude Tests',
// //         subtitle: 'Practice & Analytics',
// //         icon: Icons.school,
// //         color: Colors.pink.shade300,
// //         textColor: Colors.pink.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'hackathons', // changed id accordingly
// //         title: 'Hackathons', // changed title from Mock Interviews to Hackathons
// //         subtitle: 'AI-Driven Feedback',
// //         icon: Icons.videocam,
// //         color: Colors.teal.shade400,
// //         textColor: Colors.teal.shade900,
// //       ),
// //       FeatureCard(
// //         id: 'innovation',
// //         title: 'Enterprenuer Hub',
// //         subtitle: 'Innovation Platform',
// //         icon: Icons.lightbulb,
// //         color: Colors.amber.shade300,
// //         textColor: Colors.amber.shade900,
// //       ),
// //     ];

// //     const darkGradient = LinearGradient(
// //       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
// //     );

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF9FAFB),
// //       appBar: _buildAppBar(context, darkGradient),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             Container(
// //               decoration: const BoxDecoration(
// //                 gradient: darkGradient,
// //                 borderRadius: BorderRadius.only(
// //                   bottomLeft: Radius.circular(24),
// //                   bottomRight: Radius.circular(24),
// //                 ),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text(
// //                       'Hi,',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const Text(
// //                       'Unlock Your Career',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 16),
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         color: Colors.white,
// //                         borderRadius: BorderRadius.circular(24),
// //                       ),
// //                       child: TextField(
// //                         decoration: InputDecoration(
// //                           hintText: 'Search Opportunities',
// //                           prefixIcon: Icon(
// //                             Icons.search,
// //                             color: Colors.grey.shade400,
// //                           ),
// //                           border: InputBorder.none,
// //                           contentPadding: const EdgeInsets.symmetric(
// //                             horizontal: 20,
// //                             vertical: 12,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.all(24),
// //               child: GridView.builder(
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                   crossAxisCount: 2,
// //                   crossAxisSpacing: 16,
// //                   mainAxisSpacing: 16,
// //                   childAspectRatio: 1,
// //                 ),
// //                 itemCount: features.length,
// //                 itemBuilder: (context, index) {
// //                   final feature = features[index];
// //                   return _buildFeatureCard(feature, context);
// //                 },
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   const Text(
// //                     'Who\'s using Student Hub?',
// //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Students and Professionals',
// //                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
// //                     Colors.blue.shade100,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Companies and Recruiters',
// //                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
// //                     Colors.purple.shade100,
// //                   ),
// //                   const SizedBox(height: 80),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder: (context) {
// //                 return AiCodeRunnerScreen();
// //               },
// //             ),
// //           );
// //         },
// //         child: const Icon(Icons.code),
// //         tooltip: 'View DSA Code',
// //       ),
// //       bottomNavigationBar: BottomNavigationBar(
// //         currentIndex: _selectedIndex,
// //         onTap: _onNavBarTap,
// //         type: BottomNavigationBarType.fixed,
// //         backgroundColor: Colors.white,
// //         selectedItemColor: Colors.blueAccent,
// //         unselectedItemColor: Colors.grey,
// //         elevation: 10,
// //         items: const [
// //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// //           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
// //           BottomNavigationBarItem(
// //             icon: Icon(Icons.play_circle_fill),
// //             label: 'Reels',
// //           ),
// //           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
// //           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
// //         ],
// //       ),
// //     );
// //   }

// //   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
// //     return AppBar(
// //       automaticallyImplyLeading: false,
// //       backgroundColor: Colors.transparent,
// //       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
// //       titleSpacing: 0,
// //       title: Padding(
// //         padding: const EdgeInsets.only(left: 24.0),
// //         child: Row(
// //           children: [
// //             Container(
// //               width: 40,
// //               height: 40,
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 shape: BoxShape.circle,
// //               ),
// //               child: Icon(
// //                 Icons.school,
// //                 color: Colors.blueGrey.shade700,
// //                 size: 24,
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             const Text(
// //               'Student Hub',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 20,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       actions: [
// //         const SizedBox(width: 12),
// //         const Icon(Icons.notifications, color: Colors.white),
// //         const SizedBox(width: 12),
// //         InkWell(
// //           onTap: () {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (context) => const BookApp()),
// //             );
// //           },
// //           borderRadius: BorderRadius.circular(50),
// //           child: const Icon(Icons.shopping_bag, color: Colors.white),
// //         ),
// //         SizedBox(width: 20),
// //       ],
// //     );
// //   }

// //   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
// //     return GestureDetector(
// //       onTap: () async {
// //         if (feature.id == 'hackathons') {
// //           // Navigate to Hackathons page on click
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //               builder: (context) => const StudentHackathonListScreen(),
// //             ),
// //           );
// //         } else if (feature.id == 'jobs') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder: (context) {
// //                 return StudentJobListScreen();
// //               },
// //             ),
// //           );
// //         } else if (feature.id == 'roadmaps') {
// //           // // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> RoadmapService()))
// //           // runApp(
// //           //   ChangeNotifierProvider(
// //           //     create: (_) => RoadmapService(),
// //           //     child: const AiRoadmapApp(),
// //           //   ),
// //           // );
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder:
// //                   (context) => ChangeNotifierProvider(
// //                     create: (_) => RoadmapService(),
// //                     child: const AiRoadmapApp(),
// //                   ),
// //             ),
// //           );
// //         } else if (feature.id == 'job_preperation') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
// //           );
// //         }
// //         //  else if (feature.id == 'innovation') {
// //         //   // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const StudentPitchDashboard()));
// //         //   final userId = FirebaseAuth.instance.currentUser?.uid;
// //         //   if (userId != null) {
// //         //     Navigator.of(context).push(
// //         //       MaterialPageRoute(
// //         //         builder: (context) => StudentPitchTabs(studentId: userId),
// //         //       ),
// //         //     );
// //         //   } else {
// //         //     // Handle case where user is not logged in
// //         //     ScaffoldMessenger.of(
// //         //       context,
// //         //     ).showSnackBar(const SnackBar(content: Text('Please login first')));
// //         //   }
// //         // }
// //         else if (feature.id == 'innovation') {
// //           // --- Loading indicator dikhane ke liye (Optional but recommended) ---
// //           showDialog(
// //             context: context,
// //             barrierDismissible: false,
// //             builder: (context) => Center(child: CircularProgressIndicator()),
// //           );

// //           try {
// //             // 1. Apni original app se current user ki ID lein
// //             final String? currentUserId =
// //                 FirebaseAuth.instance.currentUser?.uid;

// //             if (currentUserId == null) {
// //               Navigator.pop(context); // Loading indicator band karo
// //               ScaffoldMessenger.of(
// //                 context,
// //               ).showSnackBar(SnackBar(content: Text('User not logged in!')));
// //               return;
// //             }

// //             // 2. Uss ID se user ka data Firestore se fetch karein
// //             final userDoc =
// //                 await FirebaseFirestore.instance
// //                     .collection('users') // <-- Yeh aapne confirm kar diya hai!
// //                     .doc(currentUserId)
// //                     .get();

// //             if (!userDoc.exists) {
// //               Navigator.pop(context); // Loading indicator band karo
// //               ScaffoldMessenger.of(
// //                 context,
// //               ).showSnackBar(SnackBar(content: Text('User data not found!')));
// //               return;
// //             }

// //             final userData = userDoc.data() as Map<String, dynamic>;

// //             // 3. Apne original user data ko naye module ke user model mein convert karein
// //             // --- FIELD NAMES AAPKE SCREENSHOT KE HISAB SE UPDATE KIYE GAYE ---
// //             final ModuleUser.User studentUserForModule = ModuleUser.User(
// //               id: currentUserId, // Firebase Auth UID
// //               name:
// //                   userData['fullName'] ??
// //                   'Student User', // <-- 'fullName' use kiya
// //               email:
// //                   userData['email'] ??
// //                   'N-A', // 'email' aapke screenshot mein tha
// //               role: ModuleUser.UserRole.student,
// //               institutionName:
// //                   userData['collegeName'] ??
// //                   'N-A', // <-- 'collegeName' use kiya
// //               walletBalance:
// //                   (userData['walletBalance'] ?? 0.0)
// //                       .toDouble(), // Iska default rakha hai
// //             );

// //             Navigator.pop(context); // Loading indicator band karo

// //             // 4. Naye module ko push karein aur use uska apna Provider aur Theme dein
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(
// //                 builder:
// //                     (_) =>
// //                     // --- STEP 1: Naye Module ke liye Provider ---
// //                     ChangeNotifierProvider(
// //                       create:
// //                           (context) =>
// //                               ModuleProvider.AppProvider()
// //                                 // ...aur use real user data ke saath 'login' karwa dein
// //                                 ..login(studentUserForModule),
// //                       child:
// //                       // --- STEP 2: Aapka Theme widget ---
// //                       Theme(
// //                         data: ThemeData(
// //                           primaryColor: AppColors.primary,
// //                           scaffoldBackgroundColor: AppColors.gray50,
// //                           colorScheme: ColorScheme.fromSeed(
// //                             seedColor: AppColors.primary,
// //                             primary: AppColors.primary,
// //                           ),
// //                           textTheme: GoogleFonts.interTextTheme(
// //                             Theme.of(context).textTheme,
// //                           ),
// //                           useMaterial3: true,
// //                           appBarTheme: const AppBarTheme(
// //                             backgroundColor: AppColors.primary,
// //                             foregroundColor: Colors.white,
// //                             elevation: 0,
// //                           ),
// //                           elevatedButtonTheme: ElevatedButtonThemeData(
// //                             style: ElevatedButton.styleFrom(
// //                               backgroundColor: AppColors.primary,
// //                               foregroundColor: Colors.white,
// //                               padding: EdgeInsets.symmetric(
// //                                 horizontal: 24,
// //                                 vertical: 16,
// //                               ),
// //                               shape: RoundedRectangleBorder(
// //                                 // <-- TYPO YAHAN FIX KIYA GAYA HAI
// //                                 borderRadius: BorderRadius.all(
// //                                   Radius.circular(AppBorderRadius.md),
// //                                 ),
// //                               ),
// //                             ),
// //                           ),
// //                           inputDecorationTheme: InputDecorationTheme(
// //                             filled: true,
// //                             fillColor: Colors.white,
// //                             border: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(
// //                                 AppBorderRadius.md,
// //                               ),
// //                               borderSide: const BorderSide(
// //                                 color: AppColors.gray300,
// //                               ),
// //                             ),
// //                             enabledBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(
// //                                 AppBorderRadius.md,
// //                               ),
// //                               borderSide: const BorderSide(
// //                                 color: AppColors.gray300,
// //                               ),
// //                             ),
// //                             focusedBorder: OutlineInputBorder(
// //                               borderRadius: BorderRadius.circular(
// //                                 AppBorderRadius.md,
// //                               ),
// //                               borderSide: const BorderSide(
// //                                 color: AppColors.primary,
// //                                 width: 2,
// //                               ),
// //                             ),
// //                             contentPadding: const EdgeInsets.all(AppSpacing.md),
// //                           ),
// //                           cardTheme: CardTheme(
// //                             elevation: 0,
// //                             shape: RoundedRectangleBorder(
// //                               borderRadius: BorderRadius.circular(
// //                                 AppBorderRadius.lg,
// //                               ),
// //                             ),
// //                             color: Colors.white,
// //                           ),
// //                         ),
// //                         // --- STEP 3: Aapki Module ki Screen ---
// //                         child: const StudentDashboardScreen(),
// //                       ),
// //                     ),
// //               ),
// //             );
// //           } catch (e) {
// //             Navigator.pop(
// //               context,
// //             ); // Error hone par bhi loading indicator band karo
// //             ScaffoldMessenger.of(
// //               context,
// //             ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
// //           }
// //         } else {
// //           widget.onNavigate(feature.id);
// //         }
// //       },
// //       child: Container(
// //         decoration: BoxDecoration(
// //           color: feature.color,
// //           borderRadius: BorderRadius.circular(16),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.05),
// //               blurRadius: 4,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         padding: const EdgeInsets.all(16),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //           children: [
// //             Icon(feature.icon, size: 28, color: feature.textColor),
// //             Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   feature.title,
// //                   style: TextStyle(
// //                     color: feature.textColor,
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 4),
// //                 Text(
// //                   feature.subtitle,
// //                   style: TextStyle(
// //                     color: feature.textColor.withOpacity(0.8),
// //                     fontSize: 12,
// //                   ),
// //                 ),
// //               ],
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildUserCard(String title, String description, Color bgColor) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 4,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       padding: const EdgeInsets.all(20),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   description,
// //                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Container(
// //             width: 64,
// //             height: 64,
// //             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // class FeatureCard {
// //   final String id;
// //   final String title;
// //   final String subtitle;
// //   final IconData icon;
// //   final Color color;
// //   final Color textColor;

// //   FeatureCard({
// //     required this.id,
// //     required this.title,
// //     required this.subtitle,
// //     required this.icon,
// //     required this.color,
// //     required this.textColor,
// //   });
// // }

// /*******above code is final ********************************* */

// // import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
// // import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// // import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// // import 'package:educourse/student_login/view/book_app.dart';
// // import 'package:educourse/student_login/view/code_runner_screen.dart';
// // import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// // import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// // import 'package:educourse/student_login/view/road_map_service.dart';
// // import 'package:educourse/student_login/view/student_job_screen.dart';
// // import 'package:flutter/material.dart';
// // import 'package:educourse/student_login/view/student_notes.dart';
// // import 'package:provider/provider.dart';
// // // import 'package:educourse/startup_pitch/student/student_pitch_tabs.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// // class HomePage extends StatefulWidget {
// //   final Function(String) onNavigate;

// //   const HomePage({super.key, required this.onNavigate});

// //   @override
// //   _HomePageState createState() => _HomePageState();
// // }

// // class _HomePageState extends State<HomePage> {
// //   int _selectedIndex = 0;

// //   void _onNavBarTap(int index) {
// //     setState(() {
// //       _selectedIndex = index;
// //     });
// //     switch (index) {
// //       case 0:
// //         Navigator.pushAndRemoveUntil(
// //           context,
// //           MaterialPageRoute(
// //             builder: (context) => HomePage(onNavigate: widget.onNavigate),
// //           ),
// //           (route) => false, // removes all previous routes
// //         );
// //         break;
// //       case 1:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentNotes())),
// //         );
// //         break;
// //       case 2:
// //         widget.onNavigate('reels');
// //         break;
// //       case 3:
// //         // widget.onNavigate('community');
// //         Navigator.of(context).push(
// //           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
// //         );
// //         break;
// //       case 4:
// //         Navigator.push(
// //           context,
// //           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
// //         );
// //         break;
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     // --- YAHIN PAR AAP HAR CARD KO INDIVIDUALLY CONTROL KAR SAKTE HAIN ---
// //     final features = [
// //       FeatureCard(
// //         id: 'roadmaps',
// //         title: 'Career\nRoadmaps',
// //         subtitle: 'Personalized\nGuidance',
// //         icon: Icons.map,
// //         imagePath: 'assets/Student_Hub/career.png', // Aapka path
// //         color: Colors.blue.shade400,
// //         textColor: Colors.blue.shade900,
// //         // -- Card 1 ki settings (Aapke values) --
// //         imageWidth: 120.0,
// //         imageHeight: 120.0, // 250 ki jagah 150, taaki card mein fit ho
// //         imageRight: -10.0,
// //         imageBottom: 0.0,
// //         imageOpacity: 1, // Aapka value
// //       ),
// //       FeatureCard(
// //         id: 'job_preperation',
// //         title: 'Start Job Preperation',
// //         subtitle: 'ATS-Friendly\nTemplates',
// //         icon: Icons.description,
// //         imagePath: 'assets/Student_Hub/p3.png', // Aapka path
// //         color: Colors.purple.shade300,
// //         textColor: Colors.purple.shade900,
// //         // -- Card 2 ki settings --
// //         imageWidth: 160.0,
// //         imageHeight: 160.0,
// //         imageRight: -53.0,
// //         imageBottom: 0.0,
// //         imageOpacity: 1,
// //       ),
// //       FeatureCard(
// //         id: 'jobs',
// //         title: 'Jobs',
// //         subtitle: 'Find\nOpportunities',
// //         icon: Icons.work,
// //         imagePath: 'assets/Student_Hub/jobs.png', // Aapka path
// //         color: Colors.cyan.shade300,
// //         textColor: Colors.cyan.shade900,
// //         // -- Card 3 ki settings --
// //         imageWidth: 130.0,
// //         imageHeight: 130.0,
// //         imageRight: -18.0,
// //         imageBottom: -12,
// //         imageOpacity: 1,
// //       ),
// //       FeatureCard(
// //         id: 'aptitude',
// //         title: 'Aptitude\nTests',
// //         subtitle: 'Practice\nAnalytics',
// //         icon: Icons.school,
// //         imagePath: 'assets/Student_Hub/p4.png', // Aapka path
// //         color: Colors.pink.shade300,
// //         textColor: Colors.pink.shade900,
// //         // -- Card 4 ki settings --
// //         imageWidth: 140.0,
// //         imageHeight: 140.0,
// //         imageRight: -10.0,
// //         imageBottom: -8,
// //         imageOpacity: 1,
// //       ),
// //       FeatureCard(
// //         id: 'hackathons',
// //         title: 'Hackathons',
// //         subtitle: 'AI-Driven\nFeedback',
// //         icon: Icons.videocam,
// //         imagePath: 'assets/Student_Hub/Enterprenur.png', // Aapka path
// //         color: Colors.teal.shade400,
// //         textColor: Colors.teal.shade900,
// //         // -- Card 5 ki settings --
// //         imageWidth: 240.0,
// //         imageHeight: 240.0,
// //         imageRight: -60.0,
// //         imageBottom: -22,
// //         imageOpacity: 1,
// //       ),
// //       FeatureCard(
// //         id: 'innovation',
// //         title: 'Enterprenuer\nHub',
// //         subtitle: 'Innovation\nPlatform',
// //         icon: Icons.lightbulb,
// //         imagePath: 'assets/Student_Hub/p1.png', // Aapka path
// //         color: Colors.amber.shade300,
// //         textColor: Colors.amber.shade900,
// //         // -- Card 6 ki settings --
// //         imageWidth: 140.0,
// //         imageHeight: 140.0,
// //         imageRight: -8.0,
// //         imageBottom: -9,
// //         imageOpacity: 1,
// //       ),
// //     ];

// //     const darkGradient = LinearGradient(
// //       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
// //     );

// //     return Scaffold(
// //       backgroundColor: const Color(0xFFF9FAFB),
// //       appBar: _buildAppBar(context, darkGradient),
// //       body: SingleChildScrollView(
// //         child: Column(
// //           children: [
// //             Container(
// //               decoration: const BoxDecoration(
// //                 gradient: darkGradient,
// //                 borderRadius: BorderRadius.only(
// //                   bottomLeft: Radius.circular(24),
// //                   bottomRight: Radius.circular(24),
// //                 ),
// //               ),
// //               child: Padding(
// //                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   children: [
// //                     const Text(
// //                       'Hi,',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const Text(
// //                       'Unlock Your Career',
// //                       style: TextStyle(
// //                         color: Colors.white,
// //                         fontSize: 28,
// //                         fontWeight: FontWeight.w500,
// //                       ),
// //                     ),
// //                     const SizedBox(height: 16),
// //                     Container(
// //                       decoration: BoxDecoration(
// //                         color: Colors.white,
// //                         borderRadius: BorderRadius.circular(24),
// //                       ),
// //                       child: TextField(
// //                         decoration: InputDecoration(
// //                           hintText: 'Search Opportunities',
// //                           prefixIcon: Icon(
// //                             Icons.search,
// //                             color: Colors.grey.shade400,
// //                           ),
// //                           border: InputBorder.none,
// //                           contentPadding: const EdgeInsets.symmetric(
// //                             horizontal: 20,
// //                             vertical: 12,
// //                           ),
// //                         ),
// //                       ),
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.all(24),
// //               child: GridView.builder(
// //                 shrinkWrap: true,
// //                 physics: const NeverScrollableScrollPhysics(),
// //                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
// //                   crossAxisCount: 2,
// //                   crossAxisSpacing: 16,
// //                   mainAxisSpacing: 16,
// //                   childAspectRatio: 1, // Card ko square banata hai
// //                 ),
// //                 itemCount: features.length,
// //                 itemBuilder: (context, index) {
// //                   final feature = features[index];
// //                   // Yeh naye function ko call karega
// //                   return _buildFeatureCard(feature, context);
// //                 },
// //               ),
// //             ),
// //             Padding(
// //               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   const Text(
// //                     'Who\'s using Student Hub?',
// //                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Students and Professionals',
// //                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
// //                     Colors.blue.shade100,
// //                   ),
// //                   const SizedBox(height: 16),
// //                   _buildUserCard(
// //                     'Companies and Recruiters',
// //                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
// //                     Colors.purple.shade100,
// //                   ),
// //                   const SizedBox(height: 80),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder: (context) {
// //                 return AiCodeRunnerScreen();
// //               },
// //             ),
// //           );
// //         },
// //         tooltip: 'View DSA Code',
// //         child: const Icon(Icons.code),
// //       ),
// //       bottomNavigationBar: BottomNavigationBar(
// //         currentIndex: _selectedIndex,
// //         onTap: _onNavBarTap,
// //         type: BottomNavigationBarType.fixed,
// //         backgroundColor: Colors.white,
// //         selectedItemColor: Colors.blueAccent,
// //         unselectedItemColor: Colors.grey,
// //         elevation: 10,
// //         items: const [
// //           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
// //           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
// //           BottomNavigationBarItem(
// //             icon: Icon(Icons.play_circle_fill),
// //             label: 'Reels',
// //           ),
// //           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
// //           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
// //         ],
// //       ),
// //     );
// //   }

// //   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
// //     return AppBar(
// //       automaticallyImplyLeading: false,
// //       backgroundColor: Colors.transparent,
// //       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
// //       titleSpacing: 0,
// //       title: Padding(
// //         padding: const EdgeInsets.only(left: 24.0),
// //         child: Row(
// //           children: [
// //             Container(
// //               width: 40,
// //               height: 40,
// //               decoration: const BoxDecoration(
// //                 color: Colors.white,
// //                 shape: BoxShape.circle,
// //               ),
// //               child: Icon(
// //                 Icons.school,
// //                 color: Colors.blueGrey.shade700,
// //                 size: 24,
// //               ),
// //             ),
// //             const SizedBox(width: 8),
// //             const Text(
// //               'Student Hub',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 20,
// //                 fontWeight: FontWeight.w500,
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //       actions: [
// //         const SizedBox(width: 12),
// //         const Icon(Icons.notifications, color: Colors.white),
// //         const SizedBox(width: 12),
// //         InkWell(
// //           onTap: () {
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (context) => const BookApp()),
// //             );
// //           },
// //           borderRadius: BorderRadius.circular(50),
// //           child: const Icon(Icons.shopping_bag, color: Colors.white),
// //         ),
// //         SizedBox(width: 20),
// //       ],
// //     );
// //   }

// //   // --- YEH RAHA AAPKA NAYA, FIXED WIDGET ---
// //   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
// //     return GestureDetector(
// //       onTap: () {
// //         // --- Navigation Logic (Same as before) ---
// //         if (feature.id == 'hackathons') {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(
// //               builder: (context) => const StudentHackathonListScreen(),
// //             ),
// //           );
// //         } else if (feature.id == 'jobs') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder: (context) {
// //                 return StudentJobListScreen();
// //               },
// //             ),
// //           );
// //         } else if (feature.id == 'roadmaps') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(
// //               builder:
// //                   (context) => ChangeNotifierProvider(
// //                     create: (_) => RoadmapService(),
// //                     child: const AiRoadmapApp(),
// //                   ),
// //             ),
// //           );
// //         } else if (feature.id == 'job_preperation') {
// //           Navigator.of(context).push(
// //             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
// //           );
// //         } else if (feature.id == 'innovation') {
// //           Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (_) => const StudentDashboardScreen()),
// //           );
// //         } else {
// //           widget.onNavigate(feature.id);
// //         }
// //         // --- Navigation Logic Khatam ---
// //       },
// //       child: Container(
// //         decoration: BoxDecoration(
// //           color: feature.color,
// //           borderRadius: BorderRadius.circular(16),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.05),
// //               blurRadius: 4,
// //               offset: const Offset(0, 2),
// //             ),
// //           ],
// //         ),
// //         child: ClipRRect(
// //           borderRadius: BorderRadius.circular(16),
// //           child: Stack(
// //             children: [
// //               // --- 1. Image (Dynamic) ---
// //               // Yeh ab 'feature' object se values le raha hai
// //               Positioned(
// //                 right: feature.imageRight, // Dynamic
// //                 bottom: feature.imageBottom, // Dynamic
// //                 width: feature.imageWidth, // Dynamic
// //                 height: feature.imageHeight, // Dynamic
// //                 child: Opacity(
// //                   opacity: feature.imageOpacity, // Dynamic
// //                   child: Image.asset(
// //                     feature.imagePath,
// //                     fit: BoxFit.contain,
// //                     alignment: Alignment.bottomRight,
// //                   ),
// //                 ),
// //               ),

// //               // --- 2. Content (Icon + Text) ---
// //               // Yeh layout waisa hi hai jaisa aapne provide kiya tha
// //               Padding(
// //                 padding: const EdgeInsets.all(16),
// //                 child: Column(
// //                   crossAxisAlignment: CrossAxisAlignment.start,
// //                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                   children: [
// //                     // Icon (Top)
// //                     Icon(feature.icon, size: 28, color: feature.textColor),

// //                     // Text (Bottom)
// //                     Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text(
// //                           feature.title,
// //                           style: TextStyle(
// //                             color: feature.textColor,
// //                             fontSize: 15,
// //                             fontWeight: FontWeight.w600,
// //                           ),
// //                           softWrap: true,
// //                         ),
// //                         const SizedBox(height: 4),
// //                         Text(
// //                           feature.subtitle,
// //                           style: TextStyle(
// //                             color: feature.textColor.withOpacity(0.8),
// //                             fontSize: 12,
// //                           ),
// //                           softWrap: true,
// //                         ),
// //                       ],
// //                     ),
// //                   ],
// //                 ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //     );
// //   }

// //   Widget _buildUserCard(String title, String description, Color bgColor) {
// //     return Container(
// //       decoration: BoxDecoration(
// //         color: Colors.white,
// //         borderRadius: BorderRadius.circular(16),
// //         boxShadow: [
// //           BoxShadow(
// //             color: Colors.black.withOpacity(0.05),
// //             blurRadius: 4,
// //             offset: const Offset(0, 2),
// //           ),
// //         ],
// //       ),
// //       padding: const EdgeInsets.all(20),
// //       child: Row(
// //         children: [
// //           Expanded(
// //             child: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(
// //                   title,
// //                   style: const TextStyle(
// //                     fontSize: 16,
// //                     fontWeight: FontWeight.w600,
// //                   ),
// //                 ),
// //                 const SizedBox(height: 8),
// //                 Text(
// //                   description,
// //                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
// //                 ),
// //               ],
// //             ),
// //           ),
// //           const SizedBox(width: 16),
// //           Container(
// //             width: 64,
// //             height: 64,
// //             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }

// // // --- YEH RAHI AAPKI NAYI UPDATED CLASS ---
// // // Isse aap har card ko alag se control kar sakte hain
// // class FeatureCard {
// //   final String id;
// //   final String title;
// //   final String subtitle;
// //   final IconData icon;
// //   final String imagePath;
// //   final Color color;
// //   final Color textColor;

// //   // --- NAYI PROPERTIES JO CONTROL DETI HAIN ---
// //   final double imageWidth;
// //   final double imageHeight;
// //   final double imageRight;
// //   final double imageBottom;
// //   final double imageOpacity;

// //   FeatureCard({
// //     required this.id,
// //     required this.title,
// //     required this.subtitle,
// //     required this.icon,
// //     required this.imagePath,
// //     required this.color,
// //     required this.textColor,
// //     // --- NAYE PARAMETERS ---
// //     required this.imageWidth,
// //     required this.imageHeight,
// //     required this.imageRight,
// //     required this.imageBottom,
// //     this.imageOpacity = 1.0, // Default opacity 1.0
// //   });
// // }

// /********************************************above final code****************************/
// import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
// import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// import 'package:educourse/student_login/community_hub/widgets/student_profile_screen.dart';
// import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// import 'package:educourse/student_login/student_notes/student_notes.dart';
// import 'package:educourse/student_login/view/Reels_screen.dart';
// import 'package:educourse/student_login/view/book_app.dart';
// import 'package:educourse/student_login/view/code_runner_screen.dart';
// import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// import 'package:educourse/student_login/view/industry_explore.dart';
// import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// import 'package:educourse/student_login/view/profile_screen.dart';
// import 'package:educourse/student_login/view/road_map_service.dart';
// import 'package:educourse/student_login/view/student_diary.dart.dart';
// import 'package:educourse/student_login/view/student_expense_manager.dart';
// import 'package:educourse/student_login/view/student_help_support.dart';
// import 'package:educourse/student_login/view/student_job_screen.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/student_login/view/student_notes.dart';
// import 'package:provider/provider.dart';

// class HomePage extends StatefulWidget {
//   final Function(String) onNavigate;

//   const HomePage({super.key, required this.onNavigate});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   void _onNavBarTap(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//     switch (index) {
//       case 0:
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomePage(onNavigate: widget.onNavigate),
//           ),
//           (route) => false,
//         );
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentNotesApp())),
//         );
//         break;
//       case 2:
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (context) => ChangeNotifierProvider(
//                   create: (_) => ReelsService(),
//                   child: const TechReelsPage(),
//                 ),
//           ),
//         );

//       case 3:
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
//         );
//         break;
//       case 4:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
//         );
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final features = [
//       FeatureCard(
//         id: 'roadmaps',
//         title: 'Career\nRoadmaps',
//         subtitle: 'Personalized\nGuidance',
//         icon: Icons.map,
//         imagePath: 'assets/Student_Hub/career.png',
//         color: Colors.blue.shade400,
//         textColor: Colors.blue.shade900,
//         imageWidth: 120.0,
//         imageHeight: 120.0,
//         imageRight: -10.0,
//         imageBottom: 0.0,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'job_preperation',
//         title: 'Start Job Preperation',
//         subtitle: 'ATS-Friendly\nTemplates',
//         icon: Icons.description,
//         imagePath: 'assets/Student_Hub/p3.png',
//         color: Colors.purple.shade300,
//         textColor: Colors.purple.shade900,
//         imageWidth: 160.0,
//         imageHeight: 160.0,
//         imageRight: -53.0,
//         imageBottom: 0.0,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'jobs',
//         title: 'Jobs',
//         subtitle: 'Find\nOpportunities',
//         icon: Icons.work,
//         imagePath: 'assets/Student_Hub/jobs.png',
//         color: Colors.cyan.shade300,
//         textColor: Colors.cyan.shade900,
//         imageWidth: 130.0,
//         imageHeight: 130.0,
//         imageRight: -18.0,
//         imageBottom: -12,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'Industry',
//         title: 'Industry\nShoecase',
//         subtitle: 'Professional\nWork\nPortfolio',
//         icon: Icons.school,
//         imagePath: 'assets/Student_Hub/p4.png',
//         color: Colors.pink.shade300,
//         textColor: Colors.pink.shade900,
//         imageWidth: 140.0,
//         imageHeight: 140.0,
//         imageRight: -10.0,
//         imageBottom: -8,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'hackathons',
//         title: 'Hackathons',
//         subtitle: 'AI-Driven\nFeedback',
//         icon: Icons.videocam,
//         imagePath: 'assets/Student_Hub/Enterprenur.png',
//         color: Colors.teal.shade400,
//         textColor: Colors.teal.shade900,
//         imageWidth: 240.0,
//         imageHeight: 240.0,
//         imageRight: -60.0,
//         imageBottom: -22,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'innovation',
//         title: 'Enterprenuer\nHub',
//         subtitle: 'Innovation\nPlatform',
//         icon: Icons.lightbulb,
//         imagePath: 'assets/Student_Hub/p1.png',
//         color: Colors.amber.shade300,
//         textColor: Colors.amber.shade900,
//         imageWidth: 140.0,
//         imageHeight: 140.0,
//         imageRight: -8.0,
//         imageBottom: -9,
//         imageOpacity: 1,
//       ),
//     ];

//     const darkGradient = LinearGradient(
//       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: _buildAppBar(context, darkGradient),
//       drawer: _buildAppDrawer(context),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: darkGradient,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(24),
//                   bottomRight: Radius.circular(24),
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Hi,',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const Text(
//                       'Unlock Your Career',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Search Opportunities',
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.grey.shade400,
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 12,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 1,
//                 ),
//                 itemCount: features.length,
//                 itemBuilder: (context, index) {
//                   final feature = features[index];
//                   return _buildFeatureCard(feature, context);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Who\'s using Student Hub?',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Students and Professionals',
//                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
//                     Colors.blue.shade100,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Companies and Recruiters',
//                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
//                     Colors.purple.shade100,
//                   ),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.of(
//             context,
//           ).push(MaterialPageRoute(builder: (context) => AiCodeRunnerScreen()));
//         },
//         tooltip: 'Run Code with AI',
//         backgroundColor: const Color.fromARGB(
//           255,
//           1,
//           26,
//           64,
//         ), // Dark Purple (same as AppBar)
//         elevation: 6,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16), // makes it less basic
//         ),
//         child: const Icon(
//           Icons.code,
//           size: 28,
//           color: Colors.white, // keeps icon visible
//         ),
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onNavBarTap,
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         elevation: 10,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.play_circle_fill),
//             label: 'Reels',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
//         ],
//       ),
//     );
//   }

//   // ===== APP BAR WITH HAMBURGER MENU =====
//   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
//     return AppBar(
//       automaticallyImplyLeading:
//           true, // ✅ CHANGED TO TRUE - Shows hamburger menu
//       backgroundColor: Colors.transparent,
//       foregroundColor: Colors.white,
//       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
//       titleSpacing: 0,

//       title: Padding(
//         padding: const EdgeInsets.only(left: 8.0),
//         child: Row(
//           children: [
//             Container(
//               width: 40,
//               height: 40,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.school,
//                 color: Colors.blueGrey.shade700,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'Student Hub',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//       //  String currentUserId = '10';
//       actions: [
//         const SizedBox(width: 12),
//         const Icon(Icons.notifications, color: Colors.white),
//         const SizedBox(width: 12),
//         InkWell(
//           onTap: () {
//             final user = FirebaseAuth.instance.currentUser;
//             if (user != null) {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => StudentProfileScreen(userId: user.uid),
//                 ),
//               );
//             }
//           },
//           borderRadius: BorderRadius.circular(50),
//           child: const Icon(Icons.person, color: Colors.white),
//         ),
//         const SizedBox(width: 20),
//       ],
//     );
//   }

//   // ===== APP DRAWER WITH LOGIC =====
//   Widget _buildAppDrawer(BuildContext context) {

//     return Drawer(
//       child: ListView(
//         padding: EdgeInsets.zero,
//         children: [
//           // Drawer Header
//           DrawerHeader(
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   Color.fromARGB(255, 5, 30, 73),
//                   Color.fromARGB(255, 1, 44, 65),
//                 ],
//               ),
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 Container(
//                   width: 60,
//                   height: 60,
//                   decoration: const BoxDecoration(
//                     color: Colors.white,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     Icons.account_circle,
//                     size: 60,
//                     color: Colors.blue.shade600,
//                   ),
//                 ),
//                 const SizedBox(height: 12),
//                 const Text(
//                   'John Doe',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 const Text(
//                   'john.doe@example.com',
//                   style: TextStyle(color: Colors.white70, fontSize: 12),
//                 ),
//               ],
//             ),
//           ),

//           // Home
//           ListTile(
//             leading: const Icon(Icons.home),
//             title: const Text('Home'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.pushAndRemoveUntil(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => HomePage(onNavigate: widget.onNavigate),
//                 ),
//                 (route) => false,
//               );
//             },
//           ),

//           // Academics
//           ListTile(
//             leading: const Icon(Icons.school),
//             title: const Text('Academics'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const StudentNotesApp(),
//                 ),
//               );
//             },
//           ),

//           // Health & Fitness
//           ListTile(
//             leading: const Icon(Icons.favorite),
//             title: const Text('Dairy'),
//             onTap: () {
//               //Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const StudentDiaryApp(),
//                 ),
//               );
//             },
//           ),

//           // Community Hub
//           ListTile(
//             leading: const Icon(Icons.group),
//             title: const Text('Expense Manager'),
//             onTap: () {
//               Navigator.pop(context);
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => const StudentExpenseApp(),
//                 ),
//               );
//             },
//           ),

//           // Store
//           ListTile(
//             leading: const Icon(Icons.shopping_bag),
//             title: const Text('Store'),
//             onTap: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(builder: (context) => const BookApp()),
//               );
//             },
//           ),

//           const Divider(height: 24),

//           // Settings
//           ListTile(
//             leading: const Icon(Icons.settings),
//             title: const Text('Settings'),
//             onTap: () {
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('Settings - Coming soon')),
//               );
//             },
//           ),

//           // Help & Support
//           ListTile(
//             leading: const Icon(Icons.help_outline),
//             title: const Text('Help & Support'),
//             onTap: () {
//               Navigator.of(context).push(
//                 MaterialPageRoute(builder: (context) => const SupportPage()),
//               );
//               // ScaffoldMessenger.of(context).showSnackBar(
//               //   const SnackBar(content: Text('Help & Support - Coming soon')),
//               // );
//             },
//           ),

//           // About
//           ListTile(
//             leading: const Icon(Icons.info_outline),
//             title: const Text('About'),
//             onTap: () {
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text('About - Coming soon')),
//               );
//             },
//           ),

//           const Divider(height: 24),

//           // Logout
//           ListTile(
//             leading: Icon(Icons.logout, color: Colors.red.shade600),
//             title: Text(
//               'Logout',
//               style: TextStyle(
//                 color: Colors.red.shade600,
//                 fontWeight: FontWeight.w600,
//               ),
//             ),
//             onTap: () {
//               Navigator.pop(context);
//               showDialog(
//                 context: context,
//                 builder:
//                     (context) => AlertDialog(
//                       title: const Text('Logout'),
//                       content: const Text('Are you sure you want to logout?'),
//                       actions: [
//                         TextButton(
//                           onPressed: () => Navigator.pop(context),
//                           child: const Text('Cancel'),
//                         ),
//                         ElevatedButton(
//                           onPressed: () {
//                             Navigator.pop(context);
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               const SnackBar(
//                                 content: Text('Logged out successfully'),
//                               ),
//                             );
//                           },
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.red.shade600,
//                           ),
//                           child: const Text(
//                             'Logout',
//                             style: TextStyle(color: Colors.white),
//                           ),
//                         ),
//                       ],
//                     ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (feature.id == 'hackathons') {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const StudentHackathonListScreen(),
//             ),
//           );
//         } else if (feature.id == 'jobs') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return StudentJobListScreen();
//               },
//             ),
//           );
//         } else if (feature.id == 'roadmaps') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder:
//                   (context) => ChangeNotifierProvider(
//                     create: (_) => RoadmapService(),
//                     child: const AiRoadmapApp(),
//                   ),
//             ),
//           );
//         } else if (feature.id == 'job_preperation') {
//           Navigator.of(context).push(
//             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
//           );
//         } else if (feature.id == 'Industry') {
//           Navigator.of(
//             context,
//           ).push(MaterialPageRoute(builder: (_) => const IndustryExplore()));
//         } else if (feature.id == 'innovation') {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const StudentDashboardScreen()),
//           );
//         } else {
//           widget.onNavigate(feature.id);
//         }
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: feature.color,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Stack(
//             children: [
//               Positioned(
//                 right: feature.imageRight,
//                 bottom: feature.imageBottom,
//                 width: feature.imageWidth,
//                 height: feature.imageHeight,
//                 child: Opacity(
//                   opacity: feature.imageOpacity,
//                   child: Image.asset(
//                     feature.imagePath,
//                     fit: BoxFit.contain,
//                     alignment: Alignment.bottomRight,
//                   ),
//                 ),
//               ),
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Icon(feature.icon, size: 28, color: feature.textColor),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           feature.title,
//                           style: TextStyle(
//                             color: feature.textColor,
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           softWrap: true,
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           feature.subtitle,
//                           style: TextStyle(
//                             color: feature.textColor.withOpacity(0.8),
//                             fontSize: 12,
//                           ),
//                           softWrap: true,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildUserCard(String title, String description, Color bgColor) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   description,
//                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 16),
//           Container(
//             width: 64,
//             height: 64,
//             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class FeatureCard {
//   final String id;
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final String imagePath;
//   final Color color;
//   final Color textColor;

//   final double imageWidth;
//   final double imageHeight;
//   final double imageRight;
//   final double imageBottom;
//   final double imageOpacity;

//   FeatureCard({
//     required this.id,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.imagePath,
//     required this.color,
//     required this.textColor,
//     required this.imageWidth,
//     required this.imageHeight,
//     required this.imageRight,
//     required this.imageBottom,
//     this.imageOpacity = 1.0,
//   });
// }
/**********************************above original code****************************************** */

// import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// import 'package:educourse/student_login/view/book_app.dart';
// import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// import 'package:educourse/student_login/view/road_map_service.dart';
// import 'package:educourse/student_login/view/student_job_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/student_login/view/student_notes.dart';
// import 'package:provider/provider.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// class HomePage extends StatefulWidget {
//   final Function(String) onNavigate;

//   const HomePage({super.key, required this.onNavigate});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   void _onNavBarTap(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//     switch (index) {
//       case 0:
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomePage(onNavigate: widget.onNavigate),
//           ),
//           (route) => false, // removes all previous routes
//         );
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentNotes())),
//         );
//         break;
//       case 2:
//         widget.onNavigate('reels');
//         break;
//       case 3:
//         // widget.onNavigate('community');
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
//         );
//         break;
//       case 4:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
//         );
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final features = [
//       FeatureCard(
//         id: 'roadmaps',
//         title: 'Career Roadmaps',
//         subtitle: 'Personalized Guidance',
//         icon: Icons.map,
//         color: Colors.blue.shade400,
//         textColor: Colors.blue.shade900,
//       ),
//       FeatureCard(
//         id: 'job_preperation',
//         title: 'Start Job Preperation',
//         subtitle: 'ATS-Friendly Templates',
//         icon: Icons.description,
//         color: Colors.purple.shade300,
//         textColor: Colors.purple.shade900,
//       ),
//       FeatureCard(
//         id: 'jobs',
//         title: 'Jobs',
//         subtitle: 'Find Opportunities',
//         icon: Icons.work,
//         color: Colors.cyan.shade300,
//         textColor: Colors.cyan.shade900,
//       ),
//       FeatureCard(
//         id: 'aptitude',
//         title: 'Aptitude Tests',
//         subtitle: 'Practice & Analytics',
//         icon: Icons.school,
//         color: Colors.pink.shade300,
//         textColor: Colors.pink.shade900,
//       ),
//       FeatureCard(
//         id: 'hackathons', // changed id accordingly
//         title: 'Hackathons', // changed title from Mock Interviews to Hackathons
//         subtitle: 'AI-Driven Feedback',
//         icon: Icons.videocam,
//         color: Colors.teal.shade400,
//         textColor: Colors.teal.shade900,
//       ),
//       FeatureCard(
//         id: 'innovation',
//         title: 'Enterprenuer Hub',
//         subtitle: 'Innovation Platform',
//         icon: Icons.lightbulb,
//         color: Colors.amber.shade300,
//         textColor: Colors.amber.shade900,
//       ),
//     ];

//     const darkGradient = LinearGradient(
//       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: _buildAppBar(context, darkGradient),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: darkGradient,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(24),
//                   bottomRight: Radius.circular(24),
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Hi,',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const Text(
//                       'Unlock Your Career',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Search Opportunities',
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.grey.shade400,
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 12,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 1,
//                 ),
//                 itemCount: features.length,
//                 itemBuilder: (context, index) {
//                   final feature = features[index];
//                   return _buildFeatureCard(feature, context);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Who\'s using Student Hub?',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Students and Professionals',
//                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
//                     Colors.blue.shade100,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Companies and Recruiters',
//                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
//                     Colors.purple.shade100,
//                   ),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onNavBarTap,
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         elevation: 10,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.play_circle_fill),
//             label: 'Reels',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
//         ],
//       ),
//     );
//   }

//   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       backgroundColor: Colors.transparent,
//       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
//       titleSpacing: 0,
//       title: Padding(
//         padding: const EdgeInsets.only(left: 24.0),
//         child: Row(
//           children: [
//             Container(
//               width: 40,
//               height: 40,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.school,
//                 color: Colors.blueGrey.shade700,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'Student Hub',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         const SizedBox(width: 12),
//         const Icon(Icons.notifications, color: Colors.white),
//         const SizedBox(width: 12),
//         InkWell(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const BookApp()),
//             );
//           },
//           borderRadius: BorderRadius.circular(50),
//           child: const Icon(Icons.shopping_bag, color: Colors.white),
//         ),
//         SizedBox(width: 20),
//       ],
//     );
//   }

//   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         if (feature.id == 'hackathons') {
//           // Navigate to Hackathons page on click
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const StudentHackathonListScreen(),
//             ),
//           );
//         } else if (feature.id == 'jobs') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return StudentJobListScreen();
//               },
//             ),
//           );
//         } else if (feature.id == 'roadmaps') {
//           // // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> RoadmapService()))
//           // runApp(
//           //   ChangeNotifierProvider(
//           //     create: (_) => RoadmapService(),
//           //     child: const AiRoadmapApp(),
//           //   ),
//           // );
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder:
//                   (context) => ChangeNotifierProvider(
//                     create: (_) => RoadmapService(),
//                     child: const AiRoadmapApp(),
//                   ),
//             ),
//           );
//         } else if (feature.id == 'job_preperation') {
//           Navigator.of(context).push(
//             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
//           );
//         } else {
//           widget.onNavigate(feature.id);
//         }
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: feature.color,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Icon(feature.icon, size: 28, color: feature.textColor),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   feature.title,
//                   style: TextStyle(
//                     color: feature.textColor,
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   feature.subtitle,
//                   style: TextStyle(
//                     color: feature.textColor.withOpacity(0.8),
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildUserCard(String title, String description, Color bgColor) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   description,
//                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 16),
//           Container(
//             width: 64,
//             height: 64,
//             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class FeatureCard {
//   final String id;
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final Color color;
//   final Color textColor;

//   FeatureCard({
//     required this.id,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.color,
//     required this.textColor,
//   });
// }
/********************* this is the final code********************************* */

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:educourse/innovation_start_up/models/user_model.dart'
//     as ModuleUser;
// import 'package:educourse/innovation_start_up/providers/app_provider.dart'
//     as ModuleProvider;
// import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
// import 'package:educourse/innovation_start_up/utils/constants.dart';
// import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// import 'package:educourse/student_login/view/book_app.dart';
// import 'package:educourse/student_login/view/code_runner_screen.dart';
// import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// import 'package:educourse/student_login/view/road_map_service.dart';
// import 'package:educourse/student_login/view/student_job_screen.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/student_login/view/student_notes.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// // import 'package:educourse/startup_pitch/student/student_pitch_tabs.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// class HomePage extends StatefulWidget {
//   final Function(String) onNavigate;

//   const HomePage({super.key, required this.onNavigate});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   void _onNavBarTap(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//     switch (index) {
//       case 0:
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomePage(onNavigate: widget.onNavigate),
//           ),
//           (route) => false, // removes all previous routes
//         );
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentNotes())),
//         );
//         break;
//       case 2:
//         widget.onNavigate('reels');
//         break;
//       case 3:
//         // widget.onNavigate('community');
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
//         );
//         break;
//       case 4:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
//         );
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final features = [
//       FeatureCard(
//         id: 'roadmaps',
//         title: 'Career Roadmaps',
//         subtitle: 'Personalized Guidance',
//         icon: Icons.map,
//         color: Colors.blue.shade400,
//         textColor: Colors.blue.shade900,
//       ),
//       FeatureCard(
//         id: 'job_preperation',
//         title: 'Start Job Preperation',
//         subtitle: 'ATS-Friendly Templates',
//         icon: Icons.description,
//         color: Colors.purple.shade300,
//         textColor: Colors.purple.shade900,
//       ),
//       FeatureCard(
//         id: 'jobs',
//         title: 'Jobs',
//         subtitle: 'Find Opportunities',
//         icon: Icons.work,
//         color: Colors.cyan.shade300,
//         textColor: Colors.cyan.shade900,
//       ),
//       FeatureCard(
//         id: 'aptitude',
//         title: 'Aptitude Tests',
//         subtitle: 'Practice & Analytics',
//         icon: Icons.school,
//         color: Colors.pink.shade300,
//         textColor: Colors.pink.shade900,
//       ),
//       FeatureCard(
//         id: 'hackathons', // changed id accordingly
//         title: 'Hackathons', // changed title from Mock Interviews to Hackathons
//         subtitle: 'AI-Driven Feedback',
//         icon: Icons.videocam,
//         color: Colors.teal.shade400,
//         textColor: Colors.teal.shade900,
//       ),
//       FeatureCard(
//         id: 'innovation',
//         title: 'Enterprenuer Hub',
//         subtitle: 'Innovation Platform',
//         icon: Icons.lightbulb,
//         color: Colors.amber.shade300,
//         textColor: Colors.amber.shade900,
//       ),
//     ];

//     const darkGradient = LinearGradient(
//       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: _buildAppBar(context, darkGradient),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: darkGradient,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(24),
//                   bottomRight: Radius.circular(24),
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Hi,',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const Text(
//                       'Unlock Your Career',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Search Opportunities',
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.grey.shade400,
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 12,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 1,
//                 ),
//                 itemCount: features.length,
//                 itemBuilder: (context, index) {
//                   final feature = features[index];
//                   return _buildFeatureCard(feature, context);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Who\'s using Student Hub?',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Students and Professionals',
//                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
//                     Colors.blue.shade100,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Companies and Recruiters',
//                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
//                     Colors.purple.shade100,
//                   ),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return AiCodeRunnerScreen();
//               },
//             ),
//           );
//         },
//         child: const Icon(Icons.code),
//         tooltip: 'View DSA Code',
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onNavBarTap,
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         elevation: 10,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.play_circle_fill),
//             label: 'Reels',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
//         ],
//       ),
//     );
//   }

//   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       backgroundColor: Colors.transparent,
//       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
//       titleSpacing: 0,
//       title: Padding(
//         padding: const EdgeInsets.only(left: 24.0),
//         child: Row(
//           children: [
//             Container(
//               width: 40,
//               height: 40,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.school,
//                 color: Colors.blueGrey.shade700,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'Student Hub',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         const SizedBox(width: 12),
//         const Icon(Icons.notifications, color: Colors.white),
//         const SizedBox(width: 12),
//         InkWell(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const BookApp()),
//             );
//           },
//           borderRadius: BorderRadius.circular(50),
//           child: const Icon(Icons.shopping_bag, color: Colors.white),
//         ),
//         SizedBox(width: 20),
//       ],
//     );
//   }

//   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
//     return GestureDetector(
//       onTap: () async {
//         if (feature.id == 'hackathons') {
//           // Navigate to Hackathons page on click
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const StudentHackathonListScreen(),
//             ),
//           );
//         } else if (feature.id == 'jobs') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return StudentJobListScreen();
//               },
//             ),
//           );
//         } else if (feature.id == 'roadmaps') {
//           // // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> RoadmapService()))
//           // runApp(
//           //   ChangeNotifierProvider(
//           //     create: (_) => RoadmapService(),
//           //     child: const AiRoadmapApp(),
//           //   ),
//           // );
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder:
//                   (context) => ChangeNotifierProvider(
//                     create: (_) => RoadmapService(),
//                     child: const AiRoadmapApp(),
//                   ),
//             ),
//           );
//         } else if (feature.id == 'job_preperation') {
//           Navigator.of(context).push(
//             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
//           );
//         }
//         //  else if (feature.id == 'innovation') {
//         //   // Navigator.of(context).push(MaterialPageRoute(builder: (context)=> const StudentPitchDashboard()));
//         //   final userId = FirebaseAuth.instance.currentUser?.uid;
//         //   if (userId != null) {
//         //     Navigator.of(context).push(
//         //       MaterialPageRoute(
//         //         builder: (context) => StudentPitchTabs(studentId: userId),
//         //       ),
//         //     );
//         //   } else {
//         //     // Handle case where user is not logged in
//         //     ScaffoldMessenger.of(
//         //       context,
//         //     ).showSnackBar(const SnackBar(content: Text('Please login first')));
//         //   }
//         // }
//         else if (feature.id == 'innovation') {
//           // --- Loading indicator dikhane ke liye (Optional but recommended) ---
//           showDialog(
//             context: context,
//             barrierDismissible: false,
//             builder: (context) => Center(child: CircularProgressIndicator()),
//           );

//           try {
//             // 1. Apni original app se current user ki ID lein
//             final String? currentUserId =
//                 FirebaseAuth.instance.currentUser?.uid;

//             if (currentUserId == null) {
//               Navigator.pop(context); // Loading indicator band karo
//               ScaffoldMessenger.of(
//                 context,
//               ).showSnackBar(SnackBar(content: Text('User not logged in!')));
//               return;
//             }

//             // 2. Uss ID se user ka data Firestore se fetch karein
//             final userDoc =
//                 await FirebaseFirestore.instance
//                     .collection('users') // <-- Yeh aapne confirm kar diya hai!
//                     .doc(currentUserId)
//                     .get();

//             if (!userDoc.exists) {
//               Navigator.pop(context); // Loading indicator band karo
//               ScaffoldMessenger.of(
//                 context,
//               ).showSnackBar(SnackBar(content: Text('User data not found!')));
//               return;
//             }

//             final userData = userDoc.data() as Map<String, dynamic>;

//             // 3. Apne original user data ko naye module ke user model mein convert karein
//             // --- FIELD NAMES AAPKE SCREENSHOT KE HISAB SE UPDATE KIYE GAYE ---
//             final ModuleUser.User studentUserForModule = ModuleUser.User(
//               id: currentUserId, // Firebase Auth UID
//               name:
//                   userData['fullName'] ??
//                   'Student User', // <-- 'fullName' use kiya
//               email:
//                   userData['email'] ??
//                   'N-A', // 'email' aapke screenshot mein tha
//               role: ModuleUser.UserRole.student,
//               institutionName:
//                   userData['collegeName'] ??
//                   'N-A', // <-- 'collegeName' use kiya
//               walletBalance:
//                   (userData['walletBalance'] ?? 0.0)
//                       .toDouble(), // Iska default rakha hai
//             );

//             Navigator.pop(context); // Loading indicator band karo

//             // 4. Naye module ko push karein aur use uska apna Provider aur Theme dein
//             Navigator.push(
//               context,
//               MaterialPageRoute(
//                 builder:
//                     (_) =>
//                     // --- STEP 1: Naye Module ke liye Provider ---
//                     ChangeNotifierProvider(
//                       create:
//                           (context) =>
//                               ModuleProvider.AppProvider()
//                                 // ...aur use real user data ke saath 'login' karwa dein
//                                 ..login(studentUserForModule),
//                       child:
//                       // --- STEP 2: Aapka Theme widget ---
//                       Theme(
//                         data: ThemeData(
//                           primaryColor: AppColors.primary,
//                           scaffoldBackgroundColor: AppColors.gray50,
//                           colorScheme: ColorScheme.fromSeed(
//                             seedColor: AppColors.primary,
//                             primary: AppColors.primary,
//                           ),
//                           textTheme: GoogleFonts.interTextTheme(
//                             Theme.of(context).textTheme,
//                           ),
//                           useMaterial3: true,
//                           appBarTheme: const AppBarTheme(
//                             backgroundColor: AppColors.primary,
//                             foregroundColor: Colors.white,
//                             elevation: 0,
//                           ),
//                           elevatedButtonTheme: ElevatedButtonThemeData(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.primary,
//                               foregroundColor: Colors.white,
//                               padding: EdgeInsets.symmetric(
//                                 horizontal: 24,
//                                 vertical: 16,
//                               ),
//                               shape: RoundedRectangleBorder(
//                                 // <-- TYPO YAHAN FIX KIYA GAYA HAI
//                                 borderRadius: BorderRadius.all(
//                                   Radius.circular(AppBorderRadius.md),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           inputDecorationTheme: InputDecorationTheme(
//                             filled: true,
//                             fillColor: Colors.white,
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppBorderRadius.md,
//                               ),
//                               borderSide: const BorderSide(
//                                 color: AppColors.gray300,
//                               ),
//                             ),
//                             enabledBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppBorderRadius.md,
//                               ),
//                               borderSide: const BorderSide(
//                                 color: AppColors.gray300,
//                               ),
//                             ),
//                             focusedBorder: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppBorderRadius.md,
//                               ),
//                               borderSide: const BorderSide(
//                                 color: AppColors.primary,
//                                 width: 2,
//                               ),
//                             ),
//                             contentPadding: const EdgeInsets.all(AppSpacing.md),
//                           ),
//                           cardTheme: CardTheme(
//                             elevation: 0,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(
//                                 AppBorderRadius.lg,
//                               ),
//                             ),
//                             color: Colors.white,
//                           ),
//                         ),
//                         // --- STEP 3: Aapki Module ki Screen ---
//                         child: const StudentDashboardScreen(),
//                       ),
//                     ),
//               ),
//             );
//           } catch (e) {
//             Navigator.pop(
//               context,
//             ); // Error hone par bhi loading indicator band karo
//             ScaffoldMessenger.of(
//               context,
//             ).showSnackBar(SnackBar(content: Text('An error occurred: $e')));
//           }
//         } else {
//           widget.onNavigate(feature.id);
//         }
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: feature.color,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Icon(feature.icon, size: 28, color: feature.textColor),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   feature.title,
//                   style: TextStyle(
//                     color: feature.textColor,
//                     fontSize: 15,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   feature.subtitle,
//                   style: TextStyle(
//                     color: feature.textColor.withOpacity(0.8),
//                     fontSize: 12,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildUserCard(String title, String description, Color bgColor) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   description,
//                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 16),
//           Container(
//             width: 64,
//             height: 64,
//             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class FeatureCard {
//   final String id;
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final Color color;
//   final Color textColor;

//   FeatureCard({
//     required this.id,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.color,
//     required this.textColor,
//   });
// }

/*******above code is final ********************************* */

// import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
// import 'package:educourse/student_login/community_hub/community_hub_page.dart';
// import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
// import 'package:educourse/student_login/view/book_app.dart';
// import 'package:educourse/student_login/view/code_runner_screen.dart';
// import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
// import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// import 'package:educourse/student_login/view/road_map_service.dart';
// import 'package:educourse/student_login/view/student_job_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/student_login/view/student_notes.dart';
// import 'package:provider/provider.dart';
// // import 'package:educourse/startup_pitch/student/student_pitch_tabs.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package/educourse/student_login/view/job_preperation/place_pred_hub.dart';
// // import 'package:educourse/student_login/view/job_preperation/place_prep_hub.dart';

// class HomePage extends StatefulWidget {
//   final Function(String) onNavigate;

//   const HomePage({super.key, required this.onNavigate});

//   @override
//   _HomePageState createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   int _selectedIndex = 0;

//   void _onNavBarTap(int index) {
//     setState(() {
//       _selectedIndex = index;
//     });
//     switch (index) {
//       case 0:
//         Navigator.pushAndRemoveUntil(
//           context,
//           MaterialPageRoute(
//             builder: (context) => HomePage(onNavigate: widget.onNavigate),
//           ),
//           (route) => false, // removes all previous routes
//         );
//         break;
//       case 1:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentNotes())),
//         );
//         break;
//       case 2:
//         widget.onNavigate('reels');
//         break;
//       case 3:
//         // widget.onNavigate('community');
//         Navigator.of(context).push(
//           MaterialPageRoute(builder: (context) => const CommunityHubPage()),
//         );
//         break;
//       case 4:
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
//         );
//         break;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // --- YAHIN PAR AAP HAR CARD KO INDIVIDUALLY CONTROL KAR SAKTE HAIN ---
//     final features = [
//       FeatureCard(
//         id: 'roadmaps',
//         title: 'Career\nRoadmaps',
//         subtitle: 'Personalized\nGuidance',
//         icon: Icons.map,
//         imagePath: 'assets/Student_Hub/career.png', // Aapka path
//         color: Colors.blue.shade400,
//         textColor: Colors.blue.shade900,
//         // -- Card 1 ki settings (Aapke values) --
//         imageWidth: 120.0,
//         imageHeight: 120.0, // 250 ki jagah 150, taaki card mein fit ho
//         imageRight: -10.0,
//         imageBottom: 0.0,
//         imageOpacity: 1, // Aapka value
//       ),
//       FeatureCard(
//         id: 'job_preperation',
//         title: 'Start Job Preperation',
//         subtitle: 'ATS-Friendly\nTemplates',
//         icon: Icons.description,
//         imagePath: 'assets/Student_Hub/p3.png', // Aapka path
//         color: Colors.purple.shade300,
//         textColor: Colors.purple.shade900,
//         // -- Card 2 ki settings --
//         imageWidth: 160.0,
//         imageHeight: 160.0,
//         imageRight: -53.0,
//         imageBottom: 0.0,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'jobs',
//         title: 'Jobs',
//         subtitle: 'Find\nOpportunities',
//         icon: Icons.work,
//         imagePath: 'assets/Student_Hub/jobs.png', // Aapka path
//         color: Colors.cyan.shade300,
//         textColor: Colors.cyan.shade900,
//         // -- Card 3 ki settings --
//         imageWidth: 130.0,
//         imageHeight: 130.0,
//         imageRight: -18.0,
//         imageBottom: -12,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'aptitude',
//         title: 'Aptitude\nTests',
//         subtitle: 'Practice\nAnalytics',
//         icon: Icons.school,
//         imagePath: 'assets/Student_Hub/p4.png', // Aapka path
//         color: Colors.pink.shade300,
//         textColor: Colors.pink.shade900,
//         // -- Card 4 ki settings --
//         imageWidth: 140.0,
//         imageHeight: 140.0,
//         imageRight: -10.0,
//         imageBottom: -8,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'hackathons',
//         title: 'Hackathons',
//         subtitle: 'AI-Driven\nFeedback',
//         icon: Icons.videocam,
//         imagePath: 'assets/Student_Hub/Enterprenur.png', // Aapka path
//         color: Colors.teal.shade400,
//         textColor: Colors.teal.shade900,
//         // -- Card 5 ki settings --
//         imageWidth: 240.0,
//         imageHeight: 240.0,
//         imageRight: -60.0,
//         imageBottom: -22,
//         imageOpacity: 1,
//       ),
//       FeatureCard(
//         id: 'innovation',
//         title: 'Enterprenuer\nHub',
//         subtitle: 'Innovation\nPlatform',
//         icon: Icons.lightbulb,
//         imagePath: 'assets/Student_Hub/p1.png', // Aapka path
//         color: Colors.amber.shade300,
//         textColor: Colors.amber.shade900,
//         // -- Card 6 ki settings --
//         imageWidth: 140.0,
//         imageHeight: 140.0,
//         imageRight: -8.0,
//         imageBottom: -9,
//         imageOpacity: 1,
//       ),
//     ];

//     const darkGradient = LinearGradient(
//       colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
//     );

//     return Scaffold(
//       backgroundColor: const Color(0xFFF9FAFB),
//       appBar: _buildAppBar(context, darkGradient),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               decoration: const BoxDecoration(
//                 gradient: darkGradient,
//                 borderRadius: BorderRadius.only(
//                   bottomLeft: Radius.circular(24),
//                   bottomRight: Radius.circular(24),
//                 ),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Text(
//                       'Hi,',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const Text(
//                       'Unlock Your Career',
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 28,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(24),
//                       ),
//                       child: TextField(
//                         decoration: InputDecoration(
//                           hintText: 'Search Opportunities',
//                           prefixIcon: Icon(
//                             Icons.search,
//                             color: Colors.grey.shade400,
//                           ),
//                           border: InputBorder.none,
//                           contentPadding: const EdgeInsets.symmetric(
//                             horizontal: 20,
//                             vertical: 12,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.all(24),
//               child: GridView.builder(
//                 shrinkWrap: true,
//                 physics: const NeverScrollableScrollPhysics(),
//                 gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                   crossAxisCount: 2,
//                   crossAxisSpacing: 16,
//                   mainAxisSpacing: 16,
//                   childAspectRatio: 1, // Card ko square banata hai
//                 ),
//                 itemCount: features.length,
//                 itemBuilder: (context, index) {
//                   final feature = features[index];
//                   // Yeh naye function ko call karega
//                   return _buildFeatureCard(feature, context);
//                 },
//               ),
//             ),
//             Padding(
//               padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     'Who\'s using Student Hub?',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Students and Professionals',
//                     'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
//                     Colors.blue.shade100,
//                   ),
//                   const SizedBox(height: 16),
//                   _buildUserCard(
//                     'Companies and Recruiters',
//                     'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
//                     Colors.purple.shade100,
//                   ),
//                   const SizedBox(height: 80),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return AiCodeRunnerScreen();
//               },
//             ),
//           );
//         },
//         tooltip: 'View DSA Code',
//         child: const Icon(Icons.code),
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         currentIndex: _selectedIndex,
//         onTap: _onNavBarTap,
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.white,
//         selectedItemColor: Colors.blueAccent,
//         unselectedItemColor: Colors.grey,
//         elevation: 10,
//         items: const [
//           BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
//           BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.play_circle_fill),
//             label: 'Reels',
//           ),
//           BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
//           BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
//         ],
//       ),
//     );
//   }

//   AppBar _buildAppBar(BuildContext context, Gradient gradient) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       backgroundColor: Colors.transparent,
//       flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
//       titleSpacing: 0,
//       title: Padding(
//         padding: const EdgeInsets.only(left: 24.0),
//         child: Row(
//           children: [
//             Container(
//               width: 40,
//               height: 40,
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 shape: BoxShape.circle,
//               ),
//               child: Icon(
//                 Icons.school,
//                 color: Colors.blueGrey.shade700,
//                 size: 24,
//               ),
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'Student Hub',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 20,
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//           ],
//         ),
//       ),
//       actions: [
//         const SizedBox(width: 12),
//         const Icon(Icons.notifications, color: Colors.white),
//         const SizedBox(width: 12),
//         InkWell(
//           onTap: () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (context) => const BookApp()),
//             );
//           },
//           borderRadius: BorderRadius.circular(50),
//           child: const Icon(Icons.shopping_bag, color: Colors.white),
//         ),
//         SizedBox(width: 20),
//       ],
//     );
//   }

//   // --- YEH RAHA AAPKA NAYA, FIXED WIDGET ---
//   Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//         // --- Navigation Logic (Same as before) ---
//         if (feature.id == 'hackathons') {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => const StudentHackathonListScreen(),
//             ),
//           );
//         } else if (feature.id == 'jobs') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) {
//                 return StudentJobListScreen();
//               },
//             ),
//           );
//         } else if (feature.id == 'roadmaps') {
//           Navigator.of(context).push(
//             MaterialPageRoute(
//               builder:
//                   (context) => ChangeNotifierProvider(
//                     create: (_) => RoadmapService(),
//                     child: const AiRoadmapApp(),
//                   ),
//             ),
//           );
//         } else if (feature.id == 'job_preperation') {
//           Navigator.of(context).push(
//             MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
//           );
//         } else if (feature.id == 'innovation') {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const StudentDashboardScreen()),
//           );
//         } else {
//           widget.onNavigate(feature.id);
//         }
//         // --- Navigation Logic Khatam ---
//       },
//       child: Container(
//         decoration: BoxDecoration(
//           color: feature.color,
//           borderRadius: BorderRadius.circular(16),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.05),
//               blurRadius: 4,
//               offset: const Offset(0, 2),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(16),
//           child: Stack(
//             children: [
//               // --- 1. Image (Dynamic) ---
//               // Yeh ab 'feature' object se values le raha hai
//               Positioned(
//                 right: feature.imageRight, // Dynamic
//                 bottom: feature.imageBottom, // Dynamic
//                 width: feature.imageWidth, // Dynamic
//                 height: feature.imageHeight, // Dynamic
//                 child: Opacity(
//                   opacity: feature.imageOpacity, // Dynamic
//                   child: Image.asset(
//                     feature.imagePath,
//                     fit: BoxFit.contain,
//                     alignment: Alignment.bottomRight,
//                   ),
//                 ),
//               ),

//               // --- 2. Content (Icon + Text) ---
//               // Yeh layout waisa hi hai jaisa aapne provide kiya tha
//               Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     // Icon (Top)
//                     Icon(feature.icon, size: 28, color: feature.textColor),

//                     // Text (Bottom)
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           feature.title,
//                           style: TextStyle(
//                             color: feature.textColor,
//                             fontSize: 15,
//                             fontWeight: FontWeight.w600,
//                           ),
//                           softWrap: true,
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           feature.subtitle,
//                           style: TextStyle(
//                             color: feature.textColor.withOpacity(0.8),
//                             fontSize: 12,
//                           ),
//                           softWrap: true,
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildUserCard(String title, String description, Color bgColor) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Text(
//                   description,
//                   style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(width: 16),
//           Container(
//             width: 64,
//             height: 64,
//             decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- YEH RAHI AAPKI NAYI UPDATED CLASS ---
// // Isse aap har card ko alag se control kar sakte hain
// class FeatureCard {
//   final String id;
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final String imagePath;
//   final Color color;
//   final Color textColor;

//   // --- NAYI PROPERTIES JO CONTROL DETI HAIN ---
//   final double imageWidth;
//   final double imageHeight;
//   final double imageRight;
//   final double imageBottom;
//   final double imageOpacity;

//   FeatureCard({
//     required this.id,
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.imagePath,
//     required this.color,
//     required this.textColor,
//     // --- NAYE PARAMETERS ---
//     required this.imageWidth,
//     required this.imageHeight,
//     required this.imageRight,
//     required this.imageBottom,
//     this.imageOpacity = 1.0, // Default opacity 1.0
//   });
// }

/********************************************above final code****************************/

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:educourse/innovation_start_up/screens/student/student_dashboard_screen.dart';
import 'package:educourse/student_login/community_hub/community_hub_page.dart';
import 'package:educourse/student_login/community_hub/widgets/student_profile_screen.dart';
// import 'package:educourse/student_login/community_hub/widgets/student_profile_screen.dart';
import 'package:educourse/student_login/heaalth/student_fitness_app.dart';
import 'package:educourse/student_login/student_notes/student_notes.dart';
import 'package:educourse/student_login/view/Reels_screen.dart';
import 'package:educourse/student_login/view/book_app.dart';
import 'package:educourse/student_login/view/code_runner_screen.dart';
import 'package:educourse/student_login/view/hackathon_view/student_hackathon_screen.dart';
import 'package:educourse/student_login/view/industry_explore.dart';
import 'package:educourse/student_login/view/job_preperation/placement_prep.dart';
// import 'package:educourse/student_login/view/profile_screen.dart';
import 'package:educourse/student_login/view/road_map_service.dart';
import 'package:educourse/student_login/view/student_diary.dart.dart';
import 'package:educourse/student_login/view/student_expense_manager.dart';
import 'package:educourse/student_login/view/student_help_support.dart';
import 'package:educourse/student_login/view/student_job_screen.dart';
import 'package:educourse/student_login/view/student_login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:educourse/student_login/view/student_notes.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  final Function(String) onNavigate;

  const HomePage({super.key, required this.onNavigate});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onNavBarTap(int index) {
    setState(() {
      _selectedIndex = index;
    });
    switch (index) {
      case 0:
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
            builder: (context) => HomePage(onNavigate: widget.onNavigate),
          ),
          (route) => false,
        );
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => (const StudentNotesApp())),
        );
        break;
      case 2:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (context) => ChangeNotifierProvider(
                  create: (_) => ReelsService(),
                  child: const TechReelsPage(),
                ),
          ),
        );

      case 3:
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => const CommunityHubPage()),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => (const StudentFitnessApp())),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final features = [
      FeatureCard(
        id: 'roadmaps',
        title: 'Career\nRoadmaps',
        subtitle: 'Personalized\nGuidance',
        icon: Icons.map,
        imagePath: 'assets/Student_Hub/career.png',
        color: Colors.blue.shade400,
        textColor: Colors.blue.shade900,
        imageWidth: 120.0,
        imageHeight: 120.0,
        imageRight: -10.0,
        imageBottom: 0.0,
        imageOpacity: 1,
      ),
      FeatureCard(
        id: 'job_preperation',
        title: 'Start Job Preperation',
        subtitle: 'ATS-Friendly\nTemplates',
        icon: Icons.description,
        imagePath: 'assets/Student_Hub/p3.png',
        color: Colors.purple.shade300,
        textColor: Colors.purple.shade900,
        imageWidth: 160.0,
        imageHeight: 160.0,
        imageRight: -53.0,
        imageBottom: 0.0,
        imageOpacity: 1,
      ),
      FeatureCard(
        id: 'jobs',
        title: 'Jobs',
        subtitle: 'Find\nOpportunities',
        icon: Icons.work,
        imagePath: 'assets/Student_Hub/jobs.png',
        color: Colors.cyan.shade300,
        textColor: Colors.cyan.shade900,
        imageWidth: 130.0,
        imageHeight: 130.0,
        imageRight: -18.0,
        imageBottom: -12,
        imageOpacity: 1,
      ),
      FeatureCard(
        id: 'Industry',
        title: 'Industry\nShoecase',
        subtitle: 'Professional\nWork\nPortfolio',
        icon: Icons.school,
        imagePath: 'assets/Student_Hub/p4.png',
        color: Colors.pink.shade300,
        textColor: Colors.pink.shade900,
        imageWidth: 140.0,
        imageHeight: 140.0,
        imageRight: -10.0,
        imageBottom: -8,
        imageOpacity: 1,
      ),
      FeatureCard(
        id: 'hackathons',
        title: 'Hackathons',
        subtitle: 'AI-Driven\nFeedback',
        icon: Icons.videocam,
        imagePath: 'assets/Student_Hub/Enterprenur.png',
        color: Colors.teal.shade400,
        textColor: Colors.teal.shade900,
        imageWidth: 240.0,
        imageHeight: 240.0,
        imageRight: -60.0,
        imageBottom: -22,
        imageOpacity: 1,
      ),
      FeatureCard(
        id: 'innovation',
        title: 'Enterprenuer\nHub',
        subtitle: 'Innovation\nPlatform',
        icon: Icons.lightbulb,
        imagePath: 'assets/Student_Hub/p1.png',
        color: Colors.amber.shade300,
        textColor: Colors.amber.shade900,
        imageWidth: 140.0,
        imageHeight: 140.0,
        imageRight: -8.0,
        imageBottom: -9,
        imageOpacity: 1,
      ),
    ];

    const darkGradient = LinearGradient(
      colors: [Color.fromARGB(255, 5, 30, 73), Color.fromARGB(255, 1, 44, 65)],
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9FAFB),
      appBar: _buildAppBar(context, darkGradient),
      drawer: _buildAppDrawer(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: darkGradient,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hi,',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const Text(
                      'Unlock Your Career',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search Opportunities',
                          prefixIcon: Icon(
                            Icons.search,
                            color: Colors.grey.shade400,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemCount: features.length,
                itemBuilder: (context, index) {
                  final feature = features[index];
                  return _buildFeatureCard(feature, context);
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Who\'s using Student Hub?',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 16),
                  _buildUserCard(
                    'Students and Professionals',
                    'Unlock Your Potential: Compete, Build Resume, Grow and Get Hired!',
                    Colors.blue.shade100,
                  ),
                  const SizedBox(height: 16),
                  _buildUserCard(
                    'Companies and Recruiters',
                    'Discover Right Talent: Hire, Engage, and Brand Like Never Before!',
                    Colors.purple.shade100,
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (context) => AiCodeRunnerScreen()));
        },
        tooltip: 'Run Code with AI',
        backgroundColor: const Color.fromARGB(
          255,
          1,
          26,
          64,
        ), // Dark Purple (same as AppBar)
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16), // makes it less basic
        ),
        child: const Icon(
          Icons.code,
          size: 28,
          color: Colors.white, // keeps icon visible
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onNavBarTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        elevation: 10,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Academics'),
          BottomNavigationBarItem(
            icon: Icon(Icons.play_circle_fill),
            label: 'Reels',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Community'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Health'),
        ],
      ),
    );
  }

  // ===== APP BAR WITH HAMBURGER MENU =====
  AppBar _buildAppBar(BuildContext context, Gradient gradient) {
    return AppBar(
      automaticallyImplyLeading:
          true, // ✅ CHANGED TO TRUE - Shows hamburger menu
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      flexibleSpace: Container(decoration: BoxDecoration(gradient: gradient)),
      titleSpacing: 0,

      title: Padding(
        padding: const EdgeInsets.only(left: 8.0),
        child: Row(
          children: [
            // Container(
            //   width: 40,
            //   height: 40,
            //   decoration: const BoxDecoration(
            //     color: Colors.white,
            //     shape: BoxShape.circle,
            //   ),
            //   child: Icon(
            //     Icons.school,
            //     color: Colors.blueGrey.shade700,
            //     size: 24,
            //   ),
            // ),
            const SizedBox(width: 8),
            const Text(
              'Student Hub',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      //  String currentUserId = '10';
      actions: [
        const SizedBox(width: 12),
        const Icon(Icons.notifications, color: Colors.white),
        const SizedBox(width: 12),
        InkWell(
          onTap: () {
            final user = FirebaseAuth.instance.currentUser;
            if (user != null) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StudentProfileScreen(userId: user.uid),
                ),
              );
            }
          },
          borderRadius: BorderRadius.circular(50),
          child: const Icon(Icons.person, color: Colors.white),
        ),
        const SizedBox(width: 20),
      ],
    );
  }

  // ===== APP DRAWER WITH LOGIC =====
  Widget _buildAppDrawer(BuildContext context) {
    final String userId = FirebaseAuth.instance.currentUser!.uid;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // Drawer Header with Firebase User Data
          StreamBuilder<DocumentSnapshot>(
            stream:
                FirebaseFirestore.instance
                    .collection('users')
                    .doc(userId)
                    .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const DrawerHeader(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color.fromARGB(255, 5, 30, 73),
                        Color.fromARGB(255, 1, 44, 65),
                      ],
                    ),
                  ),
                  child: Center(
                    child: CircularProgressIndicator(color: Colors.white),
                  ),
                );
              }

              final userData = snapshot.data!.data() as Map<String, dynamic>?;

              return DrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 5, 30, 73),
                      Color.fromARGB(255, 1, 44, 65),
                    ],
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      child: ClipOval(
                        child:
                            userData?['profilePicUrl'] != null &&
                                    userData!['profilePicUrl'].isNotEmpty
                                ? Image.network(
                                  userData['profilePicUrl'],
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Icon(
                                      Icons.account_circle,
                                      size: 60,
                                      color: Colors.white,
                                    );
                                  },
                                )
                                : Icon(
                                  Icons.account_circle,
                                  size: 60,
                                  color: Colors.white,
                                ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // ✅ Name from Firestore (or fallback if empty)
                    Text(
                      userData?['fullName'] ?? 'Unknown User',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    // ✅ Email from Firestore/Firebase Auth
                    Text(
                      userData?['email'] ??
                          FirebaseAuth.instance.currentUser?.email ??
                          'No Email Available',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),

          // Home
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => HomePage(onNavigate: widget.onNavigate),
                ),
                (route) => false,
              );
            },
          ),

          // Academics
          ListTile(
            leading: const Icon(Icons.school),
            title: const Text('Academics'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StudentNotesApp(),
                ),
              );
            },
          ),

          // Health & Fitness
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Dairy'),
            onTap: () {
              //Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StudentDiaryApp(),
                ),
              );
            },
          ),

          // Community Hub
          ListTile(
            leading: const Icon(Icons.group),
            title: const Text('Expense Manager'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const StudentExpenseApp(),
                ),
              );
            },
          ),

          // Store
          ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: const Text('Store'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const BookApp()),
              );
            },
          ),

          const Divider(height: 24),

          // Settings
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Settings - Coming soon')),
              );
            },
          ),

          // Help & Support
          ListTile(
            leading: const Icon(Icons.help_outline),
            title: const Text('Help & Support'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => const SupportPage()),
              );
              // ScaffoldMessenger.of(context).showSnackBar(
              //   const SnackBar(content: Text('Help & Support - Coming soon')),
              // );
            },
          ),

          // About
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('About'),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('About - Coming soon')),
              );
            },
          ),

          const Divider(height: 24),

          // Logout
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red.shade600),
            title: Text(
              'Logout',
              style: TextStyle(
                color: Colors.red.shade600,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {
              Navigator.pop(context); // Close Drawer first
              showDialog(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: const Text('Logout'),
                      content: const Text('Are you sure you want to logout?'),
                      actions: [
                        TextButton(
                          onPressed:
                              () => Navigator.pop(context), // Close Dialog
                          child: const Text('Cancel'),
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context); // Close the dialog first

                            // ✅ Navigate to Login Screen and remove previous routes
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => const StudentLoginScreen(),
                              ),
                              (route) => false,
                            );

                            // ✅ Optional: Show confirmation message
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text('Logged out successfully'),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade600,
                          ),
                          child: const Text(
                            'Logout',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(FeatureCard feature, BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (feature.id == 'hackathons') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const StudentHackathonListScreen(),
            ),
          );
        } else if (feature.id == 'jobs') {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) {
                return StudentJobListScreen();
              },
            ),
          );
        } else if (feature.id == 'roadmaps') {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder:
                  (context) => ChangeNotifierProvider(
                    create: (_) => RoadmapService(),
                    child: const AiRoadmapApp(),
                  ),
            ),
          );
        } else if (feature.id == 'job_preperation') {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const PlacementPrepHubApp()),
          );
        } else if (feature.id == 'Industry') {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const IndustryExplore()));
        } else if (feature.id == 'innovation') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const StudentDashboardScreen()),
          );
        } else {
          widget.onNavigate(feature.id);
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: feature.color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Positioned(
                right: feature.imageRight,
                bottom: feature.imageBottom,
                width: feature.imageWidth,
                height: feature.imageHeight,
                child: Opacity(
                  opacity: feature.imageOpacity,
                  child: Image.asset(
                    feature.imagePath,
                    fit: BoxFit.contain,
                    alignment: Alignment.bottomRight,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(feature.icon, size: 28, color: feature.textColor),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          feature.title,
                          style: TextStyle(
                            color: feature.textColor,
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                          softWrap: true,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          feature.subtitle,
                          style: TextStyle(
                            color: feature.textColor.withOpacity(0.8),
                            fontSize: 12,
                          ),
                          softWrap: true,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserCard(String title, String description, Color bgColor) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle),
          ),
        ],
      ),
    );
  }
}

class FeatureCard {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String imagePath;
  final Color color;
  final Color textColor;

  final double imageWidth;
  final double imageHeight;
  final double imageRight;
  final double imageBottom;
  final double imageOpacity;

  FeatureCard({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.imagePath,
    required this.color,
    required this.textColor,
    required this.imageWidth,
    required this.imageHeight,
    required this.imageRight,
    required this.imageBottom,
    this.imageOpacity = 1.0,
  });
}
