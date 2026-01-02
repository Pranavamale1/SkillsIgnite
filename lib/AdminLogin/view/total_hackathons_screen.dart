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

// // Hackathon Model
// class Hackathon {
//   final int id;
//   final String title;
//   final String category; // e.g., 'AI', 'Web Dev', 'Data Science'
//   final String format; // e.g., 'Online', 'In-Person', 'Hybrid'
//   final DateTime startDate;
//   final DateTime endDate;
//   final String status; // 'Active', 'Upcoming', 'Completed'
//   final int totalSubmissions;
//   final int registeredTeams;
//   final double averageRating;

//   Hackathon({
//     required this.id,
//     required this.title,
//     required this.category,
//     required this.format,
//     required this.startDate,
//     required this.endDate,
//     required this.status,
//     required this.totalSubmissions,
//     required this.registeredTeams,
//     required this.averageRating,
//   });
// }

// // =======================================================
// // CONTROLLER (Data Logic)
// // =======================================================

// class TotalHackathonsController with ChangeNotifier {
//   List<Hackathon> allHackathons = [];
//   Map<String, List<Hackathon>> hackathonsByCategory = {};

//   TotalHackathonsController() {
//     _generateMockData();
//   }

//   void _generateMockData() {
//     final random = Random();
//     final categories = ['AI/ML', 'Web Dev', 'Fintech', 'Gaming', 'Mobile App'];
//     final formats = ['Online', 'In-Person', 'Hybrid'];
//     final statuses = ['Active', 'Upcoming', 'Completed'];

//     allHackathons = List.generate(40, (index) {
//       final category = categories[random.nextInt(categories.length)];
//       final format = formats[random.nextInt(formats.length)];
//       final status = statuses[random.nextInt(statuses.length)];
//       final registeredTeams = random.nextInt(100) + 10;
//       final submissions = status == 'Completed' ? random.nextInt(registeredTeams) : 0;
//       final rating = status == 'Completed' ? random.nextDouble() * 1.5 + 3.5 : 0.0;
//       final startDate = DateTime.now().subtract(Duration(days: random.nextInt(90))).add(Duration(days: index * 2));
//       final endDate = startDate.add(const Duration(days: 3));

//       return Hackathon(
//         id: index + 101,
//         title: '$category Challenge ${index + 1}',
//         category: category,
//         format: format,
//         startDate: startDate,
//         endDate: endDate,
//         status: status,
//         totalSubmissions: submissions,
//         registeredTeams: registeredTeams,
//         averageRating: double.parse(rating.toStringAsFixed(1)),
//       );
//     });

//     // Group by category for the primary chart
//     for (var hackathon in allHackathons) {
//       hackathonsByCategory.putIfAbsent(hackathon.category, () => []).add(hackathon);
//     }
//     notifyListeners();
//   }
// }

// // =======================================================
// // HACKATHON REPORT SCREEN
// // =======================================================

// class TotalHackathonsScreen extends StatefulWidget {
//   const TotalHackathonsScreen({super.key});

//   @override
//   _TotalHackathonsScreenState createState() => _TotalHackathonsScreenState();
// }

// class _TotalHackathonsScreenState extends State<TotalHackathonsScreen> {
//   final List<String> bannerImages = [
//     'https://picsum.photos/id/1030/800/300',
//     'https://picsum.photos/id/1031/800/300',
//     'https://picsum.photos/id/1032/800/300',
//   ];
//   int _currentBanner = 0;
//   String? _selectedCategory;
//   String? _selectedFormat;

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
//           // FIX APPLIED HERE: Direct list of BoxShadows
//           BoxShadow(
//             color: backgroundColor.withOpacity(0.4), // Dynamic color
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
//       create: (_) => TotalHackathonsController(),
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Total Hackathons'), leading: const BackButton()),
//         body: Consumer<TotalHackathonsController>(
//           builder: (context, controller, _) {
//             final categoryList = controller.hackathonsByCategory.keys.toList();
//             final formatList = ['Online', 'In-Person', 'Hybrid'];

//             List<Hackathon> filteredHackathons = controller.allHackathons;

//             // Apply Filters
//             if (_selectedCategory != null && _selectedCategory != 'All') {
//               filteredHackathons = filteredHackathons
//                   .where((h) => h.category == _selectedCategory)
//                   .toList();
//             }
//             if (_selectedFormat != null) {
//               filteredHackathons = filteredHackathons
//                   .where((h) => h.format == _selectedFormat)
//                   .toList();
//             }

//             // Calculate KPIs
//             final screenWidth = MediaQuery.of(context).size.width;
//             final totalHackathons = filteredHackathons.length;
//             final activeHackathons = filteredHackathons.where((h) => h.status == 'Active').length;
//             final completedHackathons = filteredHackathons.where((h) => h.status == 'Completed').length;
//             final totalSubmissions = filteredHackathons.map((h) => h.totalSubmissions).fold(0, (a, b) => a + b);
//             final totalRegisteredTeams = filteredHackathons.map((h) => h.registeredTeams).fold(0, (a, b) => a + b);
//             final avgRating = completedHackathons == 0
//                 ? 0.0
//                 : filteredHackathons.where((h) => h.status == 'Completed').map((h) => h.averageRating).fold(0.0, (a, b) => a + b) / completedHackathons;

//             // Dynamic Pie Chart Data Logic: Group by Category or Format
//             final Map<String, double> pieData = {};
//             final pieTitle = (_selectedCategory == null || _selectedCategory == 'All')
//                 ? 'Hackathon Distribution by Category'
//                 : '$_selectedCategory Hackathons by Format';

//             if (_selectedCategory == null || _selectedCategory == 'All') {
//               // Primary view: Group by Category
//               controller.hackathonsByCategory.forEach((category, list) {
//                 final formatFilteredList = list.where(
//                     (h) => _selectedFormat == null || h.format == _selectedFormat,
//                 ).toList();
//                 if (formatFilteredList.isNotEmpty) {
//                   pieData[category] = formatFilteredList.length.toDouble();
//                 }
//               });
//             } else {
//               // Category is selected, show distribution by Format
//               for (var format in formatList) {
//                 final count = filteredHackathons.where((h) => h.format == format).length;
//                 if (count > 0) {
//                   pieData[format] = count.toDouble();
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
//                               if (val == null) _selectedFormat = null;
//                             });
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: DropdownButton<String>(
//                           isExpanded: true,
//                           value: _selectedFormat,
//                           hint: const Text('Select Format'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Formats'),
//                             ),
//                             ...formatList
//                                 .map(
//                                   (f) => DropdownMenuItem(
//                                     value: f,
//                                     child: Text(f),
//                                   ),
//                                 )
//                           ],
//                           onChanged: (val) => setState(() => _selectedFormat = val),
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
//                         title: 'Total Hackathons',
//                         value: totalHackathons.toString(),
//                         icon: Icons.emoji_events,
//                         backgroundColor: AppTheme.purple,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Active Hackathons',
//                         value: activeHackathons.toString(),
//                         icon: Icons.directions_run,
//                         backgroundColor: AppTheme.cyan,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Completed Events',
//                         value: completedHackathons.toString(),
//                         icon: Icons.check_circle,
//                         backgroundColor: AppTheme.green,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Total Submissions',
//                         value: totalSubmissions.toString(),
//                         icon: Icons.upload_file,
//                         backgroundColor: AppTheme.orange,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Total Registered Teams',
//                         value: totalRegisteredTeams.toString(),
//                         icon: Icons.group_add,
//                         backgroundColor: AppTheme.blue,
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. Rating',
//                         value: avgRating.toStringAsFixed(1),
//                         icon: Icons.star_rate,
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

// Hackathon Model
class Hackathon {
  final int id;
  final String title;
  final String category; // e.g., 'AI', 'Web Dev', 'Data Science'
  final String format; // e.g., 'Online', 'In-Person', 'Hybrid'
  final DateTime startDate;
  final DateTime endDate;
  final String status; // 'Active', 'Upcoming', 'Completed'
  final int totalSubmissions;
  final int registeredTeams;
  final double averageRating;

  Hackathon({
    required this.id,
    required this.title,
    required this.category,
    required this.format,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.totalSubmissions,
    required this.registeredTeams,
    required this.averageRating,
  });
}

// =======================================================
// CONTROLLER (Data Logic)
// =======================================================

class TotalHackathonsController with ChangeNotifier {
  List<Hackathon> allHackathons = [];
  Map<String, List<Hackathon>> hackathonsByCategory = {};

  TotalHackathonsController() {
    _generateMockData();
  }

  void _generateMockData() {
    final random = Random();
    final categories = ['AI/ML', 'Web Dev', 'Fintech', 'Gaming', 'Mobile App'];
    final formats = ['Online', 'In-Person', 'Hybrid'];
    final statuses = ['Active', 'Upcoming', 'Completed'];

    allHackathons = List.generate(40, (index) {
      final category = categories[random.nextInt(categories.length)];
      final format = formats[random.nextInt(formats.length)];
      final status = statuses[random.nextInt(statuses.length)];
      final registeredTeams = random.nextInt(100) + 10;
      final submissions =
          status == 'Completed' ? random.nextInt(registeredTeams) : 0;
      final rating =
          status == 'Completed' ? random.nextDouble() * 1.5 + 3.5 : 0.0;
      final startDate = DateTime.now()
          .subtract(Duration(days: random.nextInt(90)))
          .add(Duration(days: index * 2));
      final endDate = startDate.add(const Duration(days: 3));

      return Hackathon(
        id: index + 101,
        title: '$category Challenge ${index + 1}',
        category: category,
        format: format,
        startDate: startDate,
        endDate: endDate,
        status: status,
        totalSubmissions: submissions,
        registeredTeams: registeredTeams,
        averageRating: double.parse(rating.toStringAsFixed(1)),
      );
    });

    // Group by category for the primary chart
    for (var hackathon in allHackathons) {
      hackathonsByCategory
          .putIfAbsent(hackathon.category, () => [])
          .add(hackathon);
    }
    notifyListeners();
  }
}

// =======================================================
// HACKATHON REPORT SCREEN
// =======================================================

class TotalHackathonsScreen extends StatefulWidget {
  const TotalHackathonsScreen({super.key});

  @override
  _TotalHackathonsScreenState createState() => _TotalHackathonsScreenState();
}

class _TotalHackathonsScreenState extends State<TotalHackathonsScreen> {
  final List<String> bannerImages = [
    'https://picsum.photos/id/1031/800/300',
    'https://picsum.photos/id/1032/800/300',
  ];
  int _currentBanner = 0;
  String? _selectedCategory;
  String? _selectedFormat;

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
          // FIX APPLIED HERE: Direct list of BoxShadows
          BoxShadow(
            color: backgroundColor.withOpacity(0.4), // Dynamic color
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
      create: (_) => TotalHackathonsController(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Total Hackathons'),
          leading: const BackButton(),
        ),
        body: Consumer<TotalHackathonsController>(
          builder: (context, controller, _) {
            final categoryList = controller.hackathonsByCategory.keys.toList();
            final formatList = ['Online', 'In-Person', 'Hybrid'];

            List<Hackathon> filteredHackathons = controller.allHackathons;

            // Apply Filters
            if (_selectedCategory != null && _selectedCategory != 'All') {
              filteredHackathons =
                  filteredHackathons
                      .where((h) => h.category == _selectedCategory)
                      .toList();
            }
            if (_selectedFormat != null) {
              filteredHackathons =
                  filteredHackathons
                      .where((h) => h.format == _selectedFormat)
                      .toList();
            }

            // Calculate KPIs
            final screenWidth = MediaQuery.of(context).size.width;
            final totalHackathons = filteredHackathons.length;
            final activeHackathons =
                filteredHackathons.where((h) => h.status == 'Active').length;
            final completedHackathons =
                filteredHackathons.where((h) => h.status == 'Completed').length;
            final totalSubmissions = filteredHackathons
                .map((h) => h.totalSubmissions)
                .fold(0, (a, b) => a + b);
            final totalRegisteredTeams = filteredHackathons
                .map((h) => h.registeredTeams)
                .fold(0, (a, b) => a + b);
            final avgRating =
                completedHackathons == 0
                    ? 0.0
                    : filteredHackathons
                            .where((h) => h.status == 'Completed')
                            .map((h) => h.averageRating)
                            .fold(0.0, (a, b) => a + b) /
                        completedHackathons;

            // Dynamic Pie Chart Data Logic: Group by Category or Format
            final Map<String, double> pieData = {};
            final pieTitle =
                (_selectedCategory == null || _selectedCategory == 'All')
                    ? 'Hackathon Distribution by Category'
                    : '$_selectedCategory Hackathons by Format';

            if (_selectedCategory == null || _selectedCategory == 'All') {
              // Primary view: Group by Category
              controller.hackathonsByCategory.forEach((category, list) {
                final formatFilteredList =
                    list
                        .where(
                          (h) =>
                              _selectedFormat == null ||
                              h.format == _selectedFormat,
                        )
                        .toList();
                if (formatFilteredList.isNotEmpty) {
                  pieData[category] = formatFilteredList.length.toDouble();
                }
              });
            } else {
              // Category is selected, show distribution by Format
              for (var format in formatList) {
                final count =
                    filteredHackathons.where((h) => h.format == format).length;
                if (count > 0) {
                  pieData[format] = count.toDouble();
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
                              if (val == null) _selectedFormat = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedFormat,
                          hint: const Text('Select Format'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Formats'),
                            ),
                            ...formatList.map(
                              (f) => DropdownMenuItem(value: f, child: Text(f)),
                            ),
                          ],
                          onChanged:
                              (val) => setState(() => _selectedFormat = val),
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
                      //   title: 'Total Hackathons',
                      //   value: totalHackathons.toString(),
                      //   icon: Icons.emoji_events,
                      //   backgroundColor: AppTheme.purple,
                      //   width: cardWidth,
                      // ),
                      StreamBuilder<QuerySnapshot>(
                        // Yahaan 'users' collection ko listen karein
                        stream:
                            FirebaseFirestore.instance
                                .collection('hackathons')
                                .snapshots(),
                        builder: (context, snapshot) {
                          // 'snapshot' variable ab in braces { } ke andar defined hai
                          final studentCount = snapshot.data?.size ?? 0;

                          // State 1: Jab data load ho raha hai
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return _gradientCard(
                              title: 'Total Hackathons',
                              value: studentCount.toString(),
                              icon: Icons.emoji_events,
                              backgroundColor: AppTheme.purple,
                              width: cardWidth,
                            );
                          }

                          // State 2: Agar koi error aa jaye
                          if (snapshot.hasError) {
                            return _gradientCard(
                              title: 'Total Companies',
                              value: studentCount.toString(),
                              icon: Icons.business,
                              backgroundColor: AppTheme.purple, // Purple
                              width: cardWidth,
                            );
                          }

                          // State 3: Jab data successfully aa jaye
                          // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
                          // final studentCount = snapshot.data?.size ?? 0;

                          return _gradientCard(
                            title: 'Total Hackathons',
                            value: studentCount.toString(),
                            icon: Icons.emoji_events,
                            backgroundColor: AppTheme.purple,
                            width: cardWidth,
                          );
                        },
                      ),
                      _gradientCard(
                        title: 'Active Hackathons',
                        value: activeHackathons.toString(),
                        icon: Icons.directions_run,
                        backgroundColor: AppTheme.cyan,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Completed Events',
                        value: completedHackathons.toString(),
                        icon: Icons.check_circle,
                        backgroundColor: AppTheme.green,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Total Submissions',
                        value: totalSubmissions.toString(),
                        icon: Icons.upload_file,
                        backgroundColor: AppTheme.orange,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Total Registered Teams',
                        value: totalRegisteredTeams.toString(),
                        icon: Icons.group_add,
                        backgroundColor: AppTheme.blue,
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Avg. Rating',
                        value: avgRating.toStringAsFixed(1),
                        icon: Icons.star_rate,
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
