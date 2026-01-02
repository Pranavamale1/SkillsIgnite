// import 'package:educourse/company/company_login/views/widgets/bottom_navigation.dart';
// import 'package:educourse/company/utils/glass_container.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:carousel_slider/carousel_slider.dart';

// // Imports for controllers and models

// import '../../controllers/app_controller.dart';
// import '../../controllers/applicants_controller.dart';
// import '../../models/applicant.dart';

// // Imports for navigation target screens
// import 'jobs/jobs_list_screen.dart';
// import 'hackathons/hackathons_list_screen.dart';
// import 'applicants/applicants_screen.dart';
// import 'freelancing/freelancing_list_screen.dart';
// import 'settings_screen.dart';
// import 'hackathons/hackathon_detail_screen.dart';
// import 'applicants/applicant_profile_screen.dart';
// import 'jobs/job_posting_screen.dart';
// import 'hackathons/hackathon_creation_screen.dart';
// import 'tests/test_creation_screen.dart';

// // --- Theme Colors and Styles ---
// const Color _backgroundColor = Color(0xFFF5F5F7);
// const Color _primaryTextColor = Color(0xFF111827);
// const Color _secondaryTextColor = Color(0xFF6B7280);

// // --- Notification Model ---
// enum NotificationType { hackathon, job, applicant }

// class NotificationItem {
//   final String id;
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final String time;
//   final NotificationType type;
//   final String targetId;
//   NotificationItem({
//     required this.id,
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.time,
//     required this.type,
//     required this.targetId,
//   });
// }

// // --- MAIN SCREEN WIDGET (NAVIGATION STRUCTURE RESTORED) ---
// class DashboardScreen extends StatelessWidget {
//   const DashboardScreen({super.key});

//   Widget _getScreen(int index) {
//     switch (index) {
//       case 0:
//         return const _HomeTab();
//       case 1:
//         return const JobsListScreen();
//       case 2:
//         return const HackathonsListScreen();
//       case 3:
//         return const ApplicantsApp();
//       case 4:
//         return const FreelancingListScreen();
//       default:
//         return const _HomeTab();
//     }
//   }

//   //   @override
//   //   Widget build(BuildContext context) {
//   //     final appController = Provider.of<AppController>(context);
//   //     return Scaffold(
//   //       body: _getScreen(appController.currentIndex),
//   //       bottomNavigationBar: const BottomNavigation(),
//   //     );
//   //   }
//   // }
//   // --- START OF NEW CODE ---
//   // --- START OF ORIGINAL CODE ---
//   @override
//   Widget build(BuildContext context) {
//     final appController = Provider.of<AppController>(context);
//     return Scaffold(
//       // Wapas original Scaffold structure
//       body: _getScreen(appController.currentIndex),
//       bottomNavigationBar: const BottomNavigation(),
//     );
//   }
// }
// // --- END OF ORIGINAL CODE ---
// // --- END OF NEW CODE ---

// // --- HOME TAB (Made StatefulWidget to handle notification state) ---
// class _HomeTab extends StatefulWidget {
//   const _HomeTab();
//   @override
//   State<_HomeTab> createState() => _HomeTabState();
// }

// class _HomeTabState extends State<_HomeTab> {
//   int _newNotificationCount = 0;
//   List<NotificationItem> _notifications = [];

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _generateNotifications();
//   }

//   void _generateNotifications() {
//     // This logic creates dummy notifications. You can replace it with real data.
//     final applicantsController = Provider.of<ApplicantsController>(
//       context,
//       listen: false,
//     );
//     if (applicantsController.applicants.isNotEmpty) {
//       final applicant = applicantsController.applicants.first;
//       _notifications = [
//         NotificationItem(
//           id: 'n2',
//           icon: LucideIcons.userPlus,
//           title: applicant.name,
//           subtitle: 'Applied for a role',
//           time: '1d ago',
//           type: NotificationType.applicant,
//           targetId: applicant.id,
//         ),
//       ];
//       WidgetsBinding.instance.addPostFrameCallback((_) {
//         if (mounted) {
//           setState(() {
//             _newNotificationCount = _notifications.length;
//           });
//         }
//       });
//     }
//   }

//   void _navigateToNotificationTarget(
//     BuildContext context,
//     NotificationItem notification,
//   ) {
//     Navigator.pop(context); // Close the bottom sheet
//     switch (notification.type) {
//       case NotificationType.hackathon:
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (_) =>
//                     HackathonDetailScreen(hackathonId: notification.targetId),
//           ),
//         );
//         break;
//       case NotificationType.applicant:
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder:
//                 (_) =>
//                     ApplicantProfileScreen(applicantId: notification.targetId),
//           ),
//         );
//         break;
//       case NotificationType.job:
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text("Redirecting to Job ID: ${notification.targetId}"),
//           ),
//         );
//         break;
//     }
//   }

//   void _openNotifications() {
//     showModalBottomSheet(
//       context: context,
//       backgroundColor: Colors.white,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder:
//           (ctx) => _NotificationSheet(
//             notifications: _notifications,
//             onNotificationTap:
//                 (notification) =>
//                     _navigateToNotificationTarget(ctx, notification),
//           ),
//     );
//     setState(() {
//       _newNotificationCount = 0;
//     });
//   }

//   Route _createRoute(Widget screen) {
//     return MaterialPageRoute(builder: (_) => screen);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       //backgroundColor: _backgroundColor,
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar(
//             pinned: true,
//             floating: true,
//             backgroundColor: _backgroundColor,
//             surfaceTintColor: Colors.transparent,
//             elevation: 0,
//             leading: const Padding(
//               padding: EdgeInsets.all(8.0),
//               child: CircleAvatar(child: Text('TC')),
//             ),
//             title: const Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   'Recruiter Portal',
//                   style: TextStyle(
//                     color: _primaryTextColor,
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 Text(
//                   'TechCorp Inc.',
//                   style: TextStyle(color: _secondaryTextColor, fontSize: 12),
//                 ),
//               ],
//             ),
//             actions: [
//               _NotificationBellWithBadge(
//                 count: _newNotificationCount,
//                 onTap: _openNotifications,
//               ),
//               IconButton(
//                 icon: const Icon(
//                   LucideIcons.settings,
//                   color: _secondaryTextColor,
//                 ),
//                 onPressed:
//                     () => Navigator.push(
//                       context,
//                       _createRoute(const SettingsScreen()),
//                     ),
//               ),
//             ],
//           ),
//           const SliverToBoxAdapter(child: _FeaturedCarousel()),
//           const SliverToBoxAdapter(
//             child: _SectionHeader(title: 'Overview', actionText: 'View All'),
//           ),
//           const SliverToBoxAdapter(child: _OverviewGrid()),
//           const SliverToBoxAdapter(
//             child: _SectionHeader(
//               title: 'Top Performing',
//               actionText: 'Manage All',
//             ),
//           ),
//           const SliverToBoxAdapter(child: _TopPerformingList()),
//           SliverToBoxAdapter(child: _SectionHeader(title: 'Quick Actions')),
//           // --- QUICK ACTIONS NAVIGATION ADDED BACK ---
//           SliverToBoxAdapter(
//             child: _QuickActionsList(createRoute: _createRoute),
//           ),
//           const SliverToBoxAdapter(
//             child: _SectionHeader(
//               title: 'Recent Applications',
//               actionText: 'View All',
//             ),
//           ),
//           SliverToBoxAdapter(
//             child: _RecentApplicationsList(createRoute: _createRoute),
//           ),
//           const SliverToBoxAdapter(child: SizedBox(height: 40)),
//         ],
//       ),
//     );
//   }
// }

// // --- All UI Widgets for the Dashboard ---

// class _NotificationBellWithBadge extends StatelessWidget {
//   final int count;
//   final VoidCallback onTap;
//   const _NotificationBellWithBadge({required this.count, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       customBorder: const CircleBorder(),
//       child: Stack(
//         alignment: Alignment.center,
//         children: [
//           const Padding(
//             padding: EdgeInsets.all(12.0),
//             child: Icon(LucideIcons.bell, color: _secondaryTextColor),
//           ),
//           if (count > 0)
//             Positioned(
//               top: 8,
//               right: 8,
//               child: Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: const BoxDecoration(
//                   color: Colors.red,
//                   shape: BoxShape.circle,
//                 ),
//                 constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
//                 child: Text(
//                   '$count',
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 10,
//                     fontWeight: FontWeight.bold,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// // Other widgets like _SectionHeader, _FeaturedCarousel, etc., remain the same
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final String? actionText;
//   const _SectionHeader({required this.title, this.actionText});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 12),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//               color: _primaryTextColor,
//             ),
//           ),
//           if (actionText != null)
//             TextButton(
//               onPressed: () {},
//               child: Text(
//                 actionText!,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: Theme.of(context).primaryColor,
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }
// }

// class _FeaturedCarousel extends StatefulWidget {
//   const _FeaturedCarousel();
//   @override
//   State<_FeaturedCarousel> createState() => _FeaturedCarouselState();
// }

// class _FeaturedCarouselState extends State<_FeaturedCarousel> {
//   int _currentIndex = 0;

//   @override
//   Widget build(BuildContext context) {
//     final List<Widget> carouselItems = [
//       _FeaturedCard(
//         title: 'Campus Recruitment Drive',
//         subtitle: 'Connect with 500+ talented students this month',
//         buttonText: 'Start Campaign',
//         imageUrl:
//             'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800',
//         gradientColors: [Colors.blue.shade800, Colors.purple.shade800],
//       ),
//       _FeaturedCard(
//         title: 'Host Your Hackathon',
//         subtitle: 'Find innovators and problem solvers for your team',
//         buttonText: 'Create Event',
//         imageUrl:
//             'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800',
//         gradientColors: [Colors.purple.shade800, Colors.pink.shade800],
//       ),
//     ];

//     return Column(
//       children: [
//         CarouselSlider(
//           items: carouselItems,
//           options: CarouselOptions(
//             height: 180,
//             autoPlay: true,
//             viewportFraction: 1.0,
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentIndex = index;
//               });
//             },
//           ),
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children:
//               carouselItems.asMap().entries.map((entry) {
//                 return Container(
//                   width: 8.0,
//                   height: 8.0,
//                   margin: const EdgeInsets.symmetric(
//                     vertical: 8.0,
//                     horizontal: 4.0,
//                   ),
//                   decoration: BoxDecoration(
//                     shape: BoxShape.circle,
//                     color:
//                         _currentIndex == entry.key
//                             ? Theme.of(context).primaryColor
//                             : Colors.grey.shade300,
//                   ),
//                 );
//               }).toList(),
//         ),
//       ],
//     );
//   }
// }

// // --- START OF NEW CODE ---

// // === REDESIGNED _FeaturedCard (Based on Reference Image for Carousel) ===
// class _FeaturedCard extends StatelessWidget {
//   // Original parameters needed by CarouselSlider items
//   final String title, subtitle, buttonText, imageUrl;
//   final List<Color> gradientColors; // Gradient ko overlay ke liye use karenge

//   // Parameters inspired by reference image (add default values or make them required)
//   final String location;
//   final double rating;
//   final String price;

//   const _FeaturedCard({
//     required this.title,
//     required this.subtitle,
//     required this.buttonText,
//     required this.imageUrl,
//     required this.gradientColors,
//     this.location = 'Remote', // Default value
//     this.rating = 4.5, // Default value
//     this.price = 'Free', // Default value
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Card design inspired by reference image, adapted for CarouselSlider
//     return Container(
//       // Margin ko CarouselSlider ke options mein control karna better hai,
//       // lekin agar yahaan chahiye toh rakh sakte hain:
//       margin: const EdgeInsets.symmetric(
//         horizontal: 5.0,
//       ), // Adjust spacing between cards if needed
//       child: ClipRRect(
//         // To ensure rounded corners clip the image and overlay
//         borderRadius: BorderRadius.circular(24.0),
//         child: Stack(
//           fit: StackFit.expand, // Important for CarouselSlider item
//           children: [
//             // 1. Background Image
//             Image.network(
//               imageUrl,
//               fit: BoxFit.cover,
//               // Loading indicator
//               loadingBuilder: (context, child, loadingProgress) {
//                 if (loadingProgress == null) return child;
//                 return Center(
//                   child: CircularProgressIndicator(
//                     value:
//                         loadingProgress.expectedTotalBytes != null
//                             ? loadingProgress.cumulativeBytesLoaded /
//                                 loadingProgress.expectedTotalBytes!
//                             : null,
//                     strokeWidth: 2,
//                     color: Colors.white,
//                   ),
//                 );
//               },
//               // Error placeholder
//               errorBuilder:
//                   (context, error, stackTrace) => Container(
//                     color: Colors.grey.shade400,
//                     child: const Center(
//                       child: Icon(
//                         Icons.broken_image,
//                         color: Colors.white,
//                         size: 40,
//                       ),
//                     ),
//                   ),
//             ),

//             // 2. Dark Gradient Overlay at the bottom
//             DecoratedBox(
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [
//                     Colors.transparent,
//                     Colors.black.withOpacity(0.5), // Mid-transparency
//                     Colors.black.withOpacity(0.9), // Darker at the bottom
//                   ],
//                   begin: Alignment.topCenter,
//                   end: Alignment.bottomCenter,
//                   stops: const [0.5, 0.8, 1.0], // Adjust gradient stops
//                 ),
//               ),
//             ),

//             // 3. Content on top of the overlay (Positioned at bottom)
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0), // Padding adjust ki
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Title
//                     Text(
//                           title,
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 20, // Slightly smaller for carousel
//                             fontWeight: FontWeight.bold,
//                             shadows: [
//                               Shadow(blurRadius: 3, color: Colors.black45),
//                             ],
//                           ),
//                           maxLines: 2,
//                           overflow: TextOverflow.ellipsis,
//                         )
//                         .animate()
//                         .fadeIn(delay: 100.ms)
//                         .slideY(begin: 0.1, end: 0),

//                     const SizedBox(height: 6),

//                     // Location and Rating Row
//                     Row(
//                       children: [
//                         const Icon(
//                           LucideIcons.mapPin,
//                           color: Colors.white70,
//                           size: 13,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           location, // Using the new location parameter
//                           style: const TextStyle(
//                             color: Colors.white70,
//                             fontSize: 12,
//                           ),
//                         ),
//                         const Spacer(),
//                         const Icon(
//                           Icons.star_rounded,
//                           color: Colors.amber,
//                           size: 15,
//                         ),
//                         const SizedBox(width: 4),
//                         Text(
//                           rating.toStringAsFixed(
//                             1,
//                           ), // Using the new rating parameter
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 12,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ],
//                     ).animate().fadeIn(delay: 200.ms),

//                     const SizedBox(height: 12),

//                     // Price and Button Row
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(
//                           price, // Using the new price parameter
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 15,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ).animate().fadeIn(delay: 300.ms),

//                         // Action Button
//                         ElevatedButton(
//                               onPressed: () {
//                                 // TODO: Add action
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.white.withOpacity(0.95),
//                                 foregroundColor:
//                                     gradientColors
//                                         .last, // Use gradient color for text
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 16,
//                                   vertical: 8,
//                                 ), // Button size adjust kiya
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 tapTargetSize:
//                                     MaterialTapTargetSize
//                                         .shrinkWrap, // Reduce tap area slightly
//                               ),
//                               child: Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   Text(
//                                     buttonText, // Using original buttonText
//                                     style: const TextStyle(
//                                       fontWeight: FontWeight.bold,
//                                       fontSize: 13,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 4),
//                                   const Icon(LucideIcons.arrowRight, size: 14),
//                                 ],
//                               ),
//                             )
//                             .animate()
//                             .fadeIn(delay: 400.ms)
//                             .scale(begin: const Offset(0.9, 0.9)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// // --- END OF NEW CODE ---

// // --- START OF NEW CODE ---
// // --- START OF NEW CODE (WITH ANIMATIONS) ---
// // --- START OF NEW CODE ---
// // --- START OF NEW CODE ---
// // --- START OF NEW CODE (USING PLACEHOLD.CO) ---
// // --- START OF NEW CODE (USING LOCAL ASSET PATHS) ---
// // --- START OF NEW CODE (MEDIUM DARK COLORS) ---
// class _OverviewGrid extends StatelessWidget {
//   const _OverviewGrid();
//   @override
//   Widget build(BuildContext context) {
//     // Define MEDIUM DARK Colors and LOCAL ASSET IMAGE PATHS
//     const String assetPathPrefix = 'assets/company_assets/';

//     // === COLOR CHANGE HERE ===
//     final Color jobsColor = Colors.blue.shade700; // Medium Dark Blue
//     const String jobsIllustration = 'assets/company_assets/v2.png';
//     final Color appsColor = Colors.purple.shade600; // Medium Dark Purple
//     const String appsIllustration = 'assets/company_assets/v4.png';
//     final Color eventsColor = Colors.amber.shade700; // Medium Dark Yellow/Amber
//     const String eventsIllustration = 'assets/company_assets/v3.png';
//     final Color assessmentsColor = Colors.pink.shade500; // Medium Dark Pink
//     const String assessmentsIllustration = 'assets/company_assets/v6.png';
//     // ========================

//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: GridView.count(
//         crossAxisCount: 2,
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         crossAxisSpacing: 16,
//         mainAxisSpacing: 16,
//         childAspectRatio: 1.55,
//         children: [
//               _OverviewCard(
//                 backgroundColor: jobsColor, // Passing medium dark color
//                 value: '24',
//                 label: 'Jobs Posted',
//                 imageAssetPath: jobsIllustration,
//               ),
//               _OverviewCard(
//                 backgroundColor: appsColor, // Passing medium dark color
//                 value: '156',
//                 label: 'Applications',
//                 imageAssetPath: appsIllustration,
//               ),
//               _OverviewCard(
//                 backgroundColor: eventsColor, // Passing medium dark color
//                 value: '8',
//                 label: 'Events Hosted',
//                 imageAssetPath: eventsIllustration,
//               ),
//               _OverviewCard(
//                 backgroundColor: assessmentsColor, // Passing medium dark color
//                 value: '12',
//                 label: 'Explore Innovation',
//                 imageAssetPath: assessmentsIllustration,
//               ),
//             ]
//             .animate(interval: 100.ms, delay: 300.ms)
//             .fadeIn(duration: 500.ms)
//             .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),
//       ),
//     );
//   }
// }
// // --- END OF NEW CODE (MEDIUM DARK COLORS) ---
// // --- END OF NEW CODE (USING LOCAL ASSET PATHS) ---
// // --- END OF NEW CODE (USING PLACEHOLD.CO) ---
// // --- END OF NEW CODE ---
// // --- END OF NEW CODE ---D OF NEW CODE (WITH ANIMATIONS) ---

// // --- START OF NEW, RICH GRADIENT CODE ---
// // --- START OF NEW CODE (EXACT UNSTOP STYLE) ---
// // --- START OF NEW CORRECTED CODE (IMAGE & LAYOUT FIX) ---
// // --- START OF NEW CORRECTED CODE (USING LOCAL ASSETS) ---
// // --- START OF NEW CODE (TEXT ALWAYS WHITE) ---
// class _OverviewCard extends StatelessWidget {
//   final Color backgroundColor; // Now expects a medium dark color
//   final String value;
//   final String label;
//   final String imageAssetPath;

//   const _OverviewCard({
//     required this.backgroundColor,
//     required this.value,
//     required this.label,
//     required this.imageAssetPath,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final cardInnerWidth = (screenWidth / 2) - (16 * 1.5);

//     return Container(
//       clipBehavior: Clip.antiAlias,
//       decoration: BoxDecoration(
//         color: backgroundColor, // Use the passed medium dark color
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: backgroundColor.withOpacity(
//               0.4,
//             ), // Use darker color for shadow
//             blurRadius: 15,
//             offset: const Offset(0, 5),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           // Content Area (Text on the left)
//           Positioned(
//             top: 0,
//             left: 0,
//             bottom: 0,
//             width: cardInnerWidth * 0.65,
//             child: Padding(
//               padding: const EdgeInsets.only(
//                 left: 16.0,
//                 top: 16,
//                 bottom: 16,
//                 right: 4,
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   Text(
//                     value,
//                     style: const TextStyle(
//                       // Text color always white
//                       fontSize: 30,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white, // FIX: Always white
//                       height: 1.1,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.1, end: 0),
//                   const SizedBox(height: 6),
//                   Text(
//                     label,
//                     style: TextStyle(
//                       // Text color always white (slightly transparent)
//                       color: Colors.white.withOpacity(
//                         0.9,
//                       ), // FIX: Always white (slightly transparent)
//                       fontSize: 13,
//                       height: 1.2,
//                     ),
//                     maxLines: 2,
//                     overflow: TextOverflow.ellipsis,
//                   ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.1, end: 0),
//                 ],
//               ),
//             ),
//           ),

//           // Illustration Area (Right side)
//           Positioned(
//             top: 5,
//             right: -10,
//             bottom: 5,
//             width: cardInnerWidth * 0.45,
//             child: Container(
//               alignment: Alignment.centerRight,
//               child: Image.asset(
//                     imageAssetPath,
//                     fit: BoxFit.contain,
//                     errorBuilder: (context, error, stackTrace) {
//                       debugPrint(
//                         'Error loading local illustration: $error at path: $imageAssetPath',
//                       );
//                       return Container(
//                         alignment: Alignment.center,
//                         color: Colors.transparent,
//                         child: Icon(
//                           LucideIcons.imageOff,
//                           // FIX: Icon color always white (transparent) on dark background
//                           color: Colors.white.withOpacity(0.3),
//                           size: 30,
//                         ),
//                       );
//                     },
//                   )
//                   .animate(delay: 300.ms)
//                   .fadeIn(duration: 500.ms)
//                   .scale(
//                     begin: const Offset(0.8, 0.8),
//                     curve: Curves.easeOutBack,
//                   ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// // --- END OF NEW CODE (TEXT ALWAYS WHITE) ---
// // --- END OF NEW CORRECTED CODE (USING LOCAL ASSETS) ---
// // --- END OF NEW CORRECTED CODE (IMAGE & LAYOUT FIX) ---
// // --- END OF NEW CODE (EXACT UNSTOP STYLE) ---
// // --- END OF NEW CODE (UNSTOP STYLE + IMAGE) ---
// // --- END OF NEW, RICH GRADIENT CODE ---
// // --- END OF NEW CODE ---

// // --- START OF NEW CODE ---
// // --- START OF NEW CODE ---
// // --- START OF CORRECTED CODE ---
// // --- START OF CORRECTED CODE ---
// class _TopPerformingList extends StatelessWidget {
//   const _TopPerformingList();

//   @override
//   Widget build(BuildContext context) {
//     // Height adjusted for new mainCardHeight (180) + bottomLayerPeekHeight (35/2) + extra for shadow
//     return SizedBox(
//       height:
//           180 +
//           (35 / 2) +
//           10, // mainCardHeight + bottomLayerPeekHeight/2 + shadow_offset
//       child: ListView(
//         clipBehavior: Clip.none,
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 10),
//         children: [
//               _PerformingItemCard(
//                 gradientColors: const [
//                   Color(0xFFF43F5E),
//                   Color(0xFFBE123C),
//                 ], // Red gradient
//                 icon: LucideIcons.code,
//                 title: 'Senior Full Stack Developer',
//                 subtitle: 'Your Company',
//                 location: 'San Francisco, CA',
//                 stat: '42 applications',
//                 bottomMessage: '🔥 High Demand Role',
//                 bottomMessageColor: const Color(0xFFFACC15), // Yellow
//               ),
//               _PerformingItemCard(
//                 gradientColors: const [
//                   Color(0xFF14B8A6),
//                   Color(0xFF0D9488),
//                 ], // Teal gradient
//                 icon: LucideIcons.briefcase,
//                 title: 'Backend Engineer',
//                 subtitle: 'Your Company',
//                 location: 'Austin, TX',
//                 stat: '35 applications',
//                 bottomMessage: '🚀 Team Expanding',
//                 bottomMessageColor: const Color(0xFF3B82F6), // Bright Blue
//               ),
//               _PerformingItemCard(
//                 gradientColors: const [
//                   Color(0xFFf97316),
//                   Color(0xFFea580c),
//                 ], // Orange gradient
//                 icon: LucideIcons.trophy,
//                 title: 'Innovate AI Hackathon',
//                 subtitle: 'Your Company',
//                 location: 'Remote',
//                 stat: '120 participants',
//                 bottomMessage: '✅ Registration Open',
//                 bottomMessageColor: const Color(0xFF22C55E), // Green
//               ),
//             ]
//             .animate(interval: 150.ms, delay: 400.ms)
//             .fadeIn(duration: 600.ms)
//             .slideX(begin: 0.2, end: 0, curve: Curves.easeOut),
//       ),
//     );
//   }
// }
// // --- END OF CORRECTED CODE ---
// // --- END OF CORRECTED CODE ---
// // --- END OF NEW CODE ---
// // --- END OF NEW CODE ---

// // --- START OF CORRECTED CODE ---
// // --- START OF NEW, RICH GRADIENT CODE ---
// // --- START OF NEW CODE (INSPIRED BY REFERENCE IMAGE) ---
// // --- START OF NEW CODE (LAYERED RICH GRADIENT) ---
// // --- START OF NEW MERGED CODE ---
// // --- START OF NEW CORRECTED CODE (CONTENT VISIBILITY FIXED) ---
// class _PerformingItemCard extends StatelessWidget {
//   final List<Color> gradientColors; // Main card ke background ke liye
//   final IconData icon; // Icon at top-left
//   final String title, subtitle, location, stat; // Main content
//   final String bottomMessage; // Message in the peeking bottom layer
//   final Color bottomMessageColor; // Color of the peeking bottom layer

//   const _PerformingItemCard({
//     required this.gradientColors,
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.location,
//     required this.stat,
//     this.bottomMessage = '🔥 High Demand Role', // Default message
//     this.bottomMessageColor = const Color(0xFFFACC15), // Default yellow color
//   });

//   @override
//   Widget build(BuildContext context) {
//     // Height and width adjusted based on screenshot
//     const double cardWidth = 300;
//     const double mainCardHeight = 180; // Main gradient card ki height
//     const double bottomLayerPeekHeight = 35; // Bottom layer kitna peek karega

//     return Container(
//       width: cardWidth,
//       height:
//           mainCardHeight +
//           (bottomLayerPeekHeight / 2) +
//           5, // Total height for Stack
//       margin: const EdgeInsets.only(right: 16),
//       child: Stack(
//         clipBehavior:
//             Clip.none, // Allow bottom layer to extend beyond main card's bottom
//         children: [
//           // Bottom Layer: The peeking message section
//           Positioned(
//             bottom: 0, // Stack ke bottom se start hoga
//             left: 0,
//             right: 0,
//             child: Container(
//               height: mainCardHeight / 3, // Roughly 1/3rd height of main card
//               decoration: BoxDecoration(
//                 color: bottomMessageColor,
//                 borderRadius: BorderRadius.circular(
//                   24,
//                 ), // Keep consistent radius
//               ),
//               child: Center(
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                   child: Text(
//                     bottomMessage,
//                     style: TextStyle(
//                       color:
//                           bottomMessageColor.computeLuminance() > 0.5
//                               ? Colors.black87
//                               : Colors.white,
//                       fontWeight: FontWeight.w500,
//                       fontSize: 13,
//                     ),
//                     maxLines: 1,
//                     overflow: TextOverflow.ellipsis,
//                   ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5, end: 0),
//                 ),
//               ),
//             ),
//           ),
//           // Main Card Body: Rich Gradient with Original Content
//           Positioned(
//             top: 0,
//             left: 0,
//             right: 0,
//             child: Container(
//               height: mainCardHeight, // Fixed height for main card
//               padding: const EdgeInsets.all(20),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: gradientColors,
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(24), // Consistent radius
//                 boxShadow: [
//                   BoxShadow(
//                     color: gradientColors.last.withOpacity(0.4),
//                     blurRadius: 18,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment:
//                     MainAxisAlignment
//                         .spaceBetween, // Distribute content vertically
//                 children: [
//                   // Top Row: Icon and "Hot" Badge
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Icon with Glass background
//                       GlassContainer(
//                             borderRadius: 12,
//                             blur: 5,
//                             gradient: LinearGradient(
//                               colors: [
//                                 Colors.white.withOpacity(0.25),
//                                 const Color.fromARGB(
//                                   255,
//                                   3,
//                                   1,
//                                   1,
//                                 ).withOpacity(0.1),
//                               ],
//                               begin: Alignment.topLeft,
//                               end: Alignment.bottomRight,
//                             ),
//                             // padding: const EdgeInsets.all(8),
//                             child: Icon(icon, color: Colors.white, size: 22),
//                           )
//                           .animate()
//                           .fadeIn(delay: 100.ms)
//                           .scale(begin: const Offset(0.8, 0.8)),

//                       // "Hot" Badge - Refined Glass look
//                       GlassContainer(
//                         borderRadius: 12,
//                         blur: 5,
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.red.withOpacity(0.4),
//                             Colors.red.withOpacity(0.2),
//                           ],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         border: Border.all(
//                           color: Colors.white.withOpacity(0.2),
//                           width: 1,
//                         ),
//                         //  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
//                         child: const Row(
//                           mainAxisSize: MainAxisSize.min,
//                           children: [
//                             Icon(
//                               LucideIcons.flame,
//                               color: Colors.white,
//                               size: 12,
//                             ),
//                             SizedBox(width: 4),
//                             Text(
//                               'Hot',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 11,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ).animate().fadeIn(delay: 200.ms),
//                     ],
//                   ),

//                   // Job Title (Bada aur bold) - No Spacer needed here
//                   Text(
//                     title,
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       shadows: [Shadow(blurRadius: 3, color: Colors.black45)],
//                     ),
//                     maxLines: 2, // Allow two lines
//                     overflow: TextOverflow.ellipsis,
//                   ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),

//                   // Company Name (Chhota)
//                   Text(
//                     subtitle,
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.8),
//                       fontSize: 13,
//                       shadows: const [
//                         Shadow(blurRadius: 2, color: Colors.black26),
//                       ],
//                     ),
//                   ).animate().fadeIn(delay: 400.ms),

//                   // Location and Stats Row
//                   Row(
//                     children: [
//                       Icon(
//                         LucideIcons.mapPin,
//                         color: Colors.white.withOpacity(0.8),
//                         size: 14,
//                       ),
//                       const SizedBox(width: 4),
//                       Expanded(
//                         child: Text(
//                           location,
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.8),
//                             fontSize: 12,
//                           ),
//                           overflow: TextOverflow.ellipsis,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Icon(
//                         LucideIcons.users,
//                         color: Colors.white.withOpacity(0.8),
//                         size: 14,
//                       ),
//                       const SizedBox(width: 4),
//                       Text(
//                         stat,
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.8),
//                           fontSize: 12,
//                         ),
//                       ),
//                     ],
//                   ).animate().fadeIn(delay: 500.ms),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// // --- END OF NEW CORRECTED CODE ---
// // --- END OF NEW MERGED CODE ---- END OF NEW CODE (LAYERED RICH GRADIENT) ---
// // --- END OF NEW CODE (INSPIRED BY REFERENCE IMAGE) ---
// // --- END OF NEW, RICH GRADIENT CODE ---
// // --- END OF CORRECTED CODE ---

// class _QuickActionsList extends StatelessWidget {
//   final Function(Widget) createRoute;
//   const _QuickActionsList({required this.createRoute});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//       child: Column(
//         children: [
//           _QuickActionItem(
//             icon: LucideIcons.plusCircle,
//             title: 'Post New Job',
//             subtitle: 'Create job listing for students',
//             onTap:
//                 () => Navigator.push(
//                   context,
//                   createRoute(const JobPostingScreen()),
//                 ),
//           ),
//           _QuickActionItem(
//             icon: LucideIcons.trophy,
//             title: 'Host Hackathon',
//             subtitle: 'Organize coding competition',
//             onTap:
//                 () => Navigator.push(
//                   context,
//                   createRoute(const HackathonCreationScreen()),
//                 ),
//           ),
//           _QuickActionItem(
//             icon: LucideIcons.fileText,
//             title: 'Create Assessment',
//             subtitle: 'Build custom skill tests',
//             onTap:
//                 () => Navigator.push(
//                   context,
//                   createRoute(const TestCreationScreen()),
//                 ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // --- START OF CORRECTED CODE ---
// // --- START OF NEW CODE (SOLID CARD) ---
// class _QuickActionItem extends StatelessWidget {
//   final IconData icon;
//   final String title, subtitle;
//   final VoidCallback onTap;
//   const _QuickActionItem({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // GlassContainer ko hata kar ek styled Container use karenge
//     return Container(
//       margin: const EdgeInsets.only(
//         bottom: 12.0,
//       ), // Margin rakha spacing ke liye
//       decoration: BoxDecoration(
//         color: Colors.white, // Solid white background
//         borderRadius: BorderRadius.circular(16), // Rounded corners
//         border: Border.all(
//           color: Colors.grey.shade200,
//           width: 1.5,
//         ), // Visible border
//         boxShadow: [
//           // Soft shadow for depth
//           BoxShadow(
//             color: Colors.grey.shade200.withOpacity(0.8),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Material(
//         // Material for InkWell splash
//         color: Colors.transparent,
//         borderRadius: BorderRadius.circular(
//           16,
//         ), // Match container border radius
//         child: InkWell(
//           // Use InkWell for tap effect
//           onTap: onTap,
//           borderRadius: BorderRadius.circular(
//             16,
//           ), // Match container border radius
//           child: Padding(
//             // Padding ko InkWell ke andar rakha
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16,
//               vertical: 12,
//             ), // Padding adjust ki
//             child: Row(
//               // Row use karenge ListTile ki jagah better control ke liye
//               children: [
//                 // Leading Icon with vibrant background
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     // Use a slightly more opaque gradient
//                     gradient: LinearGradient(
//                       colors: [
//                         const Color(
//                           0xFF9333EA,
//                         ).withOpacity(0.8), // Purple (More Opaque)
//                         const Color(
//                           0xFFC084FC,
//                         ).withOpacity(0.6), // Lighter Purple (More Opaque)
//                       ],
//                       begin: Alignment.topLeft,
//                       end: Alignment.bottomRight,
//                     ),
//                     borderRadius: BorderRadius.circular(12), // Rounded square
//                     boxShadow: [
//                       // Add shadow to icon background too
//                       BoxShadow(
//                         color: const Color(0xFF9333EA).withOpacity(0.3),
//                         blurRadius: 8,
//                         offset: const Offset(0, 2),
//                       ),
//                     ],
//                   ),
//                   child: Icon(
//                     icon,
//                     color: Colors.white,
//                     size: 22,
//                   ), // Icon white aur thoda bada
//                 ),
//                 const SizedBox(width: 16), // Space between icon and text
//                 // Title and Subtitle Column
//                 Expanded(
//                   // Taaki text wrap ho agar lamba ho
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         title,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w600, // Thoda bolder
//                           color: _primaryTextColor, // Original Dark Text
//                           fontSize: 16, // Thoda bada title
//                         ),
//                       ),
//                       const SizedBox(height: 2), // Space between title/subtitle
//                       Text(
//                         subtitle,
//                         style: TextStyle(
//                           color:
//                               _secondaryTextColor, // Original Light Gray Text
//                           fontSize: 13,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 8), // Space before trailing icon
//                 // Trailing Icon
//                 Icon(
//                   LucideIcons.chevronRight,
//                   color: _secondaryTextColor.withOpacity(
//                     0.7,
//                   ), // Thoda halka trailing icon
//                   size: 20,
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// // --- END OF NEW CODE (SOLID CARD) ---

// // --- END OF CORRECTED CODE ---
// // --- START OF NEW CODE ---
// class _RecentApplicationsList extends StatelessWidget {
//   final Function(Widget) createRoute;
//   const _RecentApplicationsList({required this.createRoute}); // Key added

//   @override
//   Widget build(BuildContext context) {
//     final applicantsController = Provider.of<ApplicantsController>(context);
//     final recentApplicants =
//         applicantsController.applicants.take(3).toList(); // Take first 3

//     // Card ko hata kar styled Container use karenge
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16.0), // Margin added here
//       decoration: BoxDecoration(
//         color: Colors.white, // Solid white background
//         borderRadius: BorderRadius.circular(
//           16,
//         ), // Rounded corners consistent with Quick Actions
//         border: Border.all(
//           color: Colors.grey.shade200,
//           width: 1.5,
//         ), // Visible border
//         boxShadow: [
//           // Soft shadow consistent with Quick Actions
//           BoxShadow(
//             color: Colors.grey.shade200.withOpacity(0.8),
//             blurRadius: 10,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       // Use ClipRRect to ensure children respect border radius
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(16),
//         child: Column(
//           // Use ListView.separated for dividers, limit to 3 items
//           children: [
//             ListView.separated(
//                   itemCount: recentApplicants.length, // Limit to 3
//                   shrinkWrap: true, // Important inside Column/ScrollView
//                   physics:
//                       const NeverScrollableScrollPhysics(), // Disable internal scrolling
//                   padding: EdgeInsets.zero, // Remove default ListView padding
//                   itemBuilder: (context, index) {
//                     final applicant = recentApplicants[index];
//                     // Use the new _RecentApplicationItem
//                     return _RecentApplicationItem(
//                       applicant: applicant,
//                       onTap:
//                           () => Navigator.push(
//                             context,
//                             createRoute(
//                               ApplicantProfileScreen(applicantId: applicant.id),
//                             ),
//                           ),
//                     );
//                   },
//                   separatorBuilder:
//                       (context, index) => Padding(
//                         // Use Padding + Divider for better control
//                         padding: const EdgeInsets.only(
//                           left: 72.0,
//                           right: 16.0,
//                         ), // Indent divider from left (Avatar width + padding)
//                         child: Divider(
//                           height: 1,
//                           thickness: 1,
//                           color: Colors.grey.shade100, // Lighter divider color
//                         ),
//                       ),
//                 )
//                 // === ANIMATIONS ADDED HERE ===
//                 .animate(
//                   delay: 600.ms,
//                 ) // Staggered animation (interval removed)
//                 .fadeIn(duration: 500.ms)
//                 .slideY(
//                   begin: 0.1,
//                   end: 0,
//                   curve: Curves.easeOut,
//                 ), // Slide from bottom
//           ],
//         ),
//       ),
//     );
//   }
// }

// // --- END OF NEW CODE ---

// // --- START OF NEW CODE ---
// class _RecentApplicationItem extends StatelessWidget {
//   final Applicant applicant;
//   final VoidCallback onTap;
//   const _RecentApplicationItem({
//     required this.applicant,
//     required this.onTap,
//   }); // Key added

//   @override
//   Widget build(BuildContext context) {
//     // Generate a color based on the applicant's name for the avatar
//     final avatarColor =
//         Colors.primaries[applicant.name.hashCode % Colors.primaries.length];

//     // Use Material for InkWell splash effect
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         // Use InkWell for tap effect
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(
//             horizontal: 16.0,
//             vertical: 12.0,
//           ), // Consistent padding
//           child: Row(
//             children: [
//               // Enhanced Avatar
//               CircleAvatar(
//                 backgroundColor: avatarColor.withOpacity(
//                   0.2,
//                 ), // Lighter background
//                 child: Text(
//                   applicant.name.isNotEmpty
//                       ? applicant.name.substring(0, 1)
//                       : '?', // Handle empty name
//                   style: TextStyle(
//                     color: avatarColor, // Use generated color for text
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 16),
//               // Name and Applied For Column
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       applicant.name,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.w600, // Slightly bolder
//                         color: _primaryTextColor,
//                         fontSize: 15, // Adjusted size
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       "Applied for ${applicant.appliedFor}",
//                       style: const TextStyle(
//                         color: _secondaryTextColor,
//                         fontSize: 13, // Adjusted size
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 8),
//               // Time Text (Trailing)
//               const Text(
//                 "Just now", // Replace with actual time logic if available
//                 style: TextStyle(color: _secondaryTextColor, fontSize: 12),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
// // --- END OF NEW CODE ---

// class _NotificationSheet extends StatelessWidget {
//   final List<NotificationItem> notifications;
//   final Function(NotificationItem) onNotificationTap;
//   const _NotificationSheet({
//     required this.notifications,
//     required this.onNotificationTap,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.symmetric(vertical: 8.0),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 40,
//             height: 5,
//             margin: const EdgeInsets.symmetric(vertical: 8),
//             decoration: BoxDecoration(
//               color: Colors.grey.shade300,
//               borderRadius: BorderRadius.circular(10),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(16.0),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Notifications',
//                 style: Theme.of(context).textTheme.titleLarge,
//               ),
//             ),
//           ),
//           if (notifications.isEmpty)
//             const Center(
//               child: Padding(
//                 padding: EdgeInsets.all(32.0),
//                 child: Text('No new notifications.'),
//               ),
//             )
//           else
//             Flexible(
//               child: ListView.builder(
//                 shrinkWrap: true,
//                 itemCount: notifications.length,
//                 itemBuilder: (context, index) {
//                   final notification = notifications[index];
//                   return ListTile(
//                     leading: CircleAvatar(
//                       backgroundColor: Theme.of(
//                         context,
//                       ).primaryColor.withOpacity(0.1),
//                       child: Icon(
//                         notification.icon,
//                         color: Theme.of(context).primaryColor,
//                         size: 20,
//                       ),
//                     ),
//                     title: Text(
//                       notification.title,
//                       style: const TextStyle(fontWeight: FontWeight.w500),
//                     ),
//                     subtitle: Text(notification.subtitle),
//                     trailing: Text(
//                       notification.time,
//                       style: Theme.of(context).textTheme.bodySmall,
//                     ),
//                     onTap: () => onNotificationTap(notification),
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 24,
//                       vertical: 4,
//                     ),
//                   );
//                 },
//               ),
//             ),
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }
// }

import 'package:educourse/company/company_login/views/screens/AiRecruitmentFeatureScreen%20.dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:educourse/company/company_login/views/widgets/bottom_navigation.dart';
import 'package:educourse/company/utils/glass_container.dart';
import 'package:educourse/student_login/community_hub/community_hub_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';

// Imports for controllers and models
import '../../controllers/app_controller.dart';
import '../../controllers/applicants_controller.dart';
import '../../models/applicant.dart';

// Imports for navigation target screens
import 'jobs/jobs_list_screen.dart';
import 'hackathons/hackathons_list_screen.dart';
import 'applicants/applicants_screen.dart';
import 'freelancing/freelancing_list_screen.dart';
import 'settings_screen.dart';
import 'hackathons/hackathon_detail_screen.dart';
import 'applicants/applicant_profile_screen.dart';
import 'jobs/job_posting_screen.dart';
import 'hackathons/hackathon_creation_screen.dart';
import 'tests/test_creation_screen.dart';

// --- Theme Colors and Styles ---
const Color _backgroundColor = Color(0xFFF5F5F7);
const Color _primaryTextColor = Color(0xFF111827);
const Color _secondaryTextColor = Color(0xFF6B7280);

// --- Notification Model ---
enum NotificationType { hackathon, job, applicant }

class NotificationItem {
  final String id;
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  final NotificationType type;
  final String targetId;
  NotificationItem({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    required this.targetId,
  });
}

// --- MAIN SCREEN WIDGET (NAVIGATION STRUCTURE RESTORED) ---
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget _getScreen(int index) {
    switch (index) {
      case 0:
        return const _HomeTab();
      case 1:
        return const JobsListScreen();
      case 2:
        return const HackathonsListScreen();
      case 3:
        return const ApplicantsApp();
      case 4:
        return const OpportunitiesScreen();
      default:
        return const _HomeTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);
    return Scaffold(
      // Wapas original Scaffold structure
      body: _getScreen(appController.currentIndex),
      bottomNavigationBar: const BottomNavigation(),

      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {
      //     // Navigate to target screen on tap
      //     Navigator.push(
      //       context,
      //       MaterialPageRoute(
      //         builder: (context) => AiRecruitmentFeatureScreen(),
      //       ),
      //     );
      //   },
      //   icon: const Icon(Icons.design_services, color: Colors.white), // 🚀
      //   label: const Text(""),
      //   // backgroundColor: const Color(0xFF6A1B9A), // your dark purple theme
      //   backgroundColor: Color(0xFF163968),
      //   elevation: 8,
      // ),

      //floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

// --- HOME TAB (Made StatefulWidget to handle notification state) ---
class _HomeTab extends StatefulWidget {
  const _HomeTab();
  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<_HomeTab> {
  int _newNotificationCount = 0;
  List<NotificationItem> _notifications = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _generateNotifications();
  }

  void _generateNotifications() {
    // This logic creates dummy notifications. You can replace it with real data.
    final applicantsController = Provider.of<ApplicantsController>(
      context,
      listen: false,
    );
    if (applicantsController.applicants.isNotEmpty) {
      final applicant = applicantsController.applicants.first;
      _notifications = [
        NotificationItem(
          id: 'n2',
          icon: LucideIcons.userPlus,
          title: applicant.name,
          subtitle: 'Applied for a role',
          time: '1d ago',
          type: NotificationType.applicant,
          targetId: applicant.id,
        ),
      ];
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _newNotificationCount = _notifications.length;
          });
        }
      });
    }
  }

  void _navigateToNotificationTarget(
    BuildContext context,
    NotificationItem notification,
  ) {
    Navigator.pop(context); // Close the bottom sheet
    switch (notification.type) {
      case NotificationType.hackathon:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) =>
                    HackathonDetailScreen(hackathonId: notification.targetId),
          ),
        );
        break;
      case NotificationType.applicant:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder:
                (_) =>
                    ApplicantProfileScreen(applicantId: notification.targetId),
          ),
        );
        break;
      case NotificationType.job:
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Redirecting to Job ID: ${notification.targetId}"),
          ),
        );
        break;
    }
  }

  void _openNotifications() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder:
          (ctx) => _NotificationSheet(
            notifications: _notifications,
            onNotificationTap:
                (notification) =>
                    _navigateToNotificationTarget(ctx, notification),
          ),
    );
    setState(() {
      _newNotificationCount = 0;
    });
  }

  Route _createRoute(Widget screen) {
    return MaterialPageRoute(builder: (_) => screen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //backgroundColor: _backgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            // backgroundColor: _backgroundColor,
            backgroundColor: Color(0xFF163968),
            foregroundColor: Colors.white,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            leading: const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircleAvatar(child: Text('TC')),
            ),
            title: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recruiter Portal',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'TechCorp Inc.',
                  style: TextStyle(color: Colors.white, fontSize: 12),
                ),
              ],
            ),
            actions: [
              _NotificationBellWithBadge(
                count: _newNotificationCount,
                onTap: _openNotifications,
              ),
              IconButton(
                icon: const Icon(LucideIcons.settings, color: Colors.white),
                onPressed:
                    () => Navigator.push(
                      context,
                      _createRoute(const SettingsScreen()),
                    ),
              ),
            ],
          ),
          const SliverToBoxAdapter(child: _FeaturedCarousel()),
          const SliverToBoxAdapter(
            child: _SectionHeader(title: 'Overview', actionText: 'View All'),
          ),
          const SliverToBoxAdapter(child: _OverviewGrid()),
          const SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Top Performing',
              actionText: 'Manage All',
            ),
          ),
          const SliverToBoxAdapter(child: _TopPerformingList()),
          SliverToBoxAdapter(child: _SectionHeader(title: 'Quick Actions')),
          // --- QUICK ACTIONS NAVIGATION ADDED BACK ---
          SliverToBoxAdapter(
            child: _QuickActionsList(createRoute: _createRoute),
          ),
          const SliverToBoxAdapter(
            child: _SectionHeader(
              title: 'Recent Applications',
              actionText: 'View All',
            ),
          ),
          SliverToBoxAdapter(
            child: _RecentApplicationsList(createRoute: _createRoute),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }
}

// --- All UI Widgets for the Dashboard ---

class _NotificationBellWithBadge extends StatelessWidget {
  final int count;
  final VoidCallback onTap;
  const _NotificationBellWithBadge({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Icon(LucideIcons.bell, color: _secondaryTextColor),
          ),
          if (count > 0)
            Positioned(
              top: 8,
              right: 8,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// Other widgets like _SectionHeader, _FeaturedCarousel, etc., remain the same
class _SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  const _SectionHeader({required this.title, this.actionText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _primaryTextColor,
            ),
          ),
          if (actionText != null)
            TextButton(
              onPressed: () {},
              child: Text(
                actionText!,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).primaryColor,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FeaturedCarousel extends StatefulWidget {
  const _FeaturedCarousel();
  @override
  State<_FeaturedCarousel> createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<_FeaturedCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> carouselItems = [
      _FeaturedCard(
        title: 'Campus Recruitment Drive',
        subtitle: 'Connect with 500+ talented students this month',
        buttonText: 'Start Campaign',
        imageUrl:
            'https://images.unsplash.com/photo-1521737604893-d14cc237f11d?w=800',
        gradientColors: [Colors.blue.shade800, Colors.purple.shade800],
      ),
      _FeaturedCard(
        title: 'Host Your Hackathon',
        subtitle: 'Find innovators and problem solvers for your team',
        buttonText: 'Create Event',
        imageUrl:
            'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800',
        gradientColors: [Colors.purple.shade800, Colors.pink.shade800],
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          CarouselSlider(
            items: carouselItems,
            options: CarouselOptions(
              height: 180,
              autoPlay: true,
              viewportFraction: 1.0,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children:
                carouselItems.asMap().entries.map((entry) {
                  return Container(
                    width: 8.0,
                    height: 8.0,
                    margin: const EdgeInsets.symmetric(
                      vertical: 8.0,
                      horizontal: 4.0,
                    ),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color:
                          _currentIndex == entry.key
                              ? Theme.of(context).primaryColor
                              : Colors.grey.shade300,
                    ),
                  );
                }).toList(),
          ),
        ],
      ),
    );
  }
}

// === REDESIGNED _FeaturedCard (Based on Reference Image for Carousel) ===
class _FeaturedCard extends StatelessWidget {
  // Original parameters needed by CarouselSlider items
  final String title, subtitle, buttonText, imageUrl;
  final List<Color> gradientColors; // Gradient ko overlay ke liye use karenge

  // Parameters inspired by reference image (add default values or make them required)
  final String location;
  final double rating;
  final String price;

  const _FeaturedCard({
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.imageUrl,
    required this.gradientColors,
    this.location = 'Remote', // Default value
    this.rating = 4.5, // Default value
    this.price = 'Free', // Default value
  });

  @override
  Widget build(BuildContext context) {
    // Card design inspired by reference image, adapted for CarouselSlider
    return Container(
      // Margin ko CarouselSlider ke options mein control karna better hai,
      // lekin agar yahaan chahiye toh rakh sakte hain:
      margin: const EdgeInsets.symmetric(
        horizontal: 5.0,
      ), // Adjust spacing between cards if needed
      child: ClipRRect(
        // To ensure rounded corners clip the image and overlay
        borderRadius: BorderRadius.circular(24.0),
        child: Stack(
          fit: StackFit.expand, // Important for CarouselSlider item
          children: [
            // 1. Background Image
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
              // Loading indicator
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    value:
                        loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                );
              },
              // Error placeholder
              errorBuilder:
                  (context, error, stackTrace) => Container(
                    color: Colors.grey.shade400,
                    child: const Center(
                      child: Icon(
                        Icons.broken_image,
                        color: Colors.white,
                        size: 40,
                      ),
                    ),
                  ),
            ),

            // 2. Dark Gradient Overlay at the bottom
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.5), // Mid-transparency
                    Colors.black.withOpacity(0.9), // Darker at the bottom
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.5, 0.8, 1.0], // Adjust gradient stops
                ),
              ),
            ),

            // 3. Content on top of the overlay (Positioned at bottom)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Padding(
                padding: const EdgeInsets.all(16.0), // Padding adjust ki
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Title
                    Text(
                          title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20, // Slightly smaller for carousel
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(blurRadius: 3, color: Colors.black45),
                            ],
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                        .animate()
                        .fadeIn(delay: 100.ms)
                        .slideY(begin: 0.1, end: 0),

                    const SizedBox(height: 6),

                    // Location and Rating Row
                    Row(
                      children: [
                        const Icon(
                          LucideIcons.mapPin,
                          color: Colors.white70,
                          size: 13,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          location, // Using the new location parameter
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.star_rounded,
                          color: Colors.amber,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          rating.toStringAsFixed(
                            1,
                          ), // Using the new rating parameter
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ).animate().fadeIn(delay: 200.ms),

                    const SizedBox(height: 12),

                    // Price and Button Row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          price, // Using the new price parameter
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ).animate().fadeIn(delay: 300.ms),

                        // Action Button
                        ElevatedButton(
                              onPressed: () {
                                // TODO: Add action
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white.withOpacity(0.95),
                                foregroundColor:
                                    gradientColors
                                        .last, // Use gradient color for text
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 8,
                                ), // Button size adjust kiya
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                tapTargetSize:
                                    MaterialTapTargetSize
                                        .shrinkWrap, // Reduce tap area slightly
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    buttonText, // Using original buttonText
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  const Icon(LucideIcons.arrowRight, size: 14),
                                ],
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 400.ms)
                            .scale(begin: const Offset(0.9, 0.9)),
                      ],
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

class _OverviewGrid extends StatelessWidget {
  const _OverviewGrid();
  @override
  Widget build(BuildContext context) {
    // Define MEDIUM DARK Colors and LOCAL ASSET IMAGE PATHS
    // NOTE: Replace these with actual asset paths if needed.
    // const String assetPathPrefix = 'assets/company_assets/';

    // === COLOR CHANGE HERE ===
    final Color jobsColor = Colors.blue.shade700; // Medium Dark Blue
    const String jobsIllustration = 'assets/company_assets/v2.png';
    final Color appsColor = Colors.purple.shade600; // Medium Dark Purple
    const String appsIllustration = 'assets/company_assets/v4.png';
    final Color eventsColor = Colors.amber.shade700; // Medium Dark Yellow/Amber
    const String eventsIllustration = 'assets/company_assets/v3.png';
    final Color assessmentsColor = Colors.pink.shade500; // Medium Dark Pink
    const String assessmentsIllustration = 'assets/company_assets/v6.png';
    // ========================

    // AppController instance to handle bottom navigation index change
    final appController = Provider.of<AppController>(context, listen: false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.55,
        children: [
              _OverviewCard(
                backgroundColor: jobsColor, // Passing medium dark color
                value: '24',
                label: 'Jobs Posted',
                imageAssetPath: jobsIllustration,
                // ⭐️ ADDED: onTap logic to navigate to JobsListScreen (index 1)
                // onTap: () => appController.setCurrentIndex(1),
                onTap:
                    () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder:
                            (context) => const CommunityHubPage(
                              initialIndex: 0,
                              isCompanyView: true,
                            ),
                      ),
                    ),
              ),
              _OverviewCard(
                backgroundColor: appsColor, // Passing medium dark color
                value: '156',
                label: 'Recruitment Assistant',
                imageAssetPath: appsIllustration,
                // ⭐️ ADDED: onTap logic to navigate to ApplicantsApp screen (index 3)
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) {
                        return AiRecruitmentFeatureScreen();
                      },
                    ),
                  );
                },
              ),
              _OverviewCard(
                backgroundColor: eventsColor, // Passing medium dark color
                value: '8',
                label: 'Events Hosted',
                imageAssetPath: eventsIllustration,
                // ⭐️ ADDED: onTap logic to navigate to HackathonsListScreen (index 2)
                onTap: () => appController.setCurrentIndex(2),
              ),
              _OverviewCard(
                backgroundColor: assessmentsColor, // Passing medium dark color
                value: '12',
                label: 'Explore Innovation',
                imageAssetPath: assessmentsIllustration,
                // ⭐️ ADDED: TAP LOGIC FOR 'Explore Innovation' - Navigates to Hackathons List (index 2)
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      // Yeh screen ka naam aapko ExploreInnovationScreen() se replace karna hoga
                      builder: (context) => ExploreInnovation(),
                    ),
                  );
                },
              ),
            ]
            .animate(interval: 100.ms, delay: 300.ms)
            .fadeIn(duration: 500.ms)
            .slideY(begin: 0.2, end: 0, curve: Curves.easeOut),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final Color backgroundColor; // Now expects a medium dark color
  final String value;
  final String label;
  final String imageAssetPath;
  // ⭐️ ADDED: New onTap callback
  final VoidCallback? onTap;

  const _OverviewCard({
    required this.backgroundColor,
    required this.value,
    required this.label,
    required this.imageAssetPath,
    // ⭐️ ADDED: onTap ko constructor mein receive karein
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final cardInnerWidth = (screenWidth / 2) - (16 * 1.5);

    return InkWell(
      // ⭐️ WRAPPED with InkWell for tap/splash effect
      onTap: onTap, // ⭐️ ADDED: onTap function yahaan use kiya
      borderRadius: BorderRadius.circular(
        20,
      ), // InkWell ka border radius set kiya
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: backgroundColor, // Use the passed medium dark color
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: backgroundColor.withOpacity(
                0.4,
              ), // Use darker color for shadow
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Content Area (Text on the left)
            Positioned(
              top: 0,
              left: 0,
              bottom: 0,
              width: cardInnerWidth * 0.65,
              child: Padding(
                padding: const EdgeInsets.only(
                  left: 16.0,
                  top: 16,
                  bottom: 16,
                  right: 4,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                          value,
                          style: const TextStyle(
                            // Text color always white
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white, // FIX: Always white
                            height: 1.1,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )
                        .animate()
                        .fadeIn(delay: 100.ms)
                        .slideX(begin: -0.1, end: 0),
                    const SizedBox(height: 6),
                    Text(
                          label,
                          style: TextStyle(
                            // Text color always white (slightly transparent)
                            color: Colors.white.withOpacity(
                              0.9,
                            ), // FIX: Always white (slightly transparent)
                            fontSize: 13,
                            height: 1.2,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                        .animate()
                        .fadeIn(delay: 200.ms)
                        .slideX(begin: -0.1, end: 0),
                  ],
                ),
              ),
            ),

            // Illustration Area (Right side)
            Positioned(
              top: 5,
              right: -10,
              bottom: 5,
              width: cardInnerWidth * 0.45,
              child: Container(
                alignment: Alignment.centerRight,
                child: Image.asset(
                      imageAssetPath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        debugPrint(
                          'Error loading local illustration: $error at path: $imageAssetPath',
                        );
                        return Container(
                          alignment: Alignment.center,
                          color: Colors.transparent,
                          child: Icon(
                            LucideIcons.imageOff,
                            // FIX: Icon color always white (transparent) on dark background
                            color: Colors.white.withOpacity(0.3),
                            size: 30,
                          ),
                        );
                      },
                    )
                    .animate(delay: 300.ms)
                    .fadeIn(duration: 500.ms)
                    .scale(
                      begin: const Offset(0.8, 0.8),
                      curve: Curves.easeOutBack,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopPerformingList extends StatelessWidget {
  const _TopPerformingList();

  @override
  Widget build(BuildContext context) {
    // Height adjusted for new mainCardHeight (180) + bottomLayerPeekHeight (35/2) + extra for shadow
    return SizedBox(
      height:
          180 +
          (35 / 2) +
          10, // mainCardHeight + bottomLayerPeekHeight/2 + shadow_offset
      child: ListView(
        clipBehavior: Clip.none,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.only(left: 16, right: 16, top: 4, bottom: 10),
        children: [
              _PerformingItemCard(
                gradientColors: const [
                  Color(0xFFF43F5E),
                  Color(0xFFBE123C),
                ], // Red gradient
                icon: LucideIcons.code,
                title: 'Senior Full Stack Developer',
                subtitle: 'Your Company',
                location: 'San Francisco, CA',
                stat: '42 applications',
                bottomMessage: '🔥 High Demand Role',
                bottomMessageColor: const Color(0xFFFACC15), // Yellow
              ),
              _PerformingItemCard(
                gradientColors: const [
                  Color(0xFF14B8A6),
                  Color(0xFF0D9488),
                ], // Teal gradient
                icon: LucideIcons.briefcase,
                title: 'Backend Engineer',
                subtitle: 'Your Company',
                location: 'Austin, TX',
                stat: '35 applications',
                bottomMessage: '🚀 Team Expanding',
                bottomMessageColor: const Color(0xFF3B82F6), // Bright Blue
              ),
              _PerformingItemCard(
                gradientColors: const [
                  Color(0xFFf97316),
                  Color(0xFFea580c),
                ], // Orange gradient
                icon: LucideIcons.trophy,
                title: 'Innovate AI Hackathon',
                subtitle: 'Your Company',
                location: 'Remote',
                stat: '120 participants',
                bottomMessage: '✅ Registration Open',
                bottomMessageColor: const Color(0xFF22C55E), // Green
              ),
            ]
            .animate(interval: 150.ms, delay: 400.ms)
            .fadeIn(duration: 600.ms)
            .slideX(begin: 0.2, end: 0, curve: Curves.easeOut),
      ),
    );
  }
}

class _PerformingItemCard extends StatelessWidget {
  final List<Color> gradientColors; // Main card ke background ke liye
  final IconData icon; // Icon at top-left
  final String title, subtitle, location, stat; // Main content
  final String bottomMessage; // Message in the peeking bottom layer
  final Color bottomMessageColor; // Color of the peeking bottom layer

  const _PerformingItemCard({
    required this.gradientColors,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.location,
    required this.stat,
    this.bottomMessage = '🔥 High Demand Role', // Default message
    this.bottomMessageColor = const Color(0xFFFACC15), // Default yellow color
  });

  @override
  Widget build(BuildContext context) {
    // Height and width adjusted based on screenshot
    const double cardWidth = 300;
    const double mainCardHeight = 180; // Main gradient card ki height
    const double bottomLayerPeekHeight = 35; // Bottom layer kitna peek karega

    return Container(
      width: cardWidth,
      height:
          mainCardHeight +
          (bottomLayerPeekHeight / 2) +
          5, // Total height for Stack
      margin: const EdgeInsets.only(right: 16),
      child: Stack(
        clipBehavior:
            Clip.none, // Allow bottom layer to extend beyond main card's bottom
        children: [
          // Bottom Layer: The peeking message section
          Positioned(
            bottom: 0, // Stack ke bottom se start hoga
            left: 0,
            right: 0,
            child: Container(
              height: mainCardHeight / 3, // Roughly 1/3rd height of main card
              decoration: BoxDecoration(
                color: bottomMessageColor,
                borderRadius: BorderRadius.circular(
                  24,
                ), // Keep consistent radius
              ),
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    bottomMessage,
                    style: TextStyle(
                      color:
                          bottomMessageColor.computeLuminance() > 0.5
                              ? Colors.black87
                              : Colors.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5, end: 0),
                ),
              ),
            ),
          ),
          // Main Card Body: Rich Gradient with Original Content
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: mainCardHeight, // Fixed height for main card
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24), // Consistent radius
                boxShadow: [
                  BoxShadow(
                    color: gradientColors.last.withOpacity(0.4),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween, // Distribute content vertically
                children: [
                  // Top Row: Icon and "Hot" Badge
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon with Glass background
                      GlassContainer(
                            borderRadius: 12,
                            blur: 5,
                            gradient: LinearGradient(
                              colors: [
                                Colors.white.withOpacity(0.25),
                                const Color.fromARGB(
                                  255,
                                  3,
                                  1,
                                  1,
                                ).withOpacity(0.1),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            // padding: const EdgeInsets.all(8),
                            child: Icon(icon, color: Colors.white, size: 22),
                          )
                          .animate()
                          .fadeIn(delay: 100.ms)
                          .scale(begin: const Offset(0.8, 0.8)),

                      // "Hot" Badge - Refined Glass look
                      GlassContainer(
                        borderRadius: 12,
                        blur: 5,
                        gradient: LinearGradient(
                          colors: [
                            Colors.red.withOpacity(0.4),
                            Colors.red.withOpacity(0.2),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 1,
                        ),
                        //  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              LucideIcons.flame,
                              color: Colors.white,
                              size: 12,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Hot',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ).animate().fadeIn(delay: 200.ms),
                    ],
                  ),

                  // Job Title (Bada aur bold) - No Spacer needed here
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      shadows: [Shadow(blurRadius: 3, color: Colors.black45)],
                    ),
                    maxLines: 2, // Allow two lines
                    overflow: TextOverflow.ellipsis,
                  ).animate().fadeIn(delay: 300.ms).slideY(begin: 0.2, end: 0),

                  // Company Name (Chhota)
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 13,
                      shadows: const [
                        Shadow(blurRadius: 2, color: Colors.black26),
                      ],
                    ),
                  ).animate().fadeIn(delay: 400.ms),

                  // Location and Stats Row
                  Row(
                    children: [
                      Icon(
                        LucideIcons.mapPin,
                        color: Colors.white.withOpacity(0.8),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          location,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Icon(
                        LucideIcons.users,
                        color: Colors.white.withOpacity(0.8),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        stat,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.8),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ).animate().fadeIn(delay: 500.ms),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionsList extends StatelessWidget {
  final Function(Widget) createRoute;
  const _QuickActionsList({required this.createRoute});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          _QuickActionItem(
            icon: LucideIcons.plusCircle,
            title: 'Post New Job',
            subtitle: 'Create job listing for students',
            onTap:
                () => Navigator.push(
                  context,
                  createRoute(const JobPostingScreen()),
                ),
          ),
          _QuickActionItem(
            icon: LucideIcons.trophy,
            title: 'Host Hackathon',
            subtitle: 'Organize coding competition',
            onTap:
                () => Navigator.push(
                  context,
                  createRoute(const HackathonCreationScreen()),
                ),
          ),
          _QuickActionItem(
            icon: LucideIcons.fileText,
            title: 'Create Assessment',
            subtitle: 'Build custom skill tests',
            onTap:
                () => Navigator.push(
                  context,
                  createRoute(const TestCreationScreen()),
                ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionItem extends StatelessWidget {
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  const _QuickActionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // GlassContainer ko hata kar ek styled Container use karenge
    return Container(
      margin: const EdgeInsets.only(
        bottom: 12.0,
      ), // Margin rakha spacing ke liye
      decoration: BoxDecoration(
        color: Colors.white, // Solid white background
        borderRadius: BorderRadius.circular(16), // Rounded corners
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1.5,
        ), // Visible border
        boxShadow: [
          // Soft shadow for depth
          BoxShadow(
            color: Colors.grey.shade200.withOpacity(0.8),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        // Material for InkWell splash
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(
          16,
        ), // Match container border radius
        child: InkWell(
          // Use InkWell for tap effect
          onTap: onTap,
          borderRadius: BorderRadius.circular(
            16,
          ), // Match container border radius
          child: Padding(
            // Padding ko InkWell ke andar rakha
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ), // Padding adjust ki
            child: Row(
              // Row use karenge ListTile ki jagah better control ke liye
              children: [
                // Leading Icon with vibrant background
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    // Use a slightly more opaque gradient
                    gradient: LinearGradient(
                      colors: [
                        const Color(
                          0xFF9333EA,
                        ).withOpacity(0.8), // Purple (More Opaque)
                        const Color(
                          0xFFC084FC,
                        ).withOpacity(0.6), // Lighter Purple (More Opaque)
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(12), // Rounded square
                    boxShadow: [
                      // Add shadow to icon background too
                      BoxShadow(
                        color: const Color(0xFF9333EA).withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(
                    icon,
                    color: Colors.white,
                    size: 22,
                  ), // Icon white aur thoda bada
                ),
                const SizedBox(width: 16), // Space between icon and text
                // Title and Subtitle Column
                Expanded(
                  // Taaki text wrap ho agar lamba ho
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600, // Thoda bolder
                          color: _primaryTextColor, // Original Dark Text
                          fontSize: 16, // Thoda bada title
                        ),
                      ),
                      const SizedBox(height: 2), // Space between title/subtitle
                      Text(
                        subtitle,
                        style: TextStyle(
                          color:
                              _secondaryTextColor, // Original Light Gray Text
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8), // Space before trailing icon
                // Trailing Icon
                Icon(
                  LucideIcons.chevronRight,
                  color: _secondaryTextColor.withOpacity(
                    0.7,
                  ), // Thoda halka trailing icon
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RecentApplicationsList extends StatelessWidget {
  final Function(Widget) createRoute;
  const _RecentApplicationsList({required this.createRoute}); // Key added

  @override
  Widget build(BuildContext context) {
    final applicantsController = Provider.of<ApplicantsController>(context);
    final recentApplicants =
        applicantsController.applicants.take(3).toList(); // Take first 3

    // Card ko hata kar styled Container use karenge
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0), // Margin added here
      decoration: BoxDecoration(
        color: Colors.white, // Solid white background
        borderRadius: BorderRadius.circular(
          16,
        ), // Rounded corners consistent with Quick Actions
        border: Border.all(
          color: Colors.grey.shade200,
          width: 1.5,
        ), // Visible border
        boxShadow: [
          // Soft shadow consistent with Quick Actions
          BoxShadow(
            color: Colors.grey.shade200.withOpacity(0.8),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      // Use ClipRRect to ensure children respect border radius
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          // Use ListView.separated for dividers, limit to 3 items
          children: [
            ListView.separated(
                  itemCount: recentApplicants.length, // Limit to 3
                  shrinkWrap: true, // Important inside Column/ScrollView
                  physics:
                      const NeverScrollableScrollPhysics(), // Disable internal scrolling
                  padding: EdgeInsets.zero, // Remove default ListView padding
                  itemBuilder: (context, index) {
                    final applicant = recentApplicants[index];
                    // Use the new _RecentApplicationItem
                    return _RecentApplicationItem(
                      applicant: applicant,
                      onTap:
                          () => Navigator.push(
                            context,
                            createRoute(
                              ApplicantProfileScreen(applicantId: applicant.id),
                            ),
                          ),
                    );
                  },
                  separatorBuilder:
                      (context, index) => Padding(
                        // Use Padding + Divider for better control
                        padding: const EdgeInsets.only(
                          left: 72.0,
                          right: 16.0,
                        ), // Indent divider from left (Avatar width + padding)
                        child: Divider(
                          height: 1,
                          thickness: 1,
                          color: Colors.grey.shade100, // Lighter divider color
                        ),
                      ),
                )
                // === ANIMATIONS ADDED HERE ===
                .animate(
                  delay: 600.ms,
                ) // Staggered animation (interval removed)
                .fadeIn(duration: 500.ms)
                .slideY(
                  begin: 0.1,
                  end: 0,
                  curve: Curves.easeOut,
                ), // Slide from bottom
          ],
        ),
      ),
    );
  }
}

class _RecentApplicationItem extends StatelessWidget {
  final Applicant applicant;
  final VoidCallback onTap;
  const _RecentApplicationItem({
    required this.applicant,
    required this.onTap,
  }); // Key added

  @override
  Widget build(BuildContext context) {
    // Generate a color based on the applicant's name for the avatar
    final avatarColor =
        Colors.primaries[applicant.name.hashCode % Colors.primaries.length];

    // Use Material for InkWell splash effect
    return Material(
      color: Colors.transparent,
      child: InkWell(
        // Use InkWell for tap effect
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
            vertical: 12.0,
          ), // Consistent padding
          child: Row(
            children: [
              // Enhanced Avatar
              CircleAvatar(
                backgroundColor: avatarColor.withOpacity(
                  0.2,
                ), // Lighter background
                child: Text(
                  applicant.name.isNotEmpty
                      ? applicant.name.substring(0, 1)
                      : '?', // Handle empty name
                  style: TextStyle(
                    color: avatarColor, // Use generated color for text
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              // Name and Applied For Column
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      applicant.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600, // Slightly bolder
                        color: _primaryTextColor,
                        fontSize: 15, // Adjusted size
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Applied for ${applicant.appliedFor}",
                      style: const TextStyle(
                        color: _secondaryTextColor,
                        fontSize: 13, // Adjusted size
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              // Time Text (Trailing)
              const Text(
                "Just now", // Replace with actual time logic if available
                style: TextStyle(color: _secondaryTextColor, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationSheet extends StatelessWidget {
  final List<NotificationItem> notifications;
  final Function(NotificationItem) onNotificationTap;
  const _NotificationSheet({
    required this.notifications,
    required this.onNotificationTap,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 5,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Notifications',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),
          if (notifications.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text('No new notifications.'),
              ),
            )
          else
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notification = notifications[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(
                        context,
                      ).primaryColor.withOpacity(0.1),
                      child: Icon(
                        notification.icon,
                        color: Theme.of(context).primaryColor,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      notification.title,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text(notification.subtitle),
                    trailing: Text(
                      notification.time,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    onTap: () => onNotificationTap(notification),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 4,
                    ),
                  );
                },
              ),
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
