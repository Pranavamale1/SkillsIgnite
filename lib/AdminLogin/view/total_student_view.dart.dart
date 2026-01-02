// import 'package:flutter/material.dart';
// import 'package:pie_chart/pie_chart.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:provider/provider.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'dart:math';

// // Student model (Kept for completeness)
// class Student {
//   final String id;
//   final String name;
//   final int year;
//   final double cgpa;
//   final double attendance;
//   final bool active;
//   final DateTime enrollmentDate;
//   final String department; // Added department to the model for accurate filtering

//   Student({
//     required this.id,
//     required this.name,
//     required this.year,
//     required this.cgpa,
//     required this.attendance,
//     required this.active,
//     required this.enrollmentDate,
//     required this.department, // Required in constructor
//   });
// }

// // Controller with mock data generation and expansion state (Kept for completeness)
// class TotalStudentsController with ChangeNotifier {
//   Map<String, List<Student>> studentsByDept = {};
//   Map<String, bool> expandedDept = {};

//   TotalStudentsController() {
//     _generateMockData();
//   }

//   void _generateMockData() {
//     final random = Random();
//     final departments = ['CS', 'IT', 'EE', 'ME'];
//     for (var dept in departments) {
//       studentsByDept[dept] = List.generate(
//         random.nextInt(30) + 10,
//         (index) => Student(
//           id: '2023$dept${index.toString().padLeft(3, '0')}',
//           name: '$dept Student ${index + 1}',
//           year: random.nextInt(4) + 1,
//           cgpa: random.nextDouble() * 4 + 6,
//           attendance: random.nextDouble() * 30 + 65,
//           active: random.nextBool(),
//           enrollmentDate: DateTime.now().subtract(
//             Duration(days: random.nextInt(700)),
//           ),
//           department: dept, // Set department during mock data generation
//         ),
//       );
//       expandedDept[dept] = false;
//     }
//     notifyListeners();
//   }

//   void toggleDepartmentExpansion(String dept) {
//     expandedDept[dept] = !(expandedDept[dept] ?? false);
//     notifyListeners();
//   }
// }

// class TotalStudentsScreen extends StatefulWidget {
//   const TotalStudentsScreen({super.key});

//   @override
//   _TotalStudentsScreenState createState() => _TotalStudentsScreenState();
// }

// class _TotalStudentsScreenState extends State<TotalStudentsScreen> {
//   final List<String> bannerImages = [
//     'https://picsum.photos/id/1011/800/300',
//     'https://picsum.photos/id/1012/800/300',
//     'https://picsum.photos/id/1013/800/300',
//   ];
//   int _currentBanner = 0;
//   String? _selectedDepartment;
//   int? _selectedYear;

//   // 1. HELPER FUNCTION TO DARKEN A COLOR (Unused in final _gradientCard for text, but kept)
//   // ignore: unused_element
//   Color _getDarkerColor(Color color, [double factor = 0.2]) {
//     HSLColor hslColor = HSLColor.fromColor(color);
//     double newLightness = hslColor.lightness - factor;
//     if (newLightness < 0) newLightness = 0;
//     return hslColor.withLightness(newLightness).toColor();
//   }

//   // 2. MODIFIED _gradientCard WIDGET for Solid Dark Color and White Text
//   Widget _gradientCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required List<Color> colors,
//     double? width,
//   }) {
//     // We use the first color as the solid background color
//     final Color backgroundColor = colors.first;
//     const Color foregroundColor = Colors.white;
//     final Color fadedForegroundColor = foregroundColor.withOpacity(0.85);

//     return Container(
//       width: width ?? 150,
//       // --- CHANGE: Use solid color instead of gradient ---
//       decoration: BoxDecoration(
//         color: backgroundColor, // Use solid color
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           // Use the background color for the box shadow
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
//           // Icon uses faded white
//           Icon(icon, size: 28, color: fadedForegroundColor),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               // Value is white
//               color: foregroundColor,
//             ),
//           ),
//           const SizedBox(height: 4),
//           // Title uses faded white
//           Text(title, style: TextStyle(fontSize: 14, color: fadedForegroundColor)),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => TotalStudentsController(),
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Total Students'), leading: const BackButton()),
//         body: Consumer<TotalStudentsController>(
//           builder: (context, controller, _) {
//             final deptList = controller.studentsByDept.keys.toList();
//             final yearList = [1, 2, 3, 4];

//             List<Student> filteredStudents = [];
//             filteredStudents = controller.studentsByDept.values.expand((e) => e).toList();

//             if (_selectedDepartment != null && _selectedDepartment != 'All') {
//               filteredStudents = filteredStudents
//                   .where((s) => s.department == _selectedDepartment)
//                   .toList();
//             }
//             if (_selectedYear != null) {
//               filteredStudents = filteredStudents
//                   .where((s) => s.year == _selectedYear)
//                   .toList();
//             }

//             final Map<String, double> pieData = {};
//             // --- CHANGE 3: Dynamic Pie Chart Data Logic ---
//             // Group by Department if no department filter is selected, otherwise group by Year
//             if (_selectedDepartment == null || _selectedDepartment == 'All') {
//               controller.studentsByDept.forEach((dept, list) {
//                 final yearFilteredList = list
//                     .where(
//                       (s) => _selectedYear == null || s.year == _selectedYear,
//                     )
//                     .toList();
//                 if (yearFilteredList.isNotEmpty) {
//                   pieData[dept] = yearFilteredList.length.toDouble();
//                 }
//               });
//             } else {
//               // Department is selected, show distribution by Year
//               for (var year in yearList) {
//                 final count =
//                     filteredStudents.where((s) => s.year == year).length;
//                 if (count > 0) {
//                   pieData['Year $year'] = count.toDouble();
//                 }
//               }
//             }
//             // Fallback for no data
//             if (pieData.isEmpty) {
//               pieData['No Data'] = 1.0;
//             }
//             // --- End of Change 3 ---

//             final screenWidth = MediaQuery.of(context).size.width;
//             final totalStudents = filteredStudents.length;
//             final activeStudents =
//                 filteredStudents.where((s) => s.active).length;
//             final inactiveStudents = totalStudents - activeStudents;
//             final thisMonth = DateTime(
//               DateTime.now().year,
//               DateTime.now().month,
//             );
//             final newEnrollments = filteredStudents
//                 .where((s) => s.enrollmentDate.isAfter(thisMonth))
//                 .length;
//             final avgAttendance = totalStudents == 0
//                 ? 0.0
//                 : filteredStudents.map((s) => s.attendance).fold(0.0, (a, b) => a + b) / totalStudents;
//             final avgCgpa = totalStudents == 0
//                 ? 0.0
//                 : filteredStudents.map((s) => s.cgpa).fold(0.0, (a, b) => a + b) / totalStudents;

//             return SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // --- CHANGE 1: Banner Slider Moved UP ---
//                   // Banner Slider With Dots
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
//                           value: _selectedDepartment,
//                           hint: const Text('Select Department'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Departments'),
//                             ),
//                             ...deptList
//                                 .map(
//                                   (d) => DropdownMenuItem(
//                                     value: d,
//                                     child: Text(d),
//                                   ),
//                                 )
//                                 ,
//                           ],
//                           onChanged: (val) {
//                             setState(() {
//                               _selectedDepartment = val;
//                               if (val == null) _selectedYear = null;
//                             });
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: DropdownButton<int>(
//                           isExpanded: true,
//                           value: _selectedYear,
//                           hint: const Text('Select Year'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Years'),
//                             ),
//                             ...yearList
//                                 .map(
//                                   (year) => DropdownMenuItem(
//                                     value: year,
//                                     child: Text('Year $year'),
//                                   ),
//                                 )
//                                 ,
//                           ],
//                           onChanged:
//                               (val) => setState(() => _selectedYear = val),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   // --- End of Change 1 ---

//                   // Summary Cards - MODIFIED COLORS (Solid background, white text)
//                   Wrap(
//                     spacing: 12,
//                     runSpacing: 12,
//                     children: [
//                       _gradientCard(
//                         title: 'Total Students',
//                         value: totalStudents.toString(),
//                         icon: Icons.group,
//                         // Solid Purple
//                         colors: const [Color(0xFF8B5CF6)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Active Students',
//                         value: activeStudents.toString(),
//                         icon: Icons.check_circle,
//                         // Solid Cyan
//                         colors: const [Color(0xFF06B6D4)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Inactive Students',
//                         value: inactiveStudents.toString(),
//                         icon: Icons.pause_circle_filled,
//                         // Solid Orange
//                         colors: const [Color(0xFFF97316)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'New Enrollments',
//                         value: newEnrollments.toString(),
//                         icon: Icons.person_add,
//                         // Solid Blue
//                         colors: const [Color(0xFF3B82F6)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. Attendance',
//                         value: "${avgAttendance.toStringAsFixed(1)}%",
//                         icon: Icons.bar_chart,
//                         // Solid Green
//                         colors: const [Color(0xFF16A34A)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. CGPA',
//                         value: avgCgpa.toStringAsFixed(2),
//                         icon: Icons.school,
//                         // Solid Brown/Amber
//                         colors: const [Color(0xFFB45309)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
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
//                             _selectedDepartment == null || _selectedDepartment == 'All'
//                                 ? 'Students Distribution by Department'
//                                 : 'Students Distribution in $_selectedDepartment by Year',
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
//                             chartRadius:
//                                 MediaQuery.of(context).size.width / 2.2,
//                             chartType: ChartType.ring,
//                             ringStrokeWidth: 24,
//                             // Ensure color list is large enough for all potential dynamic keys (Departments/Years)
//                             colorList: [
//                               Colors.blue.shade700,
//                               Colors.green.shade700,
//                               Colors.orange.shade700,
//                               Colors.purple.shade700,
//                               Colors.red.shade700,
//                               Colors.teal.shade700,
//                               Colors.pink.shade700,
//                               Colors.brown.shade700,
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

// import 'package:flutter/material.dart';
// import 'package:pie_chart/pie_chart.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:provider/provider.dart';
// import 'package:smooth_page_indicator/smooth_page_indicator.dart';
// import 'dart:math';

// // Student model (Kept for completeness)
// class Student {
//   final String id;
//   final String name;
//   final int year;
//   final double cgpa;
//   final double attendance;
//   final bool active;
//   final DateTime enrollmentDate;
//   final String department; // Added department to the model for accurate filtering

//   Student({
//     required this.id,
//     required this.name,
//     required this.year,
//     required this.cgpa,
//     required this.attendance,
//     required this.active,
//     required this.enrollmentDate,
//     required this.department, // Required in constructor
//   });
// }

// // Controller with mock data generation and expansion state (Kept for completeness)
// class TotalStudentsController with ChangeNotifier {
//   Map<String, List<Student>> studentsByDept = {};
//   Map<String, bool> expandedDept = {};

//   TotalStudentsController() {
//     _generateMockData();
//   }

//   void _generateMockData() {
//     final random = Random();
//     final departments = ['CS', 'IT', 'EE', 'ME'];
//     for (var dept in departments) {
//       studentsByDept[dept] = List.generate(
//         random.nextInt(30) + 10,
//         (index) => Student(
//           id: '2023$dept${index.toString().padLeft(3, '0')}',
//           name: '$dept Student ${index + 1}',
//           year: random.nextInt(4) + 1,
//           cgpa: random.nextDouble() * 4 + 6,
//           attendance: random.nextDouble() * 30 + 65,
//           active: random.nextBool(),
//           enrollmentDate: DateTime.now().subtract(
//             Duration(days: random.nextInt(700)),
//           ),
//           department: dept, // Set department during mock data generation
//         ),
//       );
//       expandedDept[dept] = false;
//     }
//     notifyListeners();
//   }

//   void toggleDepartmentExpansion(String dept) {
//     expandedDept[dept] = !(expandedDept[dept] ?? false);
//     notifyListeners();
//   }
// }

// class TotalStudentsScreen extends StatefulWidget {
//   const TotalStudentsScreen({super.key});

//   @override
//   _TotalStudentsScreenState createState() => _TotalStudentsScreenState();
// }

// class _TotalStudentsScreenState extends State<TotalStudentsScreen> {
//   final List<String> bannerImages = [
//     'https://picsum.photos/id/1011/800/300',
//     'https://picsum.photos/id/1012/800/300',
//     'https://picsum.photos/id/1013/800/300',
//   ];
//   int _currentBanner = 0;
//   String? _selectedDepartment;
//   int? _selectedYear;

//   // 1. HELPER FUNCTION TO DARKEN A COLOR (Unused in final _gradientCard for text, but kept)
//   // ignore: unused_element
//   Color _getDarkerColor(Color color, [double factor = 0.2]) {
//     HSLColor hslColor = HSLColor.fromColor(color);
//     double newLightness = hslColor.lightness - factor;
//     if (newLightness < 0) newLightness = 0;
//     return hslColor.withLightness(newLightness).toColor();
//   }

//   // 2. MODIFIED _gradientCard WIDGET for Solid Dark Color and White Text
//   Widget _gradientCard({
//     required String title,
//     required String value,
//     required IconData icon,
//     required List<Color> colors,
//     double? width,
//   }) {
//     // We use the first color as the solid background color
//     final Color backgroundColor = colors.first;
//     const Color foregroundColor = Colors.white;
//     final Color fadedForegroundColor = foregroundColor.withOpacity(0.85);

//     return Container(
//       width: width ?? 150,
//       // --- CHANGE: Use solid color instead of gradient ---
//       decoration: BoxDecoration(
//         color: backgroundColor, // Use solid color
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           // Use the background color for the box shadow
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
//           // Icon uses faded white
//           Icon(icon, size: 28, color: fadedForegroundColor),
//           const SizedBox(height: 8),
//           Text(
//             value,
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//             style: const TextStyle(
//               fontSize: 24,
//               fontWeight: FontWeight.bold,
//               // Value is white
//               color: foregroundColor,
//             ),
//           ),
//           const SizedBox(height: 4),
//           // Title uses faded white
//           Text(title, style: TextStyle(fontSize: 14, color: fadedForegroundColor)),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => TotalStudentsController(),
//       child: Scaffold(
//         appBar: AppBar(title: const Text('Total Students'), leading: const BackButton()),
//         body: Consumer<TotalStudentsController>(
//           builder: (context, controller, _) {
//             final deptList = controller.studentsByDept.keys.toList();
//             final yearList = [1, 2, 3, 4];

//             List<Student> filteredStudents = [];
//             filteredStudents = controller.studentsByDept.values.expand((e) => e).toList();

//             if (_selectedDepartment != null && _selectedDepartment != 'All') {
//               filteredStudents = filteredStudents
//                   .where((s) => s.department == _selectedDepartment)
//                   .toList();
//             }
//             if (_selectedYear != null) {
//               filteredStudents = filteredStudents
//                   .where((s) => s.year == _selectedYear)
//                   .toList();
//             }

//             final Map<String, double> pieData = {};
//             // --- CHANGE 3: Dynamic Pie Chart Data Logic ---
//             // Group by Department if no department filter is selected, otherwise group by Year
//             if (_selectedDepartment == null || _selectedDepartment == 'All') {
//               controller.studentsByDept.forEach((dept, list) {
//                 final yearFilteredList = list
//                     .where(
//                       (s) => _selectedYear == null || s.year == _selectedYear,
//                     )
//                     .toList();
//                 if (yearFilteredList.isNotEmpty) {
//                   pieData[dept] = yearFilteredList.length.toDouble();
//                 }
//               });
//             } else {
//               // Department is selected, show distribution by Year
//               for (var year in yearList) {
//                 final count =
//                     filteredStudents.where((s) => s.year == year).length;
//                 if (count > 0) {
//                   pieData['Year $year'] = count.toDouble();
//                 }
//               }
//             }
//             // Fallback for no data
//             if (pieData.isEmpty) {
//               pieData['No Data'] = 1.0;
//             }
//             // --- End of Change 3 ---

//             final screenWidth = MediaQuery.of(context).size.width;
//             final totalStudents = filteredStudents.length;
//             final activeStudents =
//                 filteredStudents.where((s) => s.active).length;
//             final inactiveStudents = totalStudents - activeStudents;
//             final thisMonth = DateTime(
//               DateTime.now().year,
//               DateTime.now().month,
//             );
//             final newEnrollments = filteredStudents
//                 .where((s) => s.enrollmentDate.isAfter(thisMonth))
//                 .length;
//             final avgAttendance = totalStudents == 0
//                 ? 0.0
//                 : filteredStudents.map((s) => s.attendance).fold(0.0, (a, b) => a + b) / totalStudents;
//             final avgCgpa = totalStudents == 0
//                 ? 0.0
//                 : filteredStudents.map((s) => s.cgpa).fold(0.0, (a, b) => a + b) / totalStudents;

//             return SingleChildScrollView(
//               physics: const BouncingScrollPhysics(),
//               padding: const EdgeInsets.all(12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // --- CHANGE 1: Banner Slider Moved UP ---
//                   // Banner Slider With Dots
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
//                           value: _selectedDepartment,
//                           hint: const Text('Select Department'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Departments'),
//                             ),
//                             ...deptList
//                                 .map(
//                                   (d) => DropdownMenuItem(
//                                     value: d,
//                                     child: Text(d),
//                                   ),
//                                 )
//                                 ,
//                           ],
//                           onChanged: (val) {
//                             setState(() {
//                               _selectedDepartment = val;
//                               if (val == null) _selectedYear = null;
//                             });
//                           },
//                         ),
//                       ),
//                       const SizedBox(width: 10),
//                       Expanded(
//                         child: DropdownButton<int>(
//                           isExpanded: true,
//                           value: _selectedYear,
//                           hint: const Text('Select Year'),
//                           items: [
//                             const DropdownMenuItem(
//                               value: null,
//                               child: Text('All Years'),
//                             ),
//                             ...yearList
//                                 .map(
//                                   (year) => DropdownMenuItem(
//                                     value: year,
//                                     child: Text('Year $year'),
//                                   ),
//                                 )
//                                 ,
//                           ],
//                           onChanged:
//                               (val) => setState(() => _selectedYear = val),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 8),
//                   // --- End of Change 1 ---

//                   // Summary Cards - MODIFIED COLORS (Solid background, white text)
//                   Wrap(
//                     spacing: 12,
//                     runSpacing: 12,
//                     children: [
//                       _gradientCard(
//                         title: 'Total Students',
//                         value: totalStudents.toString(),
//                         icon: Icons.group,
//                         // Solid Purple
//                         colors: const [Color(0xFF8B5CF6)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Active Students',
//                         value: activeStudents.toString(),
//                         icon: Icons.check_circle,
//                         // Solid Cyan
//                         colors: const [Color(0xFF06B6D4)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Inactive Students',
//                         value: inactiveStudents.toString(),
//                         icon: Icons.pause_circle_filled,
//                         // Solid Orange
//                         colors: const [Color(0xFFF97316)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'New Enrollments',
//                         value: newEnrollments.toString(),
//                         icon: Icons.person_add,
//                         // Solid Blue
//                         colors: const [Color(0xFF3B82F6)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. Attendance',
//                         value: "${avgAttendance.toStringAsFixed(1)}%",
//                         icon: Icons.bar_chart,
//                         // Solid Green
//                         colors: const [Color(0xFF16A34A)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
//                       ),
//                       _gradientCard(
//                         title: 'Avg. CGPA',
//                         value: avgCgpa.toStringAsFixed(2),
//                         icon: Icons.school,
//                         // Solid Brown/Amber
//                         colors: const [Color(0xFFB45309)],
//                         width:
//                             (screenWidth - 48) / 3 < 140
//                                 ? screenWidth / 2 - 24
//                                 : (screenWidth - 48) / 3,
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
//                             _selectedDepartment == null || _selectedDepartment == 'All'
//                                 ? 'Students Distribution by Department'
//                                 : 'Students Distribution in $_selectedDepartment by Year',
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
//                             chartRadius:
//                                 MediaQuery.of(context).size.width / 2.2,
//                             chartType: ChartType.ring,
//                             ringStrokeWidth: 24,
//                             // Ensure color list is large enough for all potential dynamic keys (Departments/Years)
//                             colorList: [
//                               Colors.blue.shade700,
//                               Colors.green.shade700,
//                               Colors.orange.shade700,
//                               Colors.purple.shade700,
//                               Colors.red.shade700,
//                               Colors.teal.shade700,
//                               Colors.pink.shade700,
//                               Colors.brown.shade700,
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

// /********************************************** */

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'dart:math';

// Student model (Kept for completeness)
class Student {
  final String id;
  final String name;
  final int year;
  final double cgpa;
  final double attendance;
  final bool active;
  final DateTime enrollmentDate;
  final String
  department; // Added department to the model for accurate filtering

  Student({
    required this.id,
    required this.name,
    required this.year,
    required this.cgpa,
    required this.attendance,
    required this.active,
    required this.enrollmentDate,
    required this.department, // Required in constructor
  });
}

// Controller with mock data generation and expansion state (Kept for completeness)
class TotalStudentsController with ChangeNotifier {
  Map<String, List<Student>> studentsByDept = {};
  Map<String, bool> expandedDept = {};

  TotalStudentsController() {
    _generateMockData();
  }

  void _generateMockData() {
    final random = Random();
    final departments = ['CS', 'IT', 'EE', 'ME'];
    for (var dept in departments) {
      studentsByDept[dept] = List.generate(
        random.nextInt(30) + 10,
        (index) => Student(
          id: '2023$dept${index.toString().padLeft(3, '0')}',
          name: '$dept Student ${index + 1}',
          year: random.nextInt(4) + 1,
          cgpa: random.nextDouble() * 4 + 6,
          attendance: random.nextDouble() * 30 + 65,
          active: random.nextBool(),
          enrollmentDate: DateTime.now().subtract(
            Duration(days: random.nextInt(700)),
          ),
          department: dept, // Set department during mock data generation
        ),
      );
      expandedDept[dept] = false;
    }
    notifyListeners();
  }

  void toggleDepartmentExpansion(String dept) {
    expandedDept[dept] = !(expandedDept[dept] ?? false);
    notifyListeners();
  }
}

class TotalStudentsScreen extends StatefulWidget {
  const TotalStudentsScreen({super.key});

  @override
  _TotalStudentsScreenState createState() => _TotalStudentsScreenState();
}

class _TotalStudentsScreenState extends State<TotalStudentsScreen> {
  final List<String> bannerImages = [
    'https://picsum.photos/id/1011/800/300',
    'https://picsum.photos/id/1012/800/300',
    'https://picsum.photos/id/1013/800/300',
  ];
  int _currentBanner = 0;
  String? _selectedDepartment;
  int? _selectedYear;

  // 1. HELPER FUNCTION TO DARKEN A COLOR (Unused in final _gradientCard for text, but kept)
  // ignore: unused_element
  Color _getDarkerColor(Color color, [double factor = 0.2]) {
    HSLColor hslColor = HSLColor.fromColor(color);
    double newLightness = hslColor.lightness - factor;
    if (newLightness < 0) newLightness = 0;
    return hslColor.withLightness(newLightness).toColor();
  }

  // 2. MODIFIED _gradientCard WIDGET for Solid Dark Color and White Text
  Widget _gradientCard({
    required String title,
    required String value,
    required IconData icon,
    required List<Color> colors,
    double? width,
  }) {
    // We use the first color as the solid background color
    final Color backgroundColor = colors.first;
    const Color foregroundColor = Colors.white;
    final Color fadedForegroundColor = foregroundColor.withOpacity(0.85);

    return Container(
      width: width ?? 150,
      // --- CHANGE: Use solid color instead of gradient ---
      decoration: BoxDecoration(
        color: backgroundColor, // Use solid color
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          // Use the background color for the box shadow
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
          // Icon uses faded white
          Icon(icon, size: 28, color: fadedForegroundColor),
          const SizedBox(height: 8),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              // Value is white
              color: foregroundColor,
            ),
          ),
          const SizedBox(height: 4),
          // Title uses faded white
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
      create: (_) => TotalStudentsController(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Total Students'),
          leading: const BackButton(),
        ),
        body: Consumer<TotalStudentsController>(
          builder: (context, controller, _) {
            final deptList = controller.studentsByDept.keys.toList();
            final yearList = [1, 2, 3, 4];

            List<Student> filteredStudents = [];
            filteredStudents =
                controller.studentsByDept.values.expand((e) => e).toList();

            if (_selectedDepartment != null && _selectedDepartment != 'All') {
              filteredStudents =
                  filteredStudents
                      .where((s) => s.department == _selectedDepartment)
                      .toList();
            }
            if (_selectedYear != null) {
              filteredStudents =
                  filteredStudents
                      .where((s) => s.year == _selectedYear)
                      .toList();
            }

            final Map<String, double> pieData = {};
            // --- CHANGE 3: Dynamic Pie Chart Data Logic ---
            // Group by Department if no department filter is selected, otherwise group by Year
            if (_selectedDepartment == null || _selectedDepartment == 'All') {
              controller.studentsByDept.forEach((dept, list) {
                final yearFilteredList =
                    list
                        .where(
                          (s) =>
                              _selectedYear == null || s.year == _selectedYear,
                        )
                        .toList();
                if (yearFilteredList.isNotEmpty) {
                  pieData[dept] = yearFilteredList.length.toDouble();
                }
              });
            } else {
              // Department is selected, show distribution by Year
              for (var year in yearList) {
                final count =
                    filteredStudents.where((s) => s.year == year).length;
                if (count > 0) {
                  pieData['Year $year'] = count.toDouble();
                }
              }
            }
            // Fallback for no data
            if (pieData.isEmpty) {
              pieData['No Data'] = 1.0;
            }
            // --- End of Change 3 ---

            final screenWidth = MediaQuery.of(context).size.width;
            final totalStudents = filteredStudents.length;
            final activeStudents =
                filteredStudents.where((s) => s.active).length;
            final inactiveStudents = totalStudents - activeStudents;
            final thisMonth = DateTime(
              DateTime.now().year,
              DateTime.now().month,
            );
            final newEnrollments =
                filteredStudents
                    .where((s) => s.enrollmentDate.isAfter(thisMonth))
                    .length;
            final avgAttendance =
                totalStudents == 0
                    ? 0.0
                    : filteredStudents
                            .map((s) => s.attendance)
                            .fold(0.0, (a, b) => a + b) /
                        totalStudents;
            final avgCgpa =
                totalStudents == 0
                    ? 0.0
                    : filteredStudents
                            .map((s) => s.cgpa)
                            .fold(0.0, (a, b) => a + b) /
                        totalStudents;

            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- CHANGE 1: Banner Slider Moved UP ---
                  // Banner Slider With Dots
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
                          value: _selectedDepartment,
                          hint: const Text('Select Department'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Departments'),
                            ),
                            ...deptList.map(
                              (d) => DropdownMenuItem(value: d, child: Text(d)),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() {
                              _selectedDepartment = val;
                              if (val == null) _selectedYear = null;
                            });
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButton<int>(
                          isExpanded: true,
                          value: _selectedYear,
                          hint: const Text('Select Year'),
                          items: [
                            const DropdownMenuItem(
                              value: null,
                              child: Text('All Years'),
                            ),
                            ...yearList.map(
                              (year) => DropdownMenuItem(
                                value: year,
                                child: Text('Year $year'),
                              ),
                            ),
                          ],
                          onChanged:
                              (val) => setState(() => _selectedYear = val),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  // --- End of Change 1 ---

                  // Summary Cards - MODIFIED COLORS (Solid background, white text)
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      StreamBuilder<QuerySnapshot>(
                        // Yahaan 'users' collection ko listen karein
                        stream:
                            FirebaseFirestore.instance
                                .collection('users')
                                .snapshots(),
                        builder: (context, snapshot) {
                          // 'snapshot' variable ab in braces { } ke andar defined hai
                          final studentCount = snapshot.data?.size ?? 0;
                          // State 1: Jab data load ho raha hai
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return _gradientCard(
                              title: 'Total Students',
                              value: studentCount.toString(),
                              icon: Icons.group,
                              // Solid Purple
                              colors: const [Color(0xFF8B5CF6)],
                              width:
                                  (screenWidth - 48) / 3 < 140
                                      ? screenWidth / 2 - 24
                                      : (screenWidth - 48) / 3,
                            );
                          }

                          // State 2: Agar koi error aa jaye
                          if (snapshot.hasError) {
                            return _gradientCard(
                              title: 'Total Students',
                              value: studentCount.toString(),
                              icon: Icons.group,
                              // Solid Purple
                              colors: const [Color(0xFF8B5CF6)],
                              width:
                                  (screenWidth - 48) / 3 < 140
                                      ? screenWidth / 2 - 24
                                      : (screenWidth - 48) / 3,
                            );
                          }

                          //                           // State 3: Jab data successfully aa jaye
                          //                           // Hum 'snapshot' ko yahin andar istemaal kar rahe hain
                          //final studentCount = snapshot.data?.size ?? 0;

                          return _gradientCard(
                            title: 'Total Students',
                            value: studentCount.toString(),
                            icon: Icons.group,
                            // Solid Purple
                            colors: const [Color(0xFF8B5CF6)],
                            width:
                                (screenWidth - 48) / 3 < 140
                                    ? screenWidth / 2 - 24
                                    : (screenWidth - 48) / 3,
                          );
                        },
                      ),

                      _gradientCard(
                        title: 'Active Students',
                        value: '4',
                        icon: Icons.check_circle,
                        // Solid Cyan
                        colors: const [Color(0xFF06B6D4)],
                        width:
                            (screenWidth - 48) / 3 < 140
                                ? screenWidth / 2 - 24
                                : (screenWidth - 48) / 3,
                      ),
                      _gradientCard(
                        title: 'Inactive Students',
                        value: '1',
                        icon: Icons.pause_circle_filled,
                        // Solid Orange
                        colors: const [Color(0xFFF97316)],
                        width:
                            (screenWidth - 48) / 3 < 140
                                ? screenWidth / 2 - 24
                                : (screenWidth - 48) / 3,
                      ),
                      _gradientCard(
                        title: 'New Enrollments',
                        value: newEnrollments.toString(),
                        icon: Icons.person_add,
                        // Solid Blue
                        colors: const [Color(0xFF3B82F6)],
                        width:
                            (screenWidth - 48) / 3 < 140
                                ? screenWidth / 2 - 24
                                : (screenWidth - 48) / 3,
                      ),
                      _gradientCard(
                        title: 'Avg. Attendance',
                        value: "${avgAttendance.toStringAsFixed(1)}%",
                        icon: Icons.bar_chart,
                        // Solid Green
                        colors: const [Color(0xFF16A34A)],
                        width:
                            (screenWidth - 48) / 3 < 140
                                ? screenWidth / 2 - 24
                                : (screenWidth - 48) / 3,
                      ),
                      _gradientCard(
                        title: 'Avg. CGPA',
                        value: avgCgpa.toStringAsFixed(2),
                        icon: Icons.school,
                        // Solid Brown/Amber
                        colors: const [Color(0xFFB45309)],
                        width:
                            (screenWidth - 48) / 3 < 140
                                ? screenWidth / 2 - 24
                                : (screenWidth - 48) / 3,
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
                            _selectedDepartment == null ||
                                    _selectedDepartment == 'All'
                                ? 'Students Distribution by Department'
                                : 'Students Distribution in $_selectedDepartment by Year',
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
                            // Ensure color list is large enough for all potential dynamic keys (Departments/Years)
                            colorList: [
                              Colors.blue.shade700,
                              Colors.green.shade700,
                              Colors.orange.shade700,
                              Colors.purple.shade700,
                              Colors.red.shade700,
                              Colors.teal.shade700,
                              Colors.pink.shade700,
                              Colors.brown.shade700,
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
