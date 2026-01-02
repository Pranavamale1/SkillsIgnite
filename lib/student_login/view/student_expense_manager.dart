// import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';
// // import 'package:path/path.dart';
// import 'package:path/path.dart' as p;
// // import 'package:path/path.dart' hide Context;
// import 'package:path_provider/path_provider.dart';
// import 'dart:io';
// import 'package:intl/intl.dart';
// import 'package:fl_chart/fl_chart.dart';

// // ----------------------
// // Main App Entry
// // ----------------------
// // void main() {
// //   runApp(const StudentExpenseApp());
// // }

// class StudentExpenseApp extends StatelessWidget {
//   const StudentExpenseApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Student Expense Tracker',
//       theme: ThemeData(
//         primaryColor: const Color(0xFF0D47A1), // Dark blue
//         scaffoldBackgroundColor: const Color(0xFFE3F2FD), // Bluish-white
//         appBarTheme: const AppBarTheme(
//           backgroundColor: Color(0xFF0D47A1), // Dark blue-black
//           foregroundColor: Colors.white,
//           elevation: 2,
//         ),
//         cardTheme: CardThemeData(
//           elevation: 1,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12),
//           ),
//         ),
//         floatingActionButtonTheme: const FloatingActionButtonThemeData(
//           backgroundColor: Color(0xFF1565C0), // Lighter blue
//           foregroundColor: Colors.white,
//         ),
//         textTheme: const TextTheme(
//           titleLarge: TextStyle(
//             fontWeight: FontWeight.bold,
//             color: Colors.black87,
//           ),
//           bodyMedium: TextStyle(color: Colors.black54),
//         ),
//         inputDecorationTheme: InputDecorationTheme(
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(8),
//             borderSide: BorderSide.none,
//           ),
//           filled: true,
//           fillColor: Colors.white70,
//         ),
//         segmentedButtonTheme: SegmentedButtonThemeData(
//           style: ButtonStyle(
//             backgroundColor: MaterialStateProperty.resolveWith<Color?>((
//               Set<MaterialState> states,
//             ) {
//               if (states.contains(MaterialState.selected)) {
//                 return Colors.blue[800];
//               }
//               return Colors.white;
//             }),
//             foregroundColor: MaterialStateProperty.resolveWith<Color?>((
//               Set<MaterialState> states,
//             ) {
//               if (states.contains(MaterialState.selected)) {
//                 return Colors.white;
//               }
//               return Colors.blue[800];
//             }),
//           ),
//         ),
//       ),
//       home: const ExpensesScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// // ----------------------
// // Constants for Categories
// // ----------------------
// // Moved categories to a global constant to share between form and budget screen
// const List<String> kStudentCategories = [
//   'Food',
//   'Transport',
//   'Supplies',
//   'Fees',
//   'Hostel/Rent',
//   'Fun',
//   'Other',
// ];

// // ----------------------
// // Models
// // ----------------------
// class Expense {
//   int? id;
//   String tag;
//   String category;
//   double amount;
//   DateTime date;
//   String notes;
//   bool isIncome;

//   Expense({
//     this.id,
//     required this.tag,
//     required this.category,
//     required this.amount,
//     required this.date,
//     this.notes = '',
//     this.isIncome = false,
//   });

//   Map<String, dynamic> toMap() => {
//     'id': id,
//     'tag': tag,
//     'category': category,
//     'amount': amount,
//     'date': date.toIso8601String(),
//     'notes': notes,
//     'isIncome': isIncome ? 1 : 0,
//   };

//   factory Expense.fromMap(Map<String, dynamic> m) => Expense(
//     id: m['id'] as int?,
//     tag: m['tag'] as String,
//     category: m['category'] as String,
//     amount: (m['amount'] as num).toDouble(),
//     date: DateTime.parse(m['date'] as String),
//     notes: m['notes'] as String? ?? '',
//     isIncome: (m['isIncome'] as int) == 1,
//   );
// }

// // *NEW MODEL for Budget Summary*
// class BudgetSummary {
//   final String category;
//   final double budgetAmount;
//   final double spentAmount;

//   BudgetSummary({
//     required this.category,
//     required this.budgetAmount,
//     this.spentAmount = 0.0,
//   });
// }

// // ----------------------
// // Database Helper (Upgraded for Budgets)
// // ----------------------
// class ExpenseDatabase {
//   static final ExpenseDatabase _instance = ExpenseDatabase._internal();
//   factory ExpenseDatabase() => _instance;
//   ExpenseDatabase._internal();

//   Database? _db;

//   Future<Database> get db async {
//     if (_db != null) return _db!;
//     _db = await _initDB();
//     return _db!;
//   }

//   Future<Database> _initDB() async {
//     final directory = await getApplicationDocumentsDirectory();
//     final path = p.join(directory.path, 'student_expenses_v3.db');

//     return openDatabase(
//       path,
//       version: 2, // *Bumped version for schema change*
//       onCreate: (db, version) async {
//         await _createV1(db);
//         await _createV2(db);
//       },
//       onUpgrade: (db, oldVersion, newVersion) async {
//         if (oldVersion < 2) {
//           await _createV2(db);
//         }
//       },
//     );
//   }

//   Future<void> _createV1(Database db) async {
//     await db.execute('''
//       CREATE TABLE expenses (
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         tag TEXT,
//         category TEXT,
//         amount REAL,
//         date TEXT,
//         notes TEXT,
//         isIncome INTEGER
//       )
//     ''');
//   }

//   Future<void> _createV2(Database db) async {
//     // *NEW TABLE for v3.0*
//     await db.execute('''
//       CREATE TABLE budgets (
//         id INTEGER PRIMARY KEY AUTOINCREMENT,
//         category TEXT UNIQUE,
//         amount REAL
//       )
//     ''');
//   }

//   // --- Helper to build dynamic WHERE clauses ---
//   Map<String, dynamic> _buildWhereClause({
//     String? tag,
//     DateTimeRange? dateRange,
//     bool? isIncome,
//   }) {
//     final List<String> whereClauses = [];
//     final List<dynamic> whereArgs = [];

//     if (tag != null) {
//       whereClauses.add('tag = ?');
//       whereArgs.add(tag);
//     }
//     if (isIncome != null) {
//       whereClauses.add('isIncome = ?');
//       whereArgs.add(isIncome ? 1 : 0);
//     }
//     if (dateRange != null) {
//       whereClauses.add('date(date) BETWEEN ? AND ?');
//       whereArgs.add(DateFormat('yyyy-MM-dd').format(dateRange.start));
//       whereArgs.add(DateFormat('yyyy-MM-dd').format(dateRange.end));
//     }

//     String whereString =
//         whereClauses.isEmpty ? '' : 'WHERE ${whereClauses.join(' AND ')}';
//     return {'where': whereString, 'args': whereArgs};
//   }

//   // --- Expense Methods ---
//   Future<int> insertExpense(Expense e) async {
//     final database = await db;
//     return await database.insert('expenses', e.toMap());
//   }

//   Future<int> updateExpense(Expense e) async {
//     final database = await db;
//     return await database.update(
//       'expenses',
//       e.toMap(),
//       where: 'id = ?',
//       whereArgs: [e.id],
//     );
//   }

//   Future<int> deleteExpense(int id) async {
//     final database = await db;
//     return await database.delete('expenses', where: 'id = ?', whereArgs: [id]);
//   }

//   Future<List<Expense>> getAllExpenses({
//     String? tag,
//     DateTimeRange? dateRange,
//   }) async {
//     final database = await db;
//     final query = _buildWhereClause(tag: tag, dateRange: dateRange);

//     final rows = await database.query(
//       'expenses',
//       where: query['where'] as String,
//       whereArgs: query['args'] as List,
//       orderBy: 'date DESC',
//     );
//     return rows.map((r) => Expense.fromMap(r)).toList();
//   }

//   Future<List<String>> getAllTags() async {
//     final database = await db;
//     final rows = await database.rawQuery('SELECT DISTINCT tag FROM expenses');
//     return rows.map((r) => r['tag'] as String).toList();
//   }

//   Future<Map<String, double>> getCategoryTotals({
//     String? tag,
//     DateTimeRange? dateRange,
//   }) async {
//     final database = await db;
//     final query = _buildWhereClause(
//       tag: tag,
//       dateRange: dateRange,
//       isIncome: false,
//     );

//     final rows = await database.rawQuery('''
//       SELECT category, SUM(amount) as total
//       FROM expenses
//       ${query['where']}
//       GROUP BY category
//     ''', query['args'] as List);

//     final result = <String, double>{};
//     for (final r in rows) {
//       result[r['category'] as String] = (r['total'] as num).toDouble();
//     }
//     return result;
//   }

//   Future<double> getTotalExpense({
//     String? tag,
//     DateTimeRange? dateRange,
//   }) async {
//     final database = await db;
//     final query = _buildWhereClause(
//       tag: tag,
//       dateRange: dateRange,
//       isIncome: false,
//     );
//     final rows = await database.rawQuery(
//       'SELECT SUM(amount) as total FROM expenses ${query['where']}',
//       query['args'] as List,
//     );
//     final v = rows.first['total'];
//     return v == null ? 0.0 : (v as num).toDouble();
//   }

//   Future<double> getTotalIncome({String? tag, DateTimeRange? dateRange}) async {
//     final database = await db;
//     final query = _buildWhereClause(
//       tag: tag,
//       dateRange: dateRange,
//       isIncome: true,
//     );
//     final rows = await database.rawQuery(
//       'SELECT SUM(amount) as total FROM expenses ${query['where']}',
//       query['args'] as List,
//     );
//     final v = rows.first['total'];
//     return v == null ? 0.0 : (v as num).toDouble();
//   }

//   Future<Map<String, double>> getChartSpendingData({
//     required DateTimeRange dateRange,
//     required bool byMonth,
//   }) async {
//     final database = await db;
//     final String dateFormat = byMonth ? '%Y-%m' : '%Y-%m-%d';

//     final rows = await database.rawQuery(
//       '''
//       SELECT
//         strftime('$dateFormat', date) as period,
//         SUM(amount) as total
//       FROM expenses
//       WHERE isIncome = 0 AND date(date) BETWEEN ? AND ?
//       GROUP BY period
//       ORDER BY period ASC
//     ''',
//       [
//         DateFormat('yyyy-MM-dd').format(dateRange.start),
//         DateFormat('yyyy-MM-dd').format(dateRange.end),
//       ],
//     );

//     return Map.fromEntries(
//       rows.map(
//         (r) => MapEntry(r['period'] as String, (r['total'] as num).toDouble()),
//       ),
//     );
//   }

//   // --- *NEW Budget Methods* ---

//   /// Inserts or updates a budget for a specific category
//   Future<void> upsertBudget(String category, double amount) async {
//     final database = await db;
//     await database.insert('budgets', {
//       'category': category,
//       'amount': amount,
//     }, conflictAlgorithm: ConflictAlgorithm.replace);
//   }

//   /// Gets all set budgets as a simple map
//   Future<Map<String, double>> getAllBudgets() async {
//     final database = await db;
//     final rows = await database.query('budgets');
//     return Map.fromEntries(
//       rows.map(
//         (r) =>
//             MapEntry(r['category'] as String, (r['amount'] as num).toDouble()),
//       ),
//     );
//   }

//   /// *NEW: Complex query to get budget summary*
//   /// This query joins budgets with expenses to get a full summary
//   Future<List<BudgetSummary>> getBudgetSummary(DateTimeRange monthRange) async {
//     final database = await db;
//     final startDate = DateFormat('yyyy-MM-dd').format(monthRange.start);
//     final endDate = DateFormat('yyyy-MM-dd').format(monthRange.end);

//     final rows = await database.rawQuery(
//       '''
//       SELECT
//         b.category,
//         b.amount,
//         COALESCE(SUM(e.amount), 0) as spent
//       FROM budgets b
//       LEFT JOIN expenses e ON e.category = b.category
//         AND e.isIncome = 0
//         AND date(e.date) BETWEEN ? AND ?
//       GROUP BY b.category, b.amount
//       ORDER BY b.category
//     ''',
//       [startDate, endDate],
//     );

//     return rows
//         .map(
//           (r) => BudgetSummary(
//             category: r['category'] as String,
//             budgetAmount: (r['amount'] as num).toDouble(),
//             spentAmount: (r['spent'] as num).toDouble(),
//           ),
//         )
//         .toList();
//   }
// }

// // ----------------------
// // Main Expenses Screen
// // ----------------------
// enum DateFilterType { All, Today, Week, Month, Year }

// class ExpensesScreen extends StatefulWidget {
//   const ExpensesScreen({super.key});
//   @override
//   State<ExpensesScreen> createState() => _ExpensesScreenState();
// }

// class _ExpensesScreenState extends State<ExpensesScreen> {
//   final db = ExpenseDatabase();
//   String? _selectedTag;
//   DateFilterType _dateFilter = DateFilterType.All;
//   UniqueKey _summaryKey = UniqueKey();
//   UniqueKey _pieChartKey = UniqueKey();
//   UniqueKey _barChartKey = UniqueKey();
//   UniqueKey _listKey = UniqueKey();
//   UniqueKey _tagsKey = UniqueKey();
//   UniqueKey _budgetKey = UniqueKey(); // *NEW Key for budget section*

//   Future<void> _refreshData() async {
//     setState(() {
//       _summaryKey = UniqueKey();
//       _pieChartKey = UniqueKey();
//       _barChartKey = UniqueKey();
//       _listKey = UniqueKey();
//       _budgetKey = UniqueKey(); // *Refresh budget section too*
//     });
//   }

//   Future<void> _refreshTags() async {
//     final tags = await db.getAllTags();
//     if (_selectedTag != null && !tags.contains(_selectedTag)) {
//       _selectedTag = null;
//     }
//     setState(() {
//       _tagsKey = UniqueKey();
//     });
//     _refreshData();
//   }

//   DateTimeRange? _getDateRange() {
//     final now = DateTime.now();
//     final today = DateTime(now.year, now.month, now.day);
//     switch (_dateFilter) {
//       case DateFilterType.All:
//         return null;
//       case DateFilterType.Today:
//         return DateTimeRange(start: today, end: today);
//       case DateFilterType.Week:
//         final startOfWeek = today.subtract(Duration(days: now.weekday - 1));
//         final endOfWeek = startOfWeek.add(const Duration(days: 6));
//         return DateTimeRange(start: startOfWeek, end: endOfWeek);
//       case DateFilterType.Month:
//         return _getThisMonthRange(); // Use helper
//       case DateFilterType.Year:
//         final startOfYear = DateTime(now.year, 1, 1);
//         final endOfYear = DateTime(now.year, 12, 31);
//         return DateTimeRange(start: startOfYear, end: endOfYear);
//     }
//   }

//   // *NEW: Helper for This Month's range*
//   DateTimeRange _getThisMonthRange() {
//     final now = DateTime.now();
//     final startOfMonth = DateTime(now.year, now.month, 1);
//     final endOfMonth = DateTime(now.year, now.month + 1, 0);
//     return DateTimeRange(start: startOfMonth, end: endOfMonth);
//   }

//   Future<void> _openAddSheet(BuildContext context, [Expense? existing]) async {
//     final result = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder:
//           (ctx) => Container(
//             decoration: const BoxDecoration(
//               color: Color(0xFFE3F2FD),
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(ctx).viewInsets.bottom,
//             ),
//             child: ExpenseForm(expense: existing),
//           ),
//     );
//     if (result == true && mounted) _refreshTags();
//   }

//   // *NEW: Function to open Budget sheet*
//   Future<void> _openBudgetSheet(BuildContext context) async {
//     final result = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder:
//           (ctx) => Container(
//             decoration: const BoxDecoration(
//               color: Color(0xFFE3F2FD),
//               borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//             ),
//             padding: EdgeInsets.only(
//               bottom: MediaQuery.of(ctx).viewInsets.bottom,
//             ),
//             child: const ManageBudgetsSheet(),
//           ),
//     );
//     if (result == true && mounted) _refreshData(); // Refresh data
//   }

//   // --- Building Widgets ---

//   Widget _buildSummary() {
//     return FutureBuilder<Map<String, dynamic>>(
//       key: _summaryKey,
//       future: () async {
//         final range = _getDateRange();
//         final exp = await db.getTotalExpense(
//           tag: _selectedTag,
//           dateRange: range,
//         );
//         final inc = await db.getTotalIncome(
//           tag: _selectedTag,
//           dateRange: range,
//         );
//         return {'expense': exp, 'income': inc};
//       }(),
//       builder: (context, snap) {
//         if (!snap.hasData) {
//           return const SizedBox(
//             height: 80,
//             child: Center(child: CircularProgressIndicator()),
//           );
//         }
//         final e = snap.data!['expense'] as double;
//         final i = snap.data!['income'] as double;
//         final profit = i - e;
//         return Card(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 _summaryBox('Expense', e, Colors.red[700]!),
//                 _summaryBox('Income', i, Colors.green[700]!),
//                 _summaryBox(
//                   'Net',
//                   profit,
//                   profit >= 0 ? Colors.green[700]! : Colors.red[700]!,
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }

//   Widget _summaryBox(String title, double val, Color color) => Column(
//     children: [
//       Text(title, style: const TextStyle(fontSize: 14, color: Colors.black54)),
//       const SizedBox(height: 4),
//       Text(
//         '₹${val.toStringAsFixed(2)}',
//         style: TextStyle(
//           color: color,
//           fontWeight: FontWeight.bold,
//           fontSize: 16,
//         ),
//       ),
//     ],
//   );

//   // *NEW: Budget Section Widget*
//   Widget _buildBudgetSection() {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Padding(
//           padding: EdgeInsets.symmetric(horizontal: 8.0),
//           child: Text(
//             "This Month's Budgets",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//         ),
//         const SizedBox(height: 8),
//         FutureBuilder<List<BudgetSummary>>(
//           key: _budgetKey,
//           future: db.getBudgetSummary(_getThisMonthRange()),
//           builder: (context, snap) {
//             if (!snap.hasData) {
//               return const Center(child: CircularProgressIndicator());
//             }
//             final summaries = snap.data!;
//             if (summaries.isEmpty) {
//               return Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Center(
//                     child: Text(
//                       "No budgets set. Tap the 🛡 icon in the app bar.",
//                     ),
//                   ),
//                 ),
//               );
//             }

//             return Card(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Column(
//                   children: summaries.map((s) => _buildBudgetItem(s)).toList(),
//                 ),
//               ),
//             );
//           },
//         ),
//       ],
//     );
//   }

//   Widget _buildBudgetItem(BudgetSummary summary) {
//     final double percent = (summary.spentAmount / summary.budgetAmount).clamp(
//       0.0,
//       1.0,
//     );
//     final bool isOverBudget = summary.spentAmount > summary.budgetAmount;
//     final Color progressColor = isOverBudget ? Colors.red : Colors.blue;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12.0),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Text(
//                 summary.category,
//                 style: const TextStyle(fontWeight: FontWeight.bold),
//               ),
//               Text(
//                 '₹${summary.spentAmount.toStringAsFixed(0)} / ₹${summary.budgetAmount.toStringAsFixed(0)}',
//                 style: TextStyle(
//                   color: isOverBudget ? Colors.red : Colors.black54,
//                   fontWeight:
//                       isOverBudget ? FontWeight.bold : FontWeight.normal,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(10),
//             child: LinearProgressIndicator(
//               value: percent.isNaN ? 0.0 : percent,
//               minHeight: 10,
//               backgroundColor: Colors.grey[200],
//               valueColor: AlwaysStoppedAnimation<Color>(progressColor),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildPieChart() {
//     return FutureBuilder<Map<String, double>>(
//       key: _pieChartKey,
//       future: db.getCategoryTotals(
//         tag: _selectedTag,
//         dateRange: _getDateRange(),
//       ),
//       builder: (context, snap) {
//         if (!snap.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         final data = snap.data!;
//         if (data.isEmpty) {
//           return const Center(child: Text('No expense data for pie chart.'));
//         }
//         final total = data.values.fold<double>(0, (a, b) => a + b);
//         final colors = [
//           Colors.blue[400],
//           Colors.orange[400],
//           Colors.green[400],
//           Colors.purple[400],
//           Colors.cyan[400],
//           Colors.red[400],
//         ];
//         int i = 0;
//         final sections =
//             data.entries.map((e) {
//               final pct = total == 0 ? 0 : (e.value / total) * 100;
//               final color = colors[i++ % colors.length];
//               return PieChartSectionData(
//                 color: color,
//                 value: e.value,
//                 title: '${pct.toStringAsFixed(0)}%',
//                 radius: 50,
//                 titleStyle: const TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                   fontSize: 12,
//                 ),
//               );
//             }).toList();

//         return PieChart(
//           PieChartData(
//             sections: sections,
//             centerSpaceRadius: 32,
//             borderData: FlBorderData(show: false),
//             sectionsSpace: 2,
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildBarChart() {
//     final now = DateTime.now();
//     bool byMonth = (_dateFilter == DateFilterType.Year);
//     DateTimeRange range;

//     if (_dateFilter == DateFilterType.All ||
//         _dateFilter == DateFilterType.Today) {
//       range = DateTimeRange(
//         start: now.subtract(const Duration(days: 6)),
//         end: now,
//       );
//       byMonth = false;
//     } else {
//       range = _getDateRange()!;
//     }

//     return FutureBuilder<Map<String, double>>(
//       key: _barChartKey,
//       future: db.getChartSpendingData(dateRange: range, byMonth: byMonth),
//       builder: (context, snap) {
//         if (!snap.hasData) {
//           return const Center(child: CircularProgressIndicator());
//         }
//         if (snap.data == null || snap.data!.isEmpty) {
//           return const Center(child: Text('No spending data for bar chart.'));
//         }

//         final data = snap.data!;
//         final List<BarChartGroupData> barGroups = [];
//         double maxY = 0.0;

//         if (byMonth) {
//           for (int i = 1; i <= 12; i++) {
//             final key = "${now.year}-${i.toString().padLeft(2, '0')}";
//             final value = data[key] ?? 0.0;
//             if (value > maxY) maxY = value;
//             barGroups.add(
//               BarChartGroupData(
//                 x: i,
//                 barRods: [
//                   BarChartRodData(
//                     toY: value,
//                     color: Colors.blue[700],
//                     width: 16,
//                   ),
//                 ],
//               ),
//             );
//           }
//         } else {
//           int days = range.duration.inDays;
//           for (int i = 0; i <= days; i++) {
//             final date = range.start.add(Duration(days: i));
//             final key = DateFormat('yyyy-MM-dd').format(date);
//             final value = data[key] ?? 0.0;
//             if (value > maxY) maxY = value;
//             barGroups.add(
//               BarChartGroupData(
//                 x: i,
//                 barRods: [
//                   BarChartRodData(
//                     toY: value,
//                     color: Colors.blue[700],
//                     width: 10,
//                   ),
//                 ],
//               ),
//             );
//           }
//         }

//         if (maxY == 0) maxY = 50;

//         return BarChart(
//           BarChartData(
//             maxY: maxY * 1.2,
//             barGroups: barGroups,
//             borderData: FlBorderData(show: false),
//             gridData: FlGridData(show: false),
//             titlesData: FlTitlesData(
//               leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//               rightTitles: AxisTitles(
//                 sideTitles: SideTitles(showTitles: false),
//               ),
//               topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//               bottomTitles: AxisTitles(
//                 sideTitles: SideTitles(
//                   showTitles: true,
//                   reservedSize: 30,
//                   getTitlesWidget: (double value, TitleMeta meta) {
//                     String text = '';

//                     if (byMonth) {
//                       // Example: show first letter of month
//                       text =
//                           DateFormat.MMM().format(
//                             DateTime(0, value.toInt()),
//                           )[0];
//                     } else {
//                       final date = range.start.add(
//                         Duration(days: value.toInt()),
//                       );

//                       if (_dateFilter == DateFilterType.Month) {
//                         text = date.day.toString();
//                       } else {
//                         text = DateFormat.E().format(date);
//                       }
//                     }

//                     // ✅ Return the title widget
//                     return SideTitleWidget(
//                       // meta: meta, // <-- YEH PURANA THA (ERROR DE RAHA THA)
//                       axisSide: meta.axisSide, // <-- YEH NAYA FIX HAI
//                       space: 8,
//                       child: Text(text, style: const TextStyle(fontSize: 10)),
//                     );
//                   },
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   // --- Main Build Method ---
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Student Expense Tracker'),
//         centerTitle: true,
//         actions: [
//           // *NEW: Manage Budgets Button*
//           IconButton(
//             icon: const Icon(Icons.shield_moon_outlined), // Budget icon
//             tooltip: 'Manage Budgets',
//             onPressed: () => _openBudgetSheet(context),
//           ),
//         ],
//       ),
//       body: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [const Color(0xFFE3F2FD), Colors.blue[50]!],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: RefreshIndicator(
//           onRefresh: _refreshTags,
//           child: ListView(
//             padding: const EdgeInsets.all(8),
//             children: [
//               // --- Filter Section ---
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           const Text('Tag:', style: TextStyle(fontSize: 16)),
//                           const SizedBox(width: 8),
//                           Expanded(
//                             child: FutureBuilder<List<String>>(
//                               key: _tagsKey,
//                               future: db.getAllTags(),
//                               builder: (context, snap) {
//                                 final tags = snap.data ?? [];
//                                 final items = ['All', ...tags];
//                                 return DropdownButton<String>(
//                                   value: _selectedTag ?? 'All',
//                                   isExpanded: true,
//                                   underline: Container(),
//                                   items:
//                                       items
//                                           .map(
//                                             (c) => DropdownMenuItem(
//                                               value: c,
//                                               child: Text(c),
//                                             ),
//                                           )
//                                           .toList(),
//                                   onChanged:
//                                       (v) => setState(() {
//                                         _selectedTag = v == 'All' ? null : v;
//                                         _refreshData();
//                                       }),
//                                 );
//                               },
//                             ),
//                           ),
//                         ],
//                       ),
//                       const Divider(),
//                       SingleChildScrollView(
//                         scrollDirection: Axis.horizontal,
//                         child: SegmentedButton<DateFilterType>(
//                           segments: const [
//                             ButtonSegment(
//                               value: DateFilterType.All,
//                               label: Text('All'),
//                             ),
//                             ButtonSegment(
//                               value: DateFilterType.Today,
//                               label: Text('Today'),
//                             ),
//                             ButtonSegment(
//                               value: DateFilterType.Week,
//                               label: Text('Week'),
//                             ),
//                             ButtonSegment(
//                               value: DateFilterType.Month,
//                               label: Text('Month'),
//                             ),
//                             ButtonSegment(
//                               value: DateFilterType.Year,
//                               label: Text('Year'),
//                             ),
//                           ],
//                           selected: {_dateFilter},
//                           onSelectionChanged:
//                               (v) => setState(() {
//                                 _dateFilter = v.first;
//                                 _refreshData();
//                               }),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 8),

//               // --- Summary Section ---
//               _buildSummary(),
//               const SizedBox(height: 12),

//               // --- *NEW: Budget Section* ---
//               _buildBudgetSection(),
//               const SizedBox(height: 12),

//               // --- Analytics Section ---
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 8.0),
//                 child: Text(
//                   "Analytics",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Card(
//                 child: Padding(
//                   padding: const EdgeInsets.all(16.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Spending (${_dateFilter.name})",
//                         style: const TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 12),
//                       SizedBox(height: 200, child: _buildBarChart()),
//                       const Divider(height: 32),
//                       const Text(
//                         "Category Breakdown",
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                       const SizedBox(height: 12),
//                       SizedBox(height: 200, child: _buildPieChart()),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 12),

//               // --- Transactions Section ---
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 8.0),
//                 child: Text(
//                   "Recent Transactions",
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//               const SizedBox(height: 8),
//               FutureBuilder<List<Expense>>(
//                 key: _listKey,
//                 future: db.getAllExpenses(
//                   tag: _selectedTag,
//                   dateRange: _getDateRange(),
//                 ),
//                 builder: (context, snap) {
//                   if (!snap.hasData) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//                   final list = snap.data!;
//                   if (list.isEmpty) {
//                     return const Card(
//                       child: Padding(
//                         padding: EdgeInsets.all(16.0),
//                         child: Center(
//                           child: Text('No transactions for this filter.'),
//                         ),
//                       ),
//                     );
//                   }
//                   return Column(
//                     children:
//                         list.map((e) {
//                           return Card(
//                             margin: const EdgeInsets.only(bottom: 8),
//                             child: ListTile(
//                               leading: CircleAvatar(
//                                 backgroundColor:
//                                     e.isIncome
//                                         ? Colors.green[100]
//                                         : Colors.red[100],
//                                 child: Icon(
//                                   e.isIncome
//                                       ? Icons.arrow_downward
//                                       : Icons.arrow_upward,
//                                   color:
//                                       e.isIncome
//                                           ? Colors.green[700]
//                                           : Colors.red[700],
//                                 ),
//                               ),
//                               title: Text('${e.category} (${e.tag})'),
//                               subtitle: Text(
//                                 '${DateFormat.yMMMd().format(e.date)} ${e.notes.isNotEmpty ? "• ${e.notes}" : ""}',
//                               ),
//                               trailing: Text(
//                                 '${e.isIncome ? '+' : '-'}₹${e.amount.toStringAsFixed(0)}',
//                                 style: TextStyle(
//                                   color:
//                                       e.isIncome
//                                           ? Colors.green[700]
//                                           : Colors.red[700],
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               onTap: () => _openAddSheet(context, e),
//                             ),
//                           );
//                         }).toList(),
//                   );
//                 },
//               ),
//               const SizedBox(height: 100),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _openAddSheet(context),
//         label: const Text('Add Transaction'),
//         icon: const Icon(Icons.add),
//       ),
//     );
//   }
// }

// // ----------------------
// // Expense Form Sheet
// // ----------------------
// class ExpenseForm extends StatefulWidget {
//   final Expense? expense;
//   const ExpenseForm({super.key, this.expense});

//   @override
//   State<ExpenseForm> createState() => _ExpenseFormState();
// }

// class _ExpenseFormState extends State<ExpenseForm> {
//   final _formKey = GlobalKey<FormState>();
//   final _tagCtrl = TextEditingController();
//   final _amountCtrl = TextEditingController();
//   final _notesCtrl = TextEditingController();
//   String _category = 'Food';
//   DateTime _date = DateTime.now();
//   bool _isIncome = false;
//   final db = ExpenseDatabase();

//   @override
//   void initState() {
//     super.initState();
//     if (widget.expense != null) {
//       final e = widget.expense!;
//       _tagCtrl.text = e.tag;
//       _amountCtrl.text = e.amount.toString();
//       _notesCtrl.text = e.notes;
//       _category = e.category;
//       _date = e.date;
//       _isIncome = e.isIncome;
//     }
//     if (!kStudentCategories.contains(_category)) {
//       _category = 'Other';
//     }
//   }

//   Future<void> _save(BuildContext context) async {
//     if (!_formKey.currentState!.validate()) return;
//     final e = Expense(
//       id: widget.expense?.id,
//       tag: _tagCtrl.text.trim().isEmpty ? 'General' : _tagCtrl.text.trim(),
//       category: _category,
//       amount: double.tryParse(_amountCtrl.text.trim()) ?? 0.0,
//       date: _date,
//       notes: _notesCtrl.text.trim(),
//       isIncome: _isIncome,
//     );
//     if (widget.expense == null) {
//       await db.insertExpense(e);
//     } else {
//       await db.updateExpense(e);
//     }
//     if (mounted) Navigator.pop(context, true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: SingleChildScrollView(
//         child: Form(
//           key: _formKey,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 widget.expense == null ? 'Add Transaction' : 'Edit Transaction',
//                 style: const TextStyle(
//                   fontWeight: FontWeight.bold,
//                   fontSize: 20,
//                   color: Color(0xFF0D47A1),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               Center(
//                 child: SegmentedButton<bool>(
//                   segments: const [
//                     ButtonSegment(
//                       value: false,
//                       label: Text('Expense'),
//                       icon: Icon(Icons.arrow_upward),
//                     ),
//                     ButtonSegment(
//                       value: true,
//                       label: Text('Income'),
//                       icon: Icon(Icons.arrow_downward),
//                     ),
//                   ],
//                   selected: {_isIncome},
//                   onSelectionChanged:
//                       (v) => setState(() => _isIncome = v.first),
//                 ),
//               ),
//               const SizedBox(height: 16),
//               TextFormField(
//                 controller: _amountCtrl,
//                 keyboardType: const TextInputType.numberWithOptions(
//                   decimal: true,
//                 ),
//                 decoration: const InputDecoration(
//                   labelText: 'Amount (₹)',
//                   icon: Icon(Icons.currency_rupee),
//                 ),
//                 validator:
//                     (v) =>
//                         v == null || double.tryParse(v) == null
//                             ? 'Enter valid amount'
//                             : null,
//               ),
//               const SizedBox(height: 12),
//               DropdownButtonFormField<String>(
//                 value: _category,
//                 decoration: const InputDecoration(
//                   labelText: 'Category',
//                   icon: Icon(Icons.category),
//                 ),
//                 items:
//                     kStudentCategories
//                         .map((c) => DropdownMenuItem(value: c, child: Text(c)))
//                         .toList(),
//                 onChanged: (v) => setState(() => _category = v ?? 'Other'),
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _tagCtrl,
//                 decoration: const InputDecoration(
//                   labelText: 'Tag (e.g., Project, Fest, Exam)',
//                   icon: Icon(Icons.label),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _notesCtrl,
//                 decoration: const InputDecoration(
//                   labelText: 'Notes',
//                   icon: Icon(Icons.note),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 children: [
//                   const Icon(Icons.calendar_today, color: Colors.black54),
//                   const SizedBox(width: 16),
//                   Expanded(
//                     child: Text('Date: ${DateFormat.yMMMd().format(_date)}'),
//                   ),
//                   TextButton(
//                     onPressed: () async {
//                       final picked = await showDatePicker(
//                         context: context,
//                         initialDate: _date,
//                         firstDate: DateTime(2000),
//                         lastDate: DateTime.now(),
//                       );
//                       if (picked != null) setState(() => _date = picked);
//                     },
//                     child: const Text('Change'),
//                   ),
//                 ],
//               ),
//               const SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: () => _save(context),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Theme.of(context).primaryColor,
//                   foregroundColor: Colors.white,
//                   minimumSize: const Size(double.infinity, 48),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 child: const Text('Save Transaction'),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ----------------------
// // *NEW: Manage Budgets Sheet*
// // ----------------------
// class ManageBudgetsSheet extends StatefulWidget {
//   const ManageBudgetsSheet({super.key});

//   @override
//   State<ManageBudgetsSheet> createState() => _ManageBudgetsSheetState();
// }

// class _ManageBudgetsSheetState extends State<ManageBudgetsSheet> {
//   final db = ExpenseDatabase();
//   final Map<String, TextEditingController> _controllers = {};
//   late Future<Map<String, double>> _budgetsFuture;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize controllers for all categories
//     for (var category in kStudentCategories) {
//       _controllers[category] = TextEditingController();
//     }
//     // Fetch existing budgets to populate fields
//     _budgetsFuture = _loadBudgets();
//   }

//   Future<Map<String, double>> _loadBudgets() async {
//     final budgets = await db.getAllBudgets();
//     // Set text for controllers that have a budget
//     for (var entry in budgets.entries) {
//       if (_controllers.containsKey(entry.key)) {
//         _controllers[entry.key]!.text = entry.value.toStringAsFixed(0);
//       }
//     }
//     return budgets;
//   }

//   @override
//   void dispose() {
//     // Clean up controllers
//     for (var controller in _controllers.values) {
//       controller.dispose();
//     }
//     super.dispose();
//   }

//   Future<void> _saveBudgets() async {
//     for (var entry in _controllers.entries) {
//       final category = entry.key;
//       final text = entry.value.text;
//       final amount = double.tryParse(text) ?? 0.0;

//       // We only save budgets > 0
//       if (amount > 0) {
//         await db.upsertBudget(category, amount);
//       }
//     }
//     // *Added this pop to close the sheet after saving*
//     if (mounted) Navigator.pop(context, true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20.0),
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Manage Monthly Budgets',
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 20,
//                 color: Color(0xFF0D47A1),
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Text(
//               "Set a monthly spending limit for each category. Leave blank or 0 to not track.",
//             ),
//             const SizedBox(height: 16),
//             FutureBuilder<Map<String, double>>(
//               future: _budgetsFuture,
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 // Build list of text fields
//                 return Column(
//                   children:
//                       kStudentCategories.map((category) {
//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 12.0),
//                           child: TextFormField(
//                             controller: _controllers[category],
//                             keyboardType: const TextInputType.numberWithOptions(
//                               decimal: false,
//                             ),
//                             decoration: InputDecoration(
//                               labelText: category,
//                               prefixText: '₹',
//                               icon: const Icon(Icons.wallet),
//                             ),
//                           ),
//                         );
//                       }).toList(),
//                 );
//               },
//             ),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _saveBudgets,
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Theme.of(context).primaryColor,
//                 foregroundColor: Colors.white,
//                 minimumSize: const Size(double.infinity, 48),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               child: const Text('Save Budgets'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p; // Correct import with prefix
import 'package:path_provider/path_provider.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:fl_chart/fl_chart.dart';

// ----------------------
// NEW: Professional Color Palette
// ----------------------
const kPrimaryColor = Color(0xFF4A80F0); // Vibrant blue from login
const kScaffoldBackground = Color(0xFFF6F7FB); // Very light grey/blue
const kCardColor = Colors.white;
const kTextColor = Color(0xFF333333); // Darker grey for text
const kMutedTextColor = Color(0xFF8A8A8A); // Lighter grey for subtitles
const kExpenseColor = Color(0xFFE57373); // Soft Red
const kIncomeColor = Color(0xFF81C784); // Soft Green

// ----------------------
// Main App Entry
// ----------------------
// void main() {
//   runApp(const StudentExpenseApp());
// }

class StudentExpenseApp extends StatelessWidget {
  const StudentExpenseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Expense Tracker',
      theme: ThemeData(
        // 1. Color Scheme
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: kScaffoldBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kPrimaryColor,
          background: kScaffoldBackground,
          brightness: Brightness.light,
        ),

        // // 2. AppBar Theme (White, no elevation, left-aligned title)
        // appBarTheme: const AppBarTheme(
        //   backgroundColor: kScaffoldBackground,
        //   foregroundColor: kTextColor,
        //   elevation: 0,
        //   centerTitle: false, // More professional
        //   titleTextStyle: TextStyle(
        //     fontSize: 22,
        //     fontWeight: FontWeight.bold,
        //     color: kTextColor,
        //   ),
        // ),

        // 2. AppBar Theme (White, no elevation, left-aligned title)
        appBarTheme: const AppBarTheme(
          backgroundColor: kScaffoldBackground,
          foregroundColor: kTextColor,
          elevation: 0,
          centerTitle: false, // More professional
          titleTextStyle: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: kTextColor,
          ),
        ),

        // 3. Card Theme (Softer, rounder)
        cardTheme: CardThemeData(
          elevation: 0, // We'll add custom shadows via Container
          color: kCardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        // 4. FAB Theme
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: kPrimaryColor,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(16)),
          ),
        ),

        // 5. Text Theme
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: kTextColor,
            fontSize: 20,
          ),
          bodyMedium: TextStyle(color: kMutedTextColor, fontSize: 14),
          labelLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        // 6. Input Decoration Theme (Matches Login Screen)
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: kCardColor, // White background for fields
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          prefixIconColor: kMutedTextColor,
          labelStyle: const TextStyle(color: kMutedTextColor),
          floatingLabelStyle: const TextStyle(color: kPrimaryColor),
        ),

        // 7. Segmented Button
        segmentedButtonTheme: SegmentedButtonThemeData(
          style: ButtonStyle(
            backgroundColor: MaterialStateProperty.resolveWith<Color?>((
              Set<MaterialState> states,
            ) {
              if (states.contains(MaterialState.selected)) {
                return kPrimaryColor; // Selected color
              }
              return kCardColor; // Unselected color
            }),
            foregroundColor: MaterialStateProperty.resolveWith<Color?>((
              Set<MaterialState> states,
            ) {
              if (states.contains(MaterialState.selected)) {
                return Colors.white; // Selected text
              }
              return kPrimaryColor; // Unselected text
            }),
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
            side: MaterialStateProperty.all(
              const BorderSide(color: Colors.transparent),
            ),
          ),
        ),

        // 8. Text Button
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: kPrimaryColor),
        ),
      ),
      home: const ExpensesScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ----------------------
// Constants for Categories
// ----------------------
const List<String> kStudentCategories = [
  'Food',
  'Transport',
  'Supplies',
  'Fees',
  'Hostel/Rent',
  'Fun',
  'Other',
];

// ----------------------
// Models
// ----------------------
class Expense {
  int? id;
  String tag;
  String category;
  double amount;
  DateTime date;
  String notes;
  bool isIncome;

  Expense({
    this.id,
    required this.tag,
    required this.category,
    required this.amount,
    required this.date,
    this.notes = '',
    this.isIncome = false,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'tag': tag,
    'category': category,
    'amount': amount,
    'date': date.toIso8601String(),
    'notes': notes,
    'isIncome': isIncome ? 1 : 0,
  };

  factory Expense.fromMap(Map<String, dynamic> m) => Expense(
    id: m['id'] as int?,
    tag: m['tag'] as String,
    category: m['category'] as String,
    amount: (m['amount'] as num).toDouble(),
    date: DateTime.parse(m['date'] as String),
    notes: m['notes'] as String? ?? '',
    isIncome: (m['isIncome'] as int) == 1,
  );
}

class BudgetSummary {
  final String category;
  final double budgetAmount;
  final double spentAmount;

  BudgetSummary({
    required this.category,
    required this.budgetAmount,
    this.spentAmount = 0.0,
  });
}

// ----------------------
// Database Helper
// ----------------------
class ExpenseDatabase {
  static final ExpenseDatabase _instance = ExpenseDatabase._internal();
  factory ExpenseDatabase() => _instance;
  ExpenseDatabase._internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = p.join(directory.path, 'student_expenses_v3.db'); // Use prefix

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await _createV1(db);
        await _createV2(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _createV2(db);
        }
      },
    );
  }

  Future<void> _createV1(Database db) async {
    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        tag TEXT, 
        category TEXT,
        amount REAL,
        date TEXT,
        notes TEXT,
        isIncome INTEGER
      )
    ''');
  }

  Future<void> _createV2(Database db) async {
    await db.execute('''
      CREATE TABLE budgets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        category TEXT UNIQUE, 
        amount REAL
      )
    ''');
  }

  // --- Helper to build dynamic WHERE clauses ---
  Map<String, dynamic> _buildWhereClause({
    String? tag,
    DateTimeRange? dateRange,
    bool? isIncome,
  }) {
    final List<String> whereClauses = [];
    final List<dynamic> whereArgs = [];

    if (tag != null) {
      whereClauses.add('tag = ?');
      whereArgs.add(tag);
    }
    if (isIncome != null) {
      whereClauses.add('isIncome = ?');
      whereArgs.add(isIncome ? 1 : 0);
    }
    if (dateRange != null) {
      whereClauses.add('date(date) BETWEEN ? AND ?');
      whereArgs.add(DateFormat('yyyy-MM-dd').format(dateRange.start));
      whereArgs.add(DateFormat('yyyy-MM-dd').format(dateRange.end));
    }

    // =======================================================
    // 1. SQL FIX: Remove 'WHERE' keyword from here.
    // =======================================================
    String whereString = whereClauses.join(' AND ');
    return {'where': whereString, 'args': whereArgs};
  }

  // --- Expense Methods ---
  Future<int> insertExpense(Expense e) async {
    final database = await db;
    return await database.insert('expenses', e.toMap());
  }

  Future<int> updateExpense(Expense e) async {
    final database = await db;
    return await database.update(
      'expenses',
      e.toMap(),
      where: 'id = ?',
      whereArgs: [e.id],
    );
  }

  Future<int> deleteExpense(int id) async {
    final database = await db;
    return await database.delete('expenses', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<Expense>> getAllExpenses({
    String? tag,
    DateTimeRange? dateRange,
  }) async {
    final database = await db;
    final query = _buildWhereClause(tag: tag, dateRange: dateRange);

    // =======================================================
    // 2. SQL FIX: Let sqflite's 'query' helper add 'WHERE' only if needed.
    // =======================================================
    final rows = await database.query(
      'expenses',
      where:
          (query['where'] as String).isEmpty ? null : query['where'] as String,
      whereArgs: query['args'] as List,
      orderBy: 'date DESC',
    );
    return rows.map((r) => Expense.fromMap(r)).toList();
  }

  Future<List<String>> getAllTags() async {
    final database = await db;
    final rows = await database.rawQuery('SELECT DISTINCT tag FROM expenses');
    return rows.map((r) => r['tag'] as String).toList();
  }

  Future<Map<String, double>> getCategoryTotals({
    String? tag,
    DateTimeRange? dateRange,
  }) async {
    final database = await db;
    final query = _buildWhereClause(
      tag: tag,
      dateRange: dateRange,
      isIncome: false,
    );

    // =======================================================
    // 3. SQL FIX: Manually add 'WHERE' for rawQuery
    // =======================================================
    final whereSql =
        (query['where'] as String).isEmpty ? '' : 'WHERE ${query['where']}';
    final rows = await database.rawQuery('''
      SELECT category, SUM(amount) as total
      FROM expenses
      $whereSql
      GROUP BY category
    ''', query['args'] as List);

    final result = <String, double>{};
    for (final r in rows) {
      result[r['category'] as String] = (r['total'] as num).toDouble();
    }
    return result;
  }

  Future<double> getTotalExpense({
    String? tag,
    DateTimeRange? dateRange,
  }) async {
    final database = await db;
    final query = _buildWhereClause(
      tag: tag,
      dateRange: dateRange,
      isIncome: false,
    );

    // =======================================================
    // 4. SQL FIX: Manually add 'WHERE' for rawQuery
    // =======================================================
    final whereSql =
        (query['where'] as String).isEmpty ? '' : 'WHERE ${query['where']}';
    final rows = await database.rawQuery(
      'SELECT SUM(amount) as total FROM expenses $whereSql',
      query['args'] as List,
    );
    final v = rows.first['total'];
    return v == null ? 0.0 : (v as num).toDouble();
  }

  Future<double> getTotalIncome({String? tag, DateTimeRange? dateRange}) async {
    final database = await db;
    final query = _buildWhereClause(
      tag: tag,
      dateRange: dateRange,
      isIncome: true,
    );

    // =======================================================
    // 5. SQL FIX: Manually add 'WHERE' for rawQuery
    // =======================================================
    final whereSql =
        (query['where'] as String).isEmpty ? '' : 'WHERE ${query['where']}';
    final rows = await database.rawQuery(
      'SELECT SUM(amount) as total FROM expenses $whereSql',
      query['args'] as List,
    );
    final v = rows.first['total'];
    return v == null ? 0.0 : (v as num).toDouble();
  }

  Future<Map<String, double>> getChartSpendingData({
    required DateTimeRange dateRange,
    required bool byMonth,
  }) async {
    final database = await db;
    final String dateFormat = byMonth ? '%Y-%m' : '%Y-%m-%d';

    final rows = await database.rawQuery(
      '''
      SELECT 
        strftime('$dateFormat', date) as period, 
        SUM(amount) as total
      FROM expenses 
      WHERE isIncome = 0 AND date(date) BETWEEN ? AND ?
      GROUP BY period
      ORDER BY period ASC
    ''',
      [
        DateFormat('yyyy-MM-dd').format(dateRange.start),
        DateFormat('yyyy-MM-dd').format(dateRange.end),
      ],
    );

    return Map.fromEntries(
      rows.map(
        (r) => MapEntry(r['period'] as String, (r['total'] as num).toDouble()),
      ),
    );
  }

  // --- Budget Methods ---
  Future<void> upsertBudget(String category, double amount) async {
    final database = await db;
    await database.insert('budgets', {
      'category': category,
      'amount': amount,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<Map<String, double>> getAllBudgets() async {
    final database = await db;
    final rows = await database.query('budgets');
    return Map.fromEntries(
      rows.map(
        (r) =>
            MapEntry(r['category'] as String, (r['amount'] as num).toDouble()),
      ),
    );
  }

  Future<List<BudgetSummary>> getBudgetSummary(DateTimeRange monthRange) async {
    final database = await db;
    final startDate = DateFormat('yyyy-MM-dd').format(monthRange.start);
    final endDate = DateFormat('yyyy-MM-dd').format(monthRange.end);

    final rows = await database.rawQuery(
      '''
      SELECT 
        b.category, 
        b.amount,
        COALESCE(SUM(e.amount), 0) as spent
      FROM budgets b
      LEFT JOIN expenses e ON e.category = b.category 
        AND e.isIncome = 0 
        AND date(e.date) BETWEEN ? AND ?
      GROUP BY b.category, b.amount
      ORDER BY b.category
    ''',
      [startDate, endDate],
    );

    return rows
        .map(
          (r) => BudgetSummary(
            category: r['category'] as String,
            budgetAmount: (r['amount'] as num).toDouble(),
            spentAmount: (r['spent'] as num).toDouble(),
          ),
        )
        .toList();
  }
}

// ----------------------
// Main Expenses Screen
// ----------------------
enum DateFilterType { All, Today, Week, Month, Year }

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({super.key});
  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  final db = ExpenseDatabase();
  String? _selectedTag;
  DateFilterType _dateFilter = DateFilterType.All;
  UniqueKey _summaryKey = UniqueKey();
  UniqueKey _pieChartKey = UniqueKey();
  UniqueKey _barChartKey = UniqueKey();
  UniqueKey _listKey = UniqueKey();
  UniqueKey _tagsKey = UniqueKey();
  UniqueKey _budgetKey = UniqueKey();

  Future<void> _refreshData() async {
    setState(() {
      _summaryKey = UniqueKey();
      _pieChartKey = UniqueKey();
      _barChartKey = UniqueKey();
      _listKey = UniqueKey();
      _budgetKey = UniqueKey();
    });
  }

  Future<void> _refreshTags() async {
    final tags = await db.getAllTags();
    if (_selectedTag != null && !tags.contains(_selectedTag)) {
      _selectedTag = null;
    }
    setState(() {
      _tagsKey = UniqueKey();
    });
    // Call _refreshData AFTER setting state for tags
    _refreshData();
  }

  DateTimeRange? _getDateRange() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    switch (_dateFilter) {
      case DateFilterType.All:
        return null;
      case DateFilterType.Today:
        return DateTimeRange(start: today, end: today);
      case DateFilterType.Week:
        final startOfWeek = today.subtract(Duration(days: now.weekday - 1));
        final endOfWeek = startOfWeek.add(const Duration(days: 6));
        return DateTimeRange(start: startOfWeek, end: endOfWeek);
      case DateFilterType.Month:
        return _getThisMonthRange();
      case DateFilterType.Year:
        final startOfYear = DateTime(now.year, 1, 1);
        final endOfYear = DateTime(now.year, 12, 31);
        return DateTimeRange(start: startOfYear, end: endOfYear);
    }
  }

  DateTimeRange _getThisMonthRange() {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    final endOfMonth = DateTime(now.year, now.month + 1, 0);
    return DateTimeRange(start: startOfMonth, end: endOfMonth);
  }

  Future<void> _openAddSheet(BuildContext context, [Expense? existing]) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (ctx) => Container(
            decoration: const BoxDecoration(
              color: kScaffoldBackground,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: ExpenseForm(expense: existing),
          ),
    );
    if (result == true && mounted) _refreshTags();
  }

  Future<void> _openBudgetSheet(BuildContext context) async {
    final result = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder:
          (ctx) => Container(
            decoration: const BoxDecoration(
              color: kScaffoldBackground,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: const ManageBudgetsSheet(),
          ),
    );
    if (result == true && mounted) _refreshData();
  }

  // Card Shadow Helper
  BoxDecoration _buildCardDecoration() {
    return BoxDecoration(
      color: kCardColor,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: kPrimaryColor.withOpacity(0.05),
          blurRadius: 20,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  // --- Building Widgets ---

  Widget _buildSummary() {
    return FutureBuilder<Map<String, dynamic>>(
      key: _summaryKey,
      future: () async {
        final range = _getDateRange();
        final exp = await db.getTotalExpense(
          tag: _selectedTag,
          dateRange: range,
        );
        final inc = await db.getTotalIncome(
          tag: _selectedTag,
          dateRange: range,
        );
        return {'expense': exp, 'income': inc};
      }(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 80,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final e = snap.data?['expense'] as double? ?? 0.0;
        final i = snap.data?['income'] as double? ?? 0.0;
        final profit = i - e;

        return Container(
          decoration: _buildCardDecoration(),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _summaryBox('Expense', e, kExpenseColor),
                _summaryBox('Income', i, kIncomeColor),
                _summaryBox(
                  'Net',
                  profit,
                  profit >= 0 ? kIncomeColor : kExpenseColor,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _summaryBox(String title, double val, Color color) => Column(
    children: [
      Text(title, style: Theme.of(context).textTheme.bodyMedium),
      const SizedBox(height: 4),
      Text(
        '₹${val.toStringAsFixed(2)}',
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
    ],
  );

  Widget _buildBudgetSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Text(
            "This Month's Budgets",
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: 12),
        FutureBuilder<List<BudgetSummary>>(
          key: _budgetKey,
          future: db.getBudgetSummary(_getThisMonthRange()),
          builder: (context, snap) {
            if (snap.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snap.hasError) {
              return Container(
                width: double.infinity,
                decoration: _buildCardDecoration(),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(child: Text('Error: ${snap.error}')),
                ),
              );
            }

            final summaries = snap.data;
            if (summaries == null || summaries.isEmpty) {
              return Container(
                width: double.infinity,
                decoration: _buildCardDecoration(),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Center(
                    child: Text(
                      "No budgets set. Tap the 🛡 icon in the app bar.",
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ),
              );
            }

            return Container(
              decoration: _buildCardDecoration(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: summaries.map((s) => _buildBudgetItem(s)).toList(),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildBudgetItem(BudgetSummary summary) {
    final double percent = (summary.spentAmount / summary.budgetAmount).clamp(
      0.0,
      1.0,
    );
    final bool isOverBudget = summary.spentAmount > summary.budgetAmount;
    final Color progressColor = isOverBudget ? kExpenseColor : kPrimaryColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                summary.category,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              Text(
                '₹${summary.spentAmount.toStringAsFixed(0)} / ₹${summary.budgetAmount.toStringAsFixed(0)}',
                style: TextStyle(
                  color: isOverBudget ? kExpenseColor : kMutedTextColor,
                  fontWeight:
                      isOverBudget ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percent.isNaN ? 0.0 : percent,
              minHeight: 10,
              backgroundColor: Colors.grey[200],
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return FutureBuilder<Map<String, double>>(
      key: _pieChartKey,
      future: db.getCategoryTotals(
        tag: _selectedTag,
        dateRange: _getDateRange(),
      ),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snap.data;
        if (data == null || data.isEmpty) {
          return const Center(child: Text('No expense data for pie chart.'));
        }

        final total = data.values.fold<double>(0, (a, b) => a + b);
        final colors = [
          Colors.blue[400],
          Colors.orange[400],
          kIncomeColor,
          Colors.purple[400],
          Colors.cyan[400],
          kExpenseColor,
        ];
        int i = 0;
        final sections =
            data.entries.map((e) {
              final pct = total == 0 ? 0 : (e.value / total) * 100;
              final color = colors[i++ % colors.length];
              return PieChartSectionData(
                color: color,
                value: e.value,
                title: '${pct.toStringAsFixed(0)}%',
                radius: 50,
                titleStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              );
            }).toList();

        return PieChart(
          PieChartData(
            sections: sections,
            centerSpaceRadius: 32,
            borderData: FlBorderData(show: false),
            sectionsSpace: 2,
          ),
        );
      },
    );
  }

  Widget _buildBarChart() {
    final now = DateTime.now();
    bool byMonth = (_dateFilter == DateFilterType.Year);
    DateTimeRange range;

    if (_dateFilter == DateFilterType.All ||
        _dateFilter == DateFilterType.Today) {
      range = DateTimeRange(
        start: now.subtract(const Duration(days: 6)),
        end: now,
      );
      byMonth = false;
    } else {
      range = _getDateRange()!;
    }

    return FutureBuilder<Map<String, double>>(
      key: _barChartKey,
      future: db.getChartSpendingData(dateRange: range, byMonth: byMonth),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        final data = snap.data;
        if (data == null || data.isEmpty) {
          return const Center(child: Text('No spending data for bar chart.'));
        }

        final List<BarChartGroupData> barGroups = [];
        double maxY = 0.0;

        if (byMonth) {
          for (int i = 1; i <= 12; i++) {
            final key = "${now.year}-${i.toString().padLeft(2, '0')}";
            final value = data[key] ?? 0.0;
            if (value > maxY) maxY = value;
            barGroups.add(
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: value,
                    color: kPrimaryColor,
                    width: 16,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ],
              ),
            );
          }
        } else {
          int days = range.duration.inDays;
          for (int i = 0; i <= days; i++) {
            final date = range.start.add(Duration(days: i));
            final key = DateFormat('yyyy-MM-dd').format(date);
            final value = data[key] ?? 0.0;
            if (value > maxY) maxY = value;
            barGroups.add(
              BarChartGroupData(
                x: i,
                barRods: [
                  BarChartRodData(
                    toY: value,
                    color: kPrimaryColor,
                    width: 10,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ],
              ),
            );
          }
        }

        if (maxY == 0) maxY = 50;

        return BarChart(
          BarChartData(
            maxY: maxY * 1.2,
            barGroups: barGroups,
            borderData: FlBorderData(show: false),
            gridData: FlGridData(show: false),
            titlesData: FlTitlesData(
              leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: AxisTitles(
                sideTitles: SideTitles(showTitles: false),
              ),
              topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (double value, TitleMeta meta) {
                    String text = '';

                    if (byMonth) {
                      text =
                          DateFormat.MMM().format(
                            DateTime(0, value.toInt()),
                          )[0];
                    } else {
                      final date = range.start.add(
                        Duration(days: value.toInt()),
                      );

                      if (_dateFilter == DateFilterType.Month) {
                        text = date.day.toString();
                      } else {
                        text = DateFormat.E().format(date);
                      }
                    }

                    return SideTitleWidget(
                      axisSide: meta.axisSide,
                      space: 8,
                      child: Text(
                        text,
                        style: const TextStyle(
                          fontSize: 10,
                          color: kMutedTextColor,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  // --- Main Build Method ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Expenses', style: TextStyle(color: Colors.white)),
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
        actions: [
          // FIXED: Removed profile icon and added padding to the budget icon
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: const Icon(Icons.shield_moon_outlined),
              tooltip: 'Manage Budgets',
              onPressed: () => _openBudgetSheet(context),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<DateFilterType>(
                segments: const [
                  ButtonSegment(value: DateFilterType.All, label: Text('All')),
                  ButtonSegment(
                    value: DateFilterType.Today,
                    label: Text('Today'),
                  ),
                  ButtonSegment(
                    value: DateFilterType.Week,
                    label: Text('Week'),
                  ),
                  ButtonSegment(
                    value: DateFilterType.Month,
                    label: Text('Month'),
                  ),
                  ButtonSegment(
                    value: DateFilterType.Year,
                    label: Text('Year'),
                  ),
                ],
                selected: {_dateFilter},
                onSelectionChanged:
                    (v) => setState(() {
                      _dateFilter = v.first;
                      _refreshData();
                    }),
              ),
            ),
          ),
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshTags,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          children: [
            // --- Filter Section ---
            // FIXED: Added shadow decoration to this card
            Container(
              decoration: _buildCardDecoration(),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: Row(
                  children: [
                    const Text(
                      'Tag:',
                      style: TextStyle(fontSize: 16, color: kMutedTextColor),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: FutureBuilder<List<String>>(
                        key: _tagsKey,
                        future: db.getAllTags(),
                        builder: (context, snap) {
                          // FIXED: Check loading state
                          if (snap.connectionState == ConnectionState.waiting) {
                            return const Text(
                              'Loading tags...',
                              style: TextStyle(color: kMutedTextColor),
                            );
                          }

                          final tags = snap.data ?? [];
                          final items = ['All', ...tags];

                          // Handle case where selectedTag is no longer in the list
                          final String currentValue =
                              (_selectedTag != null &&
                                      items.contains(_selectedTag))
                                  ? _selectedTag!
                                  : 'All';

                          return DropdownButton<String>(
                            value: currentValue,
                            isExpanded: true,
                            underline: Container(), // Removes underline
                            items:
                                items
                                    .map(
                                      (c) => DropdownMenuItem(
                                        value: c,
                                        child: Text(c),
                                      ),
                                    )
                                    .toList(),
                            onChanged:
                                (v) => setState(() {
                                  _selectedTag = v == 'All' ? null : v;
                                  _refreshData();
                                }),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- Summary Section ---
            _buildSummary(),
            const SizedBox(height: 16),

            // --- *NEW: Budget Section* ---
            _buildBudgetSection(),
            const SizedBox(height: 16),

            // --- Analytics Section ---
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 8.0,
              ),
              child: Text(
                "Analytics",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              decoration: _buildCardDecoration(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Spending (${_dateFilter.name})",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: kTextColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(height: 200, child: _buildBarChart()),
                    const Divider(height: 32),
                    const Text(
                      "Category Breakdown",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: kTextColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(height: 200, child: _buildPieChart()),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // --- Transactions Section ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Text(
                "Recent Transactions",
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 8),

            // =======================================================
            // 3. RECENT TRANSACTIONS UI FIX (FutureBuilder Logic)
            // =======================================================
            FutureBuilder<List<Expense>>(
              key: _listKey,
              future: db.getAllExpenses(
                tag: _selectedTag,
                dateRange: _getDateRange(),
              ),
              builder: (context, snap) {
                // 1. Check for loading state
                if (snap.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                // 2. Check for error
                if (snap.hasError) {
                  return Container(
                    width: double.infinity,
                    decoration: _buildCardDecoration(),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Center(
                        child: Text(
                          'Error loading transactions: ${snap.error}',
                        ),
                      ),
                    ),
                  );
                }

                // 3. Check for empty list
                final list = snap.data;
                if (list == null || list.isEmpty) {
                  return Container(
                    width: double.infinity,
                    decoration: _buildCardDecoration(),
                    child: const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: Text('No transactions for this filter.'),
                      ),
                    ),
                  );
                }

                // 4. Show the list
                return Container(
                  decoration: _buildCardDecoration(),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: Column(
                      children:
                          list.asMap().entries.map((entry) {
                            final int idx = entry.key;
                            final Expense e = entry.value;
                            final bool isLastItem = idx == list.length - 1;

                            return Column(
                              children: [
                                ListTile(
                                  leading: CircleAvatar(
                                    backgroundColor:
                                        e.isIncome
                                            ? kIncomeColor.withOpacity(0.1)
                                            : kExpenseColor.withOpacity(0.1),
                                    child: Icon(
                                      e.isIncome
                                          ? Icons.arrow_downward
                                          : Icons.arrow_upward,
                                      color:
                                          e.isIncome
                                              ? kIncomeColor
                                              : kExpenseColor,
                                    ),
                                  ),
                                  title: Text(
                                    '${e.category} (${e.tag})',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: kTextColor,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${DateFormat.yMMMd().format(e.date)} ${e.notes.isNotEmpty ? "• ${e.notes}" : ""}',
                                  ),
                                  trailing: Text(
                                    '${e.isIncome ? '+' : '-'}₹${e.amount.toStringAsFixed(0)}',
                                    style: TextStyle(
                                      color:
                                          e.isIncome
                                              ? kIncomeColor
                                              : kExpenseColor,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  onTap: () => _openAddSheet(context, e),
                                ),
                                if (!isLastItem)
                                  const Divider(
                                    height: 1,
                                    thickness: 1,
                                    indent: 16,
                                    endIndent: 16,
                                  ),
                              ],
                            );
                          }).toList(),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openAddSheet(context),
        label: const Text('Add Transaction'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

// ----------------------
// Expense Form Sheet
// ----------------------
class ExpenseForm extends StatefulWidget {
  final Expense? expense;
  const ExpenseForm({super.key, this.expense});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final _formKey = GlobalKey<FormState>();
  final _tagCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  String _category = 'Food';
  DateTime _date = DateTime.now();
  bool _isIncome = false;
  final db = ExpenseDatabase();

  @override
  void initState() {
    super.initState();
    if (widget.expense != null) {
      final e = widget.expense!;
      _tagCtrl.text = e.tag;
      _amountCtrl.text = e.amount.toString();
      _notesCtrl.text = e.notes;
      _category = e.category;
      _date = e.date;
      _isIncome = e.isIncome;
    }
    if (!kStudentCategories.contains(_category)) {
      _category = 'Other';
    }
  }

  Future<void> _save(BuildContext context) async {
    if (!_formKey.currentState!.validate()) return;
    final e = Expense(
      id: widget.expense?.id,
      tag: _tagCtrl.text.trim().isEmpty ? 'General' : _tagCtrl.text.trim(),
      category: _category,
      amount: double.tryParse(_amountCtrl.text.trim()) ?? 0.0,
      date: _date,
      notes: _notesCtrl.text.trim(),
      isIncome: _isIncome,
    );
    if (widget.expense == null) {
      await db.insertExpense(e);
    } else {
      await db.updateExpense(e);
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.expense == null ? 'Add Transaction' : 'Edit Transaction',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Center(
                child: SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(
                      value: false,
                      label: Text('Expense'),
                      icon: Icon(Icons.arrow_upward),
                    ),
                    ButtonSegment(
                      value: true,
                      label: Text('Income'),
                      icon: Icon(Icons.arrow_downward),
                    ),
                  ],
                  selected: {_isIncome},
                  onSelectionChanged:
                      (v) => setState(() => _isIncome = v.first),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Amount (₹)',
                  prefixIcon: Icon(Icons.currency_rupee), // Use prefixIcon
                ),
                validator:
                    (v) =>
                        v == null || double.tryParse(v) == null
                            ? 'Enter valid amount'
                            : null,
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  prefixIcon: Icon(Icons.category), // Use prefixIcon
                ),
                items:
                    kStudentCategories
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                onChanged: (v) => setState(() => _category = v ?? 'Other'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tagCtrl,
                decoration: const InputDecoration(
                  labelText: 'Tag (e.g., Project, Fest, Exam)',
                  prefixIcon: Icon(Icons.label), // Use prefixIcon
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesCtrl,
                decoration: const InputDecoration(
                  labelText: 'Notes',
                  prefixIcon: Icon(Icons.note), // Use prefixIcon
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  const Icon(Icons.calendar_today, color: kMutedTextColor),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text('Date: ${DateFormat.yMMMd().format(_date)}'),
                  ),
                  TextButton(
                    onPressed: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: _date,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) setState(() => _date = picked);
                    },
                    child: const Text('Change'),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => _save(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 52), // Taller
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: Theme.of(context).textTheme.labelLarge,
                ),
                child: const Text('Save Transaction'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------
// *NEW: Manage Budgets Sheet*
// ----------------------
class ManageBudgetsSheet extends StatefulWidget {
  const ManageBudgetsSheet({super.key});

  @override
  State<ManageBudgetsSheet> createState() => _ManageBudgetsSheetState();
}

class _ManageBudgetsSheetState extends State<ManageBudgetsSheet> {
  final db = ExpenseDatabase();
  final Map<String, TextEditingController> _controllers = {};
  late Future<Map<String, double>> _budgetsFuture;

  @override
  void initState() {
    super.initState();
    for (var category in kStudentCategories) {
      _controllers[category] = TextEditingController();
    }
    _budgetsFuture = _loadBudgets();
  }

  Future<Map<String, double>> _loadBudgets() async {
    final budgets = await db.getAllBudgets();
    for (var entry in budgets.entries) {
      if (_controllers.containsKey(entry.key)) {
        _controllers[entry.key]!.text = entry.value.toStringAsFixed(0);
      }
    }
    return budgets;
  }

  @override
  void dispose() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _saveBudgets() async {
    for (var entry in _controllers.entries) {
      final category = entry.key;
      final text = entry.value.text;
      final amount = double.tryParse(text) ?? 0.0;

      if (amount > 0) {
        await db.upsertBudget(category, amount);
      }
    }
    if (mounted) Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Manage Monthly Budgets',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              "Set a monthly spending limit for each category. Leave blank or 0 to not track.",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            FutureBuilder<Map<String, double>>(
              future: _budgetsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                return Column(
                  children:
                      kStudentCategories.map((category) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12.0),
                          child: TextFormField(
                            controller: _controllers[category],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: false,
                            ),
                            decoration: InputDecoration(
                              labelText: category,
                              prefixText: '₹',
                              prefixIcon: const Icon(
                                Icons.wallet,
                              ), // Use prefixIcon
                            ),
                          ),
                        );
                      }).toList(),
                );
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _saveBudgets,
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52), // Taller
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Save Budgets'),
            ),
          ],
        ),
      ),
    );
  }
}
