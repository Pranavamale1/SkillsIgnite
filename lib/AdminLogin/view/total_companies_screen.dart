// import 'package:flutter/material.dart';
// import 'package:pie_chart/pie_chart.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:provider/provider.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'dart:math';

// // =======================================================
// // MOCK/PLACEHOLDER MODELS & THEME
// // =======================================================

// // AppTheme placeholder (as used in TotalStudentsScreen)
// class AppTheme {
//   static const primaryColor = Color(0xFF152A4A);
//   static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)]; // Blue/Purple
//   // Re-using specific colors from the student screen's gradient cards
//   static const purple = Color(0xFF8B5CF6);
//   static const cyan = Color(0xFF06B6D4);
//   static const orange = Color(0xFFF97316);
//   static const blue = Color(0xFF3B82F6);
//   static const green = Color(0xFF16A34A);
//   static const brown = Color(0xFFB45309);
// }

// // Company Model (Based on your provided data structure)
// class Company {
//   final int id;
//   final String name;
//   final String email;
//   final String phone;
//   final String website;
//   final String industry;
//   final String size;
//   final String location;
//   final String description;
//   final String status; // 'active', 'pending', 'suspended'
//   final DateTime registrationDate;
//   final bool isVerified;
//   final double rating;
//   final int totalJobs;
//   final int activeJobs;
//   final int totalHires;
//   final int foundedYear;
//   final String employees; // e.g., '100-500'
//   final int employeeCount; // Numeric value for calculation

//   Company({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.phone,
//     required this.website,
//     required this.industry,
//     required this.size,
//     required this.location,
//     required this.description,
//     required this.status,
//     required this.registrationDate,
//     required this.isVerified,
//     required this.rating,
//     required this.totalJobs,
//     required this.activeJobs,
//     required this.totalHires,
//     required this.foundedYear,
//     required String headquarters,
//     required this.employees,
//     required List<String> benefits,
//     required Map<String, String> socialLinks,
//     required DateTime joinDate,
//     required this.employeeCount,
//   });
// }

// // =======================================================
// // CONTROLLER (Data Logic)
// // =======================================================

// class TotalCompaniesController with ChangeNotifier {
//   List<Company> allCompanies = [];
//   Map<String, List<Company>> companiesByIndustry = {};

//   TotalCompaniesController() {
//     _generateMockData();
//   }

//   void _generateMockData() {
//     final random = Random();
//     final industries = ['Technology', 'Design & Creative', 'Fintech', 'Consulting', 'Healthcare', 'Education'];
//     final sizes = ['Small (10-50 employees)', 'Medium (100-500 employees)', 'Large (1000+ employees)'];
//     final statuses = ['active', 'pending', 'suspended'];

//     allCompanies = List.generate(50, (index) {
//       final industry = industries[random.nextInt(industries.length)];
//       final size = sizes[random.nextInt(sizes.length)];
//       final status = statuses[random.nextInt(statuses.length)];
//       final isVerified = status == 'active' ? random.nextBool() : false;
//       final totalJobs = random.nextInt(30) + 5;
//       final activeJobs = status == 'active' ? random.nextInt(totalJobs) : 0;
//       final employeeCount = 50 + random.nextInt(9950);
//       final rating = random.nextDouble() * 1.5 + 3.5;

//       return Company(
//         id: index + 1,
//         name: '$industry Corp ${index + 1}',
//         email: 'contact$index@corp.com',
//         phone: '+1-555-${1000 + index}',
//         website: 'https://corp$index.com',
//         industry: industry,
//         size: size,
//         location: 'City ${random.nextInt(10)}',
//         description: 'Leading company in the $industry sector.',
//         status: status,
//         registrationDate: DateTime.now().subtract(Duration(days: random.nextInt(700))),
//         isVerified: isVerified,
//         rating: double.parse(rating.toStringAsFixed(1)),
//         totalJobs: totalJobs,
//         activeJobs: activeJobs,
//         totalHires: random.nextInt(200) + 10,
//         foundedYear: 2000 + random.nextInt(20),
//         headquarters: 'HQ ${random.nextInt(10)}',
//         employees: size,
//         benefits: ['WFO', 'Health', 'Bonus'],
//         socialLinks: {},
//         joinDate: DateTime.now().subtract(Duration(days: random.nextInt(90))),
//         employeeCount: employeeCount,
//       );
//     });

//     // Group by industry for the primary chart
//     for (var company in allCompanies) {
//       companiesByIndustry.putIfAbsent(company.industry, () => []).add(company);
//     }
//     notifyListeners();
//   }
// }

// // =======================================================
// // COMPANY REPORT SCREEN
// // =======================================================

// class TotalCompaniesScreen extends StatefulWidget {
//   const TotalCompaniesScreen({super.key});

//   @override
//   _TotalCompaniesScreenState createState() => _TotalCompaniesScreenState();
// }

// class _TotalCompaniesScreenState extends State<TotalCompaniesScreen> {
//   final List<String> bannerImages = [
//     'https://picsum.photos/id/1020/800/300',
//     'https://picsum.photos/id/1021/800/300',
//     'https://picsum.photos/id/1022/800/300',
//   ];
//   int _currentBanner = 0;
//   String? _selectedIndustry;
//   String? _selectedSize;

//   // Replicating the modified _gradientCard widget structure from TotalStudentsScreen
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
//           BoxShadow(
//               color: backgroundColor.withOpacity(0.4),
//               blurRadius: 12,
//               offset: const Offset(0, 4)),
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
//       create: (_) => TotalCompaniesController(),
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Total Companies'), leading: const BackButton()),
//         body: Consumer<TotalCompaniesController>(
//           builder: (context, controller, _) {
//             final industryList = controller.companiesByIndustry.keys.toList();
//             final sizeList = ['Small (10-50 employees)', 'Medium (100-500 employees)', 'Large (1000+ employees)'];

//             List<Company> filteredCompanies = controller.allCompanies;

//             // Apply Filters
//             if (_selectedIndustry != null && _selectedIndustry != 'All') {
//               filteredCompanies = filteredCompanies
//                   .where((c) => c.industry == _selectedIndustry)
//                   .toList();
//             }
//             if (_selectedSize != null) {
//               filteredCompanies = filteredCompanies
//                   .where((c) => c.size == _selectedSize)
//                   .toList();
//             }

//             // Calculate KPIs
//             final screenWidth = MediaQuery.of(context).size.width;
//             final totalCompanies = filteredCompanies.length;
//             final verifiedCompanies = filteredCompanies.where((c) => c.isVerified).length;
//             final pendingCompanies = filteredCompanies.where((c) => c.status == 'pending').length;
//             final totalActiveJobs = filteredCompanies.map((c) => c.activeJobs).fold(0, (a, b) => a + b);
//             final avgRating = totalCompanies == 0
//                 ? 0.0
//                 : filteredCompanies.map((c) => c.rating).fold(0.0, (a, b) => a + b) / totalCompanies;
//             final avgEmployeeCount = totalCompanies == 0
//                 ? 0
//                 : filteredCompanies.map((c) => c.employeeCount).fold(0, (a, b) => a + b) ~/ totalCompanies;

//             // Dynamic Pie Chart Data Logic: Group by Industry or Size
//             final Map<String, double> pieData = {};
//             final pieTitle = (_selectedIndustry == null || _selectedIndustry == 'All')
//                 ? 'Company Distribution by Industry'
//                 : '$_selectedIndustry Companies by Size';

//             if (_selectedIndustry == null || _selectedIndustry == 'All') {
//               // Primary view: Group by Industry
//               controller.companiesByIndustry.forEach((industry, list) {
//                 final sizeFilteredList = list.where(
//                     (c) => _selectedSize == null || c.size == _selectedSize,
//                 ).toList();
//                 if (sizeFilteredList.isNotEmpty) {
//                   pieData[industry] = sizeFilteredList.length.toDouble();
//                 }
//               });
//             } else {
//               // Industry is selected, show distribution by Size
//               for (var size in sizeList) {
//                 final count = filteredCompanies.where((c) => c.size == size).length;
//                 if (count > 0) {
//                   pieData[size.split(' ').first] = count.toDouble();
//                 }
//               }
//             }

//             if (pieData.isEmpty) {
//               pieData['No Data'] = 1.0;
//             }

//             // Calculate width for the KPI Cards (matching student screen logic)
//             final cardWidth = (screenWidth - 48) / 3 < 140
//                 ? screenWidth / 2 - 24
//                 : (screenWidth - 48) / 3;

//             return SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // Banner Slider (Matching student screen layout)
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
//                           value: _selectedIndustry,
//                           hint: const Text('Select Industry'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Industries'),
//                             ),
//                             ...industryList
//                                 .map(
//                                   (i) => DropdownMenuItem(
//                                     value: i,
//                                     child: Text(i),
//                                   ),
//                                 )
//                           ],
//                           onChanged: (val) {
//                             setState(() {
//                               _selectedIndustry = val;
//                               if (val == null) _selectedSize = null;
//                             });
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: DropdownButton<String>(
//                           isExpanded: true,
//                           value: _selectedSize,
//                           hint: const Text('Select Company Size'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Sizes'),
//                             ),
//                             ...sizeList
//                                 .map(
//                                   (size) => DropdownMenuItem(
//                                     value: size,
//                                     child: Text(size.split(' ').first), // Show only 'Small', 'Medium', 'Large'
//                                   ),
//                                 )
//                           ],
//                           onChanged: (val) => setState(() => _selectedSize = val),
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
//                         title: 'Total Companies',
//                         value: totalCompanies.toString(),
//                         icon: Icons.business,
//                         backgroundColor: AppTheme.purple, // Purple
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Verified Companies',
//                         value: verifiedCompanies.toString(),
//                         icon: Icons.verified,
//                         backgroundColor: AppTheme.cyan, // Cyan
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Pending Approvals',
//                         value: pendingCompanies.toString(),
//                         icon: Icons.pending,
//                         backgroundColor: AppTheme.orange, // Orange
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Total Active Jobs',
//                         value: totalActiveJobs.toString(),
//                         icon: Icons.work,
//                         backgroundColor: AppTheme.blue, // Blue
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. Rating',
//                         value: avgRating.toStringAsFixed(2),
//                         icon: Icons.star_rate,
//                         backgroundColor: AppTheme.green, // Green
//                         width: cardWidth,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. Employee Count',
//                         value: avgEmployeeCount.toString(),
//                         icon: Icons.people,
//                         backgroundColor: AppTheme.brown, // Brown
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

// AppTheme placeholder (as used in TotalStudentsScreen)
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ]; // Blue/Purple
  // Re-using specific colors from the student screen's gradient cards
  static const purple = Color(0xFF8B5CF6);
  static const cyan = Color(0xFF06B6D4);
  static const orange = Color(0xFFF97316);
  static const blue = Color(0xFF3B82F6);
  static const green = Color(0xFF16A34A);
  static const brown = Color(0xFFB45309);
}

// Company Model (Based on your provided data structure)
class Company {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String website;
  final String industry;
  final String size;
  final String location;
  final String description;
  final String status; // 'active', 'pending', 'suspended'
  final DateTime registrationDate;
  final bool isVerified;
  final double rating;
  final int totalJobs;
  final int activeJobs;
  final int totalHires;
  final int foundedYear;
  final String employees; // e.g., '100-500'
  final int employeeCount; // Numeric value for calculation

  Company({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.website,
    required this.industry,
    required this.size,
    required this.location,
    required this.description,
    required this.status,
    required this.registrationDate,
    required this.isVerified,
    required this.rating,
    required this.totalJobs,
    required this.activeJobs,
    required this.totalHires,
    required this.foundedYear,
    required String headquarters,
    required this.employees,
    required List<String> benefits,
    required Map<String, String> socialLinks,
    required DateTime joinDate,
    required this.employeeCount,
  });
}

// =======================================================
// CONTROLLER (Data Logic)
// =======================================================

class TotalCompaniesController with ChangeNotifier {
  List<Company> allCompanies = [];
  Map<String, List<Company>> companiesByIndustry = {};

  TotalCompaniesController() {
    _generateMockData();
  }

  void _generateMockData() {
    final random = Random();
    final industries = [
      'Technology',
      'Design & Creative',
      'Fintech',
      'Consulting',
      'Healthcare',
      'Education',
    ];
    final sizes = [
      'Small (10-50 employees)',
      'Medium (100-500 employees)',
      'Large (1000+ employees)',
    ];
    final statuses = ['active', 'pending', 'suspended'];

    allCompanies = List.generate(50, (index) {
      final industry = industries[random.nextInt(industries.length)];
      final size = sizes[random.nextInt(sizes.length)];
      final status = statuses[random.nextInt(statuses.length)];
      final isVerified = status == 'active' ? random.nextBool() : false;
      final totalJobs = random.nextInt(30) + 5;
      final activeJobs = status == 'active' ? random.nextInt(totalJobs) : 0;
      final employeeCount = 50 + random.nextInt(9950);
      final rating = random.nextDouble() * 1.5 + 3.5;

      return Company(
        id: index + 1,
        name: '$industry Corp ${index + 1}',
        email: 'contact$index@corp.com',
        phone: '+1-555-${1000 + index}',
        website: 'https://corp$index.com',
        industry: industry,
        size: size,
        location: 'City ${random.nextInt(10)}',
        description: 'Leading company in the $industry sector.',
        status: status,
        registrationDate: DateTime.now().subtract(
          Duration(days: random.nextInt(700)),
        ),
        isVerified: isVerified,
        rating: double.parse(rating.toStringAsFixed(1)),
        totalJobs: totalJobs,
        activeJobs: activeJobs,
        totalHires: random.nextInt(200) + 10,
        foundedYear: 2000 + random.nextInt(20),
        headquarters: 'HQ ${random.nextInt(10)}',
        employees: size,
        benefits: ['WFO', 'Health', 'Bonus'],
        socialLinks: {},
        joinDate: DateTime.now().subtract(Duration(days: random.nextInt(90))),
        employeeCount: employeeCount,
      );
    });

    // Group by industry for the primary chart
    for (var company in allCompanies) {
      companiesByIndustry.putIfAbsent(company.industry, () => []).add(company);
    }
    notifyListeners();
  }
}

// =======================================================
// COMPANY REPORT SCREEN
// =======================================================

class TotalCompaniesScreen extends StatefulWidget {
  const TotalCompaniesScreen({super.key});

  @override
  _TotalCompaniesScreenState createState() => _TotalCompaniesScreenState();
}

class _TotalCompaniesScreenState extends State<TotalCompaniesScreen> {
  final List<String> bannerImages = [
    'https://picsum.photos/id/1022/800/300',
    'https://picsum.photos/id/1021/800/300',
    'https://picsum.photos/id/1022/800/300',
  ];
  int _currentBanner = 0;
  String? _selectedIndustry;
  String? _selectedSize;

  // Replicating the modified _gradientCard widget structure from TotalStudentsScreen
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
      create: (_) => TotalCompaniesController(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Total Companies'),
          leading: const BackButton(),
        ),
        body: Consumer<TotalCompaniesController>(
          builder: (context, controller, _) {
            final industryList = controller.companiesByIndustry.keys.toList();
            final sizeList = [
              'Small (10-50 employees)',
              'Medium (100-500 employees)',
              'Large (1000+ employees)',
            ];

            List<Company> filteredCompanies = controller.allCompanies;

            // Apply Filters
            if (_selectedIndustry != null && _selectedIndustry != 'All') {
              filteredCompanies =
                  filteredCompanies
                      .where((c) => c.industry == _selectedIndustry)
                      .toList();
            }
            if (_selectedSize != null) {
              filteredCompanies =
                  filteredCompanies
                      .where((c) => c.size == _selectedSize)
                      .toList();
            }
            int totalCompanies = 0;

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
                totalCompanies = studentCount;
                return Container(); // Placeholder return
              },
            );

            // Calculate KPIs
            final screenWidth = MediaQuery.of(context).size.width;

            final verifiedCompanies =
                filteredCompanies.where((c) => c.isVerified).length;
            final pendingCompanies =
                filteredCompanies.where((c) => c.status == 'pending').length;
            final totalActiveJobs = filteredCompanies
                .map((c) => c.activeJobs)
                .fold(0, (a, b) => a + b);
            final avgRating =
                totalCompanies == 0
                    ? 0.0
                    : filteredCompanies
                            .map((c) => c.rating)
                            .fold(0.0, (a, b) => a + b) /
                        totalCompanies;
            final avgEmployeeCount =
                totalCompanies == 0
                    ? 0
                    : filteredCompanies
                            .map((c) => c.employeeCount)
                            .fold(0, (a, b) => a + b) ~/
                        totalCompanies;

            // Dynamic Pie Chart Data Logic: Group by Industry or Size
            final Map<String, double> pieData = {};
            final pieTitle =
                (_selectedIndustry == null || _selectedIndustry == 'All')
                    ? 'Company Distribution by Industry'
                    : '$_selectedIndustry Companies by Size';

            if (_selectedIndustry == null || _selectedIndustry == 'All') {
              // Primary view: Group by Industry
              controller.companiesByIndustry.forEach((industry, list) {
                final sizeFilteredList =
                    list
                        .where(
                          (c) =>
                              _selectedSize == null || c.size == _selectedSize,
                        )
                        .toList();
                if (sizeFilteredList.isNotEmpty) {
                  pieData[industry] = sizeFilteredList.length.toDouble();
                }
              });
            } else {
              // Industry is selected, show distribution by Size
              for (var size in sizeList) {
                final count =
                    filteredCompanies.where((c) => c.size == size).length;
                if (count > 0) {
                  pieData[size.split(' ').first] = count.toDouble();
                }
              }
            }

            if (pieData.isEmpty) {
              pieData['No Data'] = 1.0;
            }

            // Calculate width for the KPI Cards (matching student screen logic)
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
                  // Banner Slider (Matching student screen layout)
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
                          value: _selectedIndustry,
                          hint: const Text('Select Industry'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Industries'),
                            ),
                            ...industryList.map(
                              (i) => DropdownMenuItem(value: i, child: Text(i)),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() {
                              _selectedIndustry = val;
                              if (val == null) _selectedSize = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButton<String>(
                          isExpanded: true,
                          value: _selectedSize,
                          hint: const Text('Select Company Size'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Sizes'),
                            ),
                            ...sizeList.map(
                              (size) => DropdownMenuItem(
                                value: size,
                                child: Text(
                                  size.split(' ').first,
                                ), // Show only 'Small', 'Medium', 'Large'
                              ),
                            ),
                          ],
                          onChanged:
                              (val) => setState(() => _selectedSize = val),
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
                      //   title: 'Total Companies',
                      //   value: totalCompanies.toString(),
                      //   icon: Icons.business,
                      //   backgroundColor: AppTheme.purple, // Purple
                      //   width: cardWidth,
                      // ),
                      StreamBuilder<QuerySnapshot>(
                        // Yahaan 'users' collection ko listen karein
                        stream:
                            FirebaseFirestore.instance
                                .collection('artifacts')
                                .doc(
                                  '1:289857891939:android:ff0fb5edc1b69c3e659256',
                                )
                                .collection('public')
                                .doc('data')
                                .collection('companies')
                                .snapshots(),
                        builder: (context, snapshot) {
                          // 'snapshot' variable ab in braces { } ke andar defined hai
                          final studentCount = snapshot.data?.size ?? 0;

                          // State 1: Jab data load ho raha hai
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return _gradientCard(
                              title: 'Total Companies',
                              value: studentCount.toString(),
                              icon: Icons.business,
                              backgroundColor: AppTheme.purple, // Purple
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
                            title: 'Total Companies',
                            value: studentCount.toString(),
                            icon: Icons.business,
                            backgroundColor: AppTheme.purple, // Purple
                            width: cardWidth,
                          );
                        },
                      ),

                      _gradientCard(
                        title: 'Verified Companies',
                        value: verifiedCompanies.toString(),
                        icon: Icons.verified,
                        backgroundColor: AppTheme.cyan, // Cyan
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Pending Approvals',
                        value: pendingCompanies.toString(),
                        icon: Icons.pending,
                        backgroundColor: AppTheme.orange, // Orange
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Total Active Jobs',
                        value: totalActiveJobs.toString(),
                        icon: Icons.work,
                        backgroundColor: AppTheme.blue, // Blue
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Avg. Rating',
                        value: avgRating.toStringAsFixed(2),
                        icon: Icons.star_rate,
                        backgroundColor: AppTheme.green, // Green
                        width: cardWidth,
                      ),
                      _gradientCard(
                        title: 'Avg. Employee Count',
                        value: avgEmployeeCount.toString(),
                        icon: Icons.people,
                        backgroundColor: AppTheme.brown, // Brown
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
