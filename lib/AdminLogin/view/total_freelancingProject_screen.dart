// import 'package:flutter/material.dart';
// import 'package:pie_chart/pie_chart.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:provider/provider.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'dart:math';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   // Re-using specific colors from the previous report screens
//   static const purple = Color(0xFF8B5CF6);
//   static const cyan = Color(0xFF06B6D4);
//   static const orange = Color(0xFFF97316);
//   static const blue = Color(0xFF3B82F6);
//   static const green = Color(0xFF16A34A);
//   static const brown = Color(0xFFB45309);
// }

// // Project Model (Based on your Freelancing UI screenshot)
// class Project {
//   final int id;
//   final String title;
//   final String client;
//   final String category; // e.g., 'Web Dev', 'Design', 'Marketing'
//   final String status; // 'Open', 'In Progress', 'Completed', 'Canceled'
//   final double budget;
//   final DateTime postedDate;
//   final int totalBids;
//   final int totalHires;

//   Project({
//     required this.id,
//     required this.title,
//     required this.client,
//     required this.category,
//     required this.status,
//     required this.budget,
//     required this.postedDate,
//     required this.totalBids,
//     required this.totalHires,
//   });
// }

// // =======================================================
// // CONTROLLER (Data Logic)
// // =======================================================

// class FreelancingProjectController with ChangeNotifier {
//   List<Project> allProjects = [];
//   Map<String, List<Project>> projectsByCategory = {};

//   FreelancingProjectController() {
//     _generateMockData();
//   }

//   void _generateMockData() {
//     final random = Random();
//     final categories = ['Web Dev', 'Design', 'Writing', 'Marketing', 'Fintech', 'Consulting'];
//     final statuses = ['Open', 'In Progress', 'Completed', 'Canceled'];

//     allProjects = List.generate(60, (index) {
//       final category = categories[random.nextInt(categories.length)];
//       final status = statuses[random.nextInt(statuses.length)];
//       final budget = (random.nextInt(100) + 20) * 100.0;
//       final totalBids = status == 'Open' ? random.nextInt(30) + 5 : 0;
//       final totalHires = status == 'Completed' ? 1 : 0;
//       final postedDate = DateTime.now().subtract(Duration(days: random.nextInt(180)));

//       return Project(
//         id: index + 1001,
//         title: '$category Project ${index + 1}',
//         client: 'Client ${String.fromCharCode(65 + random.nextInt(26))}',
//         category: category,
//         status: status,
//         budget: budget,
//         postedDate: postedDate,
//         totalBids: totalBids,
//         totalHires: totalHires,
//       );
//     });

//     // Group by category for the primary chart
//     for (var project in allProjects) {
//       projectsByCategory.putIfAbsent(project.category, () => []).add(project);
//     }
//     notifyListeners();
//   }
// }

// // =======================================================
// // FREELANCING PROJECT REPORT SCREEN
// // =======================================================

// class FreelancingProjectReportScreen extends StatefulWidget {
//   const FreelancingProjectReportScreen({super.key});

//   @override
//   _FreelancingProjectReportScreenState createState() => _FreelancingProjectReportScreenState();
// }

// class _FreelancingProjectReportScreenState extends State<FreelancingProjectReportScreen> {
//   final List<String> bannerImages = [
//     'https://picsum.photos/id/1050/800/300',
//     'https://picsum.photos/id/1051/800/300',
//     'https://picsum.photos/id/1052/800/300',
//   ];
//   int _currentBanner = 0;
//   String? _selectedCategory;
//   String? _selectedStatus;

//   // Replicating the modified _gradientCard widget structure
//   Widget _gradientCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required Color backgroundColor,
//     double? width,
//   }) {
//     const Color foregroundColor = Colors.white;
//     final Color fadedForegroundColor = foregroundColor.withOpacity(0.85);

//     return Container(
//       width: width ?? 150,
//       decoration: BoxDecoration(
//         color: backgroundColor,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           // FIX: Standard BoxShadow for visual effect
//           BoxShadow(
//             color: backgroundColor.withOpacity(0.4),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       padding: const EdgeInsets.all(14),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Icon(icon, size: 28, color: fadedForegroundColor),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               color: foregroundColor,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(title, style: TextStyle(fontSize: 14, color: fadedForegroundColor)),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => FreelancingProjectController(),
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Freelancing Project Report'), leading: const BackButton()),
//         body: Consumer<FreelancingProjectController>(
//           builder: (context, controller, _) {
//             final categoryList = controller.projectsByCategory.keys.toList();
//             final statusList = ['Open', 'In Progress', 'Completed', 'Canceled'];

//             List<Project> filteredProjects = controller.allProjects;

//             // Apply Filters
//             if (_selectedCategory != null && _selectedCategory != 'All') {
//               filteredProjects = filteredProjects
//                   .where((p) => p.category == _selectedCategory)
//                   .toList();
//             }
//             if (_selectedStatus != null) {
//               filteredProjects = filteredProjects
//                   .where((p) => p.status == _selectedStatus)
//                   .toList();
//             }

//             // Calculate KPIs
//             final screenWidth = MediaQuery.of(context).size.width;
//             final totalProjects = filteredProjects.length;
//             final openBids = filteredProjects.where((p) => p.status == 'Open').length;
//             final inProgress = filteredProjects.where((p) => p.status == 'In Progress').length;
//             final completedProjects = filteredProjects.where((p) => p.status == 'Completed').length;
//             final totalBudget = filteredProjects.map((p) => p.budget).fold(0.0, (a, b) => a + b);
//             final totalHires = filteredProjects.map((p) => p.totalHires).fold(0, (a, b) => a + b);

//             // Dynamic Pie Chart Data Logic: Group by Category or Status
//             final Map<String, double> pieData = {};
//             final pieTitle = (_selectedCategory == null || _selectedCategory == 'All')
//                 ? 'Project Distribution by Category'
//                 : '$_selectedCategory Projects by Status';

//             if (_selectedCategory == null || _selectedCategory == 'All') {
//               // Primary view: Group by Category
//               controller.projectsByCategory.forEach((category, list) {
//                 final statusFilteredList = list.where(
//                     (p) => _selectedStatus == null || p.status == _selectedStatus,
//                 ).toList();
//                 if (statusFilteredList.isNotEmpty) {
//                   pieData[category] = statusFilteredList.length.toDouble();
//                 }
//               });
//             } else {
//               // Category is selected, show distribution by Status
//               for (var status in statusList) {
//                 final count = filteredProjects.where((p) => p.status == status).length;
//                 if (count > 0) {
//                   pieData[status] = count.toDouble();
//                 }
//               }
//             }

//             if (pieData.isEmpty) {
//               pieData['No Data'] = 1.0;
//             }

//             // Calculate width for the KPI Cards
//             final cardWidth = (screenWidth - 48) / 3 < 140
//                 ? screenWidth / 2 - 24
//                 : (screenWidth - 48) / 3;

//             return SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // Banner Slider
//                   Column(
//                     children: [
//                       CarouselSlider(
//                         items: bannerImages
//                             .map(
//                               (url) => ClipRRect(
//                                 borderRadius: BorderRadius.circular(20),
//                                 child: Image.network(
//                                   url,
//                                   fit: BoxFit.cover,
//                                   width: double.infinity,
//                                 ),
//                               ),
//                             )
//                             .toList(),
//                         options: CarouselOptions(
//                           height: 170,
//                           autoPlay: true,
//                           enlargeCenterPage: true,
//                           aspectRatio: 16 / 9,
//                           onPageChanged:
//                               (idx, _) => setState(() => _currentBanner = idx),
//                         ),
//                       ),
//                       AnimatedSmoothIndicator(
//                         activeIndex: _currentBanner,
//                         count: bannerImages.length,
//                         effect: const WormEffect(
//                           dotHeight: 10,
//                           dotWidth: 10,
//                           activeDotColor: Colors.blue,
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 22),

//                   // Filter Section (Dropdowns)
//                   Row(
//                     children: [
//                       Expanded(
//                         child: DropdownButton<String>(
//                           isExpanded: true,
//                           value: _selectedCategory,
//                           hint: const Text('Select Category'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Categories'),
//                             ),
//                             ...categoryList
//                                 .map(
//                                   (i) => DropdownMenuItem(
//                                     value: i,
//                                     child: Text(i),
//                                   ),
//                                 )
//                           ],
//                           onChanged: (val) {
//                             setState(() {
//                               _selectedCategory = val;
//                               if (val == null) _selectedStatus = null;
//                             });
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: DropdownButton<String>(
//                           isExpanded: true,
//                           value: _selectedStatus,
//                           hint: const Text('Select Status'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Statuses'),
//                             ),
//                             ...statusList
//                                 .map(
//                                   (s) => DropdownMenuItem(
//                                     value: s,
//                                     child: Text(s),
//                                   ),
//                                 )
//                           ],
//                           onChanged: (val) => setState(() => _selectedStatus = val),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),

//                   // Summary Cards (KPIs)
//                   Wrap(
//                     spacing: 12,
//                     runSpacing: 12,
//                     children: [
//                       _gradientCard(
//                         title: 'Total Projects',
//                         value: totalProjects.toString(),
//                         icon: Icons.work_history,
//                         backgroundColor: AppTheme.purple,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Open for Bids',
//                         value: openBids.toString(),
//                         icon: Icons.public,
//                         backgroundColor: AppTheme.cyan,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'In Progress',
//                         value: inProgress.toString(),
//                         icon: Icons.pending_actions,
//                         backgroundColor: AppTheme.orange,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Completed',
//                         value: completedProjects.toString(),
//                         icon: Icons.done_all,
//                         backgroundColor: AppTheme.green,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Total Budget (\$)',
//                         value: '\$${totalBudget.toStringAsFixed(0)}',
//                         icon: Icons.attach_money,
//                         backgroundColor: AppTheme.blue,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Total Hires',
//                         value: totalHires.toString(),
//                         icon: Icons.person_add,
//                         backgroundColor: AppTheme.brown,
//                         width: cardWidth,
//                       ),
//                     ],
//                   ),

//                   const SizedBox(height: 30),

//                   // Pie Chart
//                   Card(
//                     elevation: 5,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         children: [
//                           Text(
//                             pieTitle,
//                             style: const TextStyle(
//                               fontWeight: FontWeight.bold,
//                               fontSize: 18,
//                             ),
//                             textAlign: TextAlign.center,
//                           ),
//                           const SizedBox(height: 12),
//                           PieChart(
//                             dataMap: pieData,
//                             animationDuration: const Duration(milliseconds: 900),
//                             chartRadius: MediaQuery.of(context).size.width / 2.2,
//                             chartType: ChartType.ring,
//                             ringStrokeWidth: 24,
//                             colorList: [
//                               Colors.red.shade700,
//                               Colors.blue.shade700,
//                               Colors.green.shade700,
//                               Colors.orange.shade700,
//                               Colors.purple.shade700,
//                               Colors.teal.shade700,
//                             ],
//                             legendOptions: const LegendOptions(
//                               showLegends: true,
//                               legendPosition: LegendPosition.right,
//                             ),
//                             chartValuesOptions: const ChartValuesOptions(
//                               showChartValuesInPercentage: true,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:math';

// =======================================================
// MOCK/PLACEHOLDER MODELS & THEME
// =======================================================

class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  // Re-using specific colors from the previous report screens
  static const purple = Color(0xFF8B5CF6);
  static const cyan = Color(0xFF06B6D4);
  static const orange = Color(0xFFF97316);
  static const blue = Color(0xFF3B82F6);
  static const green = Color(0xFF16A34A);
  static const brown = Color(0xFFB45309);
}

// Project Model (Based on your Freelancing UI screenshot)
class Project {
  final int id;
  final String title;
  final String client;
  final String category; // e.g., 'Web Dev', 'Design', 'Marketing'
  final String status; // 'Open', 'In Progress', 'Completed', 'Canceled'
  final double budget;
  final DateTime postedDate;
  final int totalBids;
  final int totalHires;

  Project({
    required this.id,
    required this.title,
    required this.client,
    required this.category,
    required this.status,
    required this.budget,
    required this.postedDate,
    required this.totalBids,
    required this.totalHires,
  });
}

// =======================================================
// CONTROLLER (Data Logic)
// =======================================================

class FreelancingProjectController with ChangeNotifier {
  List<Project> allProjects = [];
  Map<String, List<Project>> projectsByCategory = {};

  FreelancingProjectController() {
    _generateMockData();
  }

  void _generateMockData() {
    final random = Random();
    final categories = [
      'Web Dev',
      'Design',
      'Writing',
      'Marketing',
      'Fintech',
      'Consulting',
    ];
    final statuses = ['Open', 'In Progress', 'Completed', 'Canceled'];

    allProjects = List.generate(60, (index) {
      final category = categories[random.nextInt(categories.length)];
      final status = statuses[random.nextInt(statuses.length)];
      final budget = (random.nextInt(100) + 20) * 100.0;
      final totalBids = status == 'Open' ? random.nextInt(30) + 5 : 0;
      final totalHires = status == 'Completed' ? 1 : 0;
      final postedDate = DateTime.now().subtract(
        Duration(days: random.nextInt(180)),
      );

      return Project(
        id: index + 1001,
        title: '$category Project ${index + 1}',
        client: 'Client ${String.fromCharCode(65 + random.nextInt(26))}',
        category: category,
        status: status,
        budget: budget,
        postedDate: postedDate,
        totalBids: totalBids,
        totalHires: totalHires,
      );
    });

    // Group by category for the primary chart
    for (var project in allProjects) {
      projectsByCategory.putIfAbsent(project.category, () => []).add(project);
    }
    notifyListeners();
  }
}

// =======================================================
// FREELANCING PROJECT REPORT SCREEN
// =======================================================

class FreelancingProjectReportScreen extends StatefulWidget {
  const FreelancingProjectReportScreen({super.key});

  @override
  _FreelancingProjectReportScreenState createState() =>
      _FreelancingProjectReportScreenState();
}

class _FreelancingProjectReportScreenState
    extends State<FreelancingProjectReportScreen> {
  final List<String> bannerImages = [
    'https://picsum.photos/id/1050/800/300',
    'https://picsum.photos/id/1051/800/300',
    'https://picsum.photos/id/1052/800/300',
  ];
  int _currentBanner = 0;
  String? _selectedCategory;
  String? _selectedStatus;

  // Replicating the modified _gradientCard widget structure
  Widget _gradientCard({
    required String title,
    required String value,
    required IconData icon,
    required Color backgroundColor,
    double? width,
  }) {
    const Color foregroundColor = Colors.white;
    final Color fadedForegroundColor = foregroundColor.withOpacity(0.85);

    return Container(
      width: width ?? 150,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          // FIX: Standard BoxShadow for visual effect
          BoxShadow(
            color: backgroundColor.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 28, color: fadedForegroundColor),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: foregroundColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(fontSize: 14, color: fadedForegroundColor),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => FreelancingProjectController(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Freelancing Project Report'),
          leading: const BackButton(),
        ),
        body: Consumer<FreelancingProjectController>(
          builder: (context, controller, _) {
            final categoryList = controller.projectsByCategory.keys.toList();
            final statusList = ['Open', 'In Progress', 'Completed', 'Canceled'];

            List<Project> filteredProjects = controller.allProjects;

            // Apply Filters
            if (_selectedCategory != null && _selectedCategory != 'All') {
              filteredProjects =
                  filteredProjects
                      .where((p) => p.category == _selectedCategory)
                      .toList();
            }
            if (_selectedStatus != null) {
              filteredProjects =
                  filteredProjects
                      .where((p) => p.status == _selectedStatus)
                      .toList();
            }

            // Calculate KPIs
            final screenWidth = MediaQuery.of(context).size.width;
            final totalProjects = filteredProjects.length;
            final openBids =
                filteredProjects.where((p) => p.status == 'Open').length;
            final inProgress =
                filteredProjects.where((p) => p.status == 'In Progress').length;
            final completedProjects =
                filteredProjects.where((p) => p.status == 'Completed').length;
            final totalBudget = filteredProjects
                .map((p) => p.budget)
                .fold(0.0, (a, b) => a + b);
            final totalHires = filteredProjects
                .map((p) => p.totalHires)
                .fold(0, (a, b) => a + b);

            // Dynamic Pie Chart Data Logic: Group by Category or Status
            final Map<String, double> pieData = {};
            final pieTitle =
                (_selectedCategory == null || _selectedCategory == 'All')
                    ? 'Project Distribution by Category'
                    : '$_selectedCategory Projects by Status';

            if (_selectedCategory == null || _selectedCategory == 'All') {
              // Primary view: Group by Category
              controller.projectsByCategory.forEach((category, list) {
                final statusFilteredList =
                    list
                        .where(
                          (p) =>
                              _selectedStatus == null ||
                              p.status == _selectedStatus,
                        )
                        .toList();
                if (statusFilteredList.isNotEmpty) {
                  pieData[category] = statusFilteredList.length.toDouble();
                }
              });
            } else {
              // Category is selected, show distribution by Status
              for (var status in statusList) {
                final count =
                    filteredProjects.where((p) => p.status == status).length;
                if (count > 0) {
                  pieData[status] = count.toDouble();
                }
              }
            }

            if (pieData.isEmpty) {
              pieData['No Data'] = 1.0;
            }

            // Calculate width for the KPI Cards
            final cardWidth =
                (screenWidth - 48) / 3 < 140
                    ? screenWidth / 2 - 24
                    : (screenWidth - 48) / 3;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Banner Slider
                  Column(
                    children: [
                      CarouselSlider(
                        items:
                            bannerImages
                                .map(
                                  (url) => ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Image.network(
                                      url,
                                      fit: BoxFit.cover,
                                      width: double.infinity,
                                    ),
                                  ),
                                )
                                .toList(),
                        options: CarouselOptions(
                          height: 170,
                          autoPlay: true,
                          enlargeCenterPage: true,
                          aspectRatio: 16 / 9,
                          onPageChanged:
                              (idx, _) => setState(() => _currentBanner = idx),
                        ),
                      ),
                      AnimatedSmoothIndicator(
                        activeIndex: _currentBanner,
                        count: bannerImages.length,
                        effect: const WormEffect(
                          dotHeight: 10,
                          dotWidth: 10,
                          activeDotColor: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // Filter Section (Dropdowns)
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedCategory,
                          hint: const Text('Select Category'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Categories'),
                            ),
                            ...categoryList.map(
                              (i) => DropdownMenuItem(value: i, child: Text(i)),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() {
                              _selectedCategory = val;
                              if (val == null) _selectedStatus = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedStatus,
                          hint: const Text('Select Status'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Statuses'),
                            ),
                            ...statusList.map(
                              (s) => DropdownMenuItem(value: s, child: Text(s)),
                            ),
                          ],
                          onChanged:
                              (val) => setState(() => _selectedStatus = val),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Summary Cards (KPIs)
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      // _gradientCard(
                      //   title: 'Total Projects',
                      //   value: totalProjects.toString(),
                      //   icon: Icons.work_history,
                      //   backgroundColor: AppTheme.purple,
                      //   width: cardWidth,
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
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return _gradientCard(
                              title: 'Total Projects',
                              value: studentCount.toString(),
                              icon: Icons.work_history,
                              backgroundColor: AppTheme.purple,
                              width: cardWidth,
                            );
                          }

                          // State 2: Agar koi error aa jaye
                          if (snapshot.hasError) {
                            return _gradientCard(
                              title: 'Total Projects',
                              value: studentCount.toString(),
                              icon: Icons.work_history,
                              backgroundColor: AppTheme.purple,
                              width: cardWidth,
                            );
                          }

                          // State 3: Jab data successfully aa jaye
                          // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
                          // final studentCount = snapshot.data?.size ?? 0;

                          return _gradientCard(
                            title: 'Total Projects',
                            value: studentCount.toString(),
                            icon: Icons.work_history,
                            backgroundColor: AppTheme.purple,
                            width: cardWidth,
                          );
                        },
                      ),

                      _gradientCard(
                        title: 'Open for Bids',
                        value: openBids.toString(),
                        icon: Icons.public,
                        backgroundColor: AppTheme.cyan,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'In Progress',
                        value: inProgress.toString(),
                        icon: Icons.pending_actions,
                        backgroundColor: AppTheme.orange,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Completed',
                        value: completedProjects.toString(),
                        icon: Icons.done_all,
                        backgroundColor: AppTheme.green,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Total Budget (\$)',
                        value: '\$${totalBudget.toStringAsFixed(0)}',
                        icon: Icons.attach_money,
                        backgroundColor: AppTheme.blue,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Total Hires',
                        value: totalHires.toString(),
                        icon: Icons.person_add,
                        backgroundColor: AppTheme.brown,
                        width: cardWidth,
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Pie Chart
                  Card(
                    elevation: 5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Text(
                            pieTitle,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          PieChart(
                            dataMap: pieData,
                            animationDuration: const Duration(
                              milliseconds: 900,
                            ),
                            chartRadius:
                                MediaQuery.of(context).size.width / 2.2,
                            chartType: ChartType.ring,
                            ringStrokeWidth: 24,
                            colorList: [
                              Colors.red.shade700,
                              Colors.blue.shade700,
                              Colors.green.shade700,
                              Colors.orange.shade700,
                              Colors.purple.shade700,
                              Colors.teal.shade700,
                            ],
                            legendOptions: const LegendOptions(
                              showLegends: true,
                              legendPosition: LegendPosition.right,
                            ),
                            chartValuesOptions: const ChartValuesOptions(
                              showChartValuesInPercentage: true,
                            ),
                          ),
                        ],
                      ),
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
}
