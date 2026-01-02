import 'package:flutter/material.dart';
import 'dart:math';
// ignore: unused_import
import 'dart:async';

// =======================================================
// MOCK/PLACEHOLDER MODELS & THEME
// =======================================================

class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [Color(0xFF6366F1), Color(0xFF8B5CF6)];
  static const successGradient = [Color(0xFF10B981), Color(0xFF06D6A0)];
  static const warningGradient = [Color(0xFFF59E0B), Color(0xFFF97316)];
  static const infoGradient = [Color(0xFF3B82F6), Color(0xFF06B6D4)];
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)];
  static List<Color> get purpleGradient => [const Color(0xFF8B5CF6), const Color(0xFFEC4899)];
}

class Query {
  final String id;
  final String subject;
  final String source;
  final String category;
  final DateTime datePosted;
  final String status;
  final bool userConfirmedSolved;
  final DateTime? firstResponseTime;

  Query({
    required this.id,
    required this.subject,
    required this.source,
    required this.category,
    required this.datePosted,
    required this.status,
    this.userConfirmedSolved = false,
    this.firstResponseTime,
  });

  Query copyWith({String? status, bool? userConfirmedSolved}) {
    return Query(
      id: id,
      subject: subject,
      source: source,
      category: category,
      datePosted: datePosted,
      status: status ?? this.status,
      userConfirmedSolved: userConfirmedSolved ?? this.userConfirmedSolved,
      firstResponseTime: firstResponseTime,
    );
  }
}

// =======================================================
// ANIMATED STAT CARD WRAPPER
// =======================================================
class _AnimatedStatCard extends StatelessWidget {
  final Widget child;
  final AnimationController controller;
  final double delayFactor;

  const _AnimatedStatCard({
    required this.child,
    required this.controller,
    required this.delayFactor,
  });

  @override
  Widget build(BuildContext context) {
    final Animation<double> animation = CurvedAnimation(
      parent: controller,
      curve: Interval(
        delayFactor,
        min(1.0, delayFactor + 0.3),
        curve: Curves.easeOutBack,
      ),
    );

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return FadeTransition(
          opacity: animation,
          child: Transform.scale(
            scale: 0.8 + 0.2 * animation.value,
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}

// =======================================================
// QUERIES REPORT SCREEN (DASHBOARD)
// =======================================================

class QueriesReportScreen extends StatefulWidget {
  const QueriesReportScreen({super.key});

  @override
  State<QueriesReportScreen> createState() => _QueriesReportScreenState();
}

class _QueriesReportScreenState extends State<QueriesReportScreen> 
    with TickerProviderStateMixin {
  List<Query> _queries = [];
  String _selectedSource = 'All';
  String _selectedTimeRange = 'Last 30 Days';

  late AnimationController _statCardController;

  final List<String> _sources = ['All', 'Student', 'Company'];
  final List<String> _timeRanges = ['Last 7 Days', 'Last 30 Days', 'Last Quarter', 'Year to Date'];

  @override
  void initState() {
    super.initState();
    _statCardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );
    _loadMockQueries();
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _statCardController.forward(from: 0.0);
    });
  }

  @override
  void dispose() {
    _statCardController.dispose();
    super.dispose();
  }

  // --- Data Loading & Filtering Logic ---

  void _loadMockQueries() {
    final random = Random();
    final List<String> categories = ['Technical', 'Academic', 'Verification', 'Placement'];
    final List<String> sources = ['Student', 'Company'];

    _queries = List.generate(50, (index) {
      final statuses = ['Open', 'In Progress', 'Pending User', 'Resolved'];
      final status = statuses[random.nextInt(statuses.length)];
      final source = sources[random.nextInt(sources.length)];
      final category = categories[random.nextInt(categories.length)];
      final isSolved = status == 'Resolved' ? random.nextBool() : false;
      final postDate = DateTime.now().subtract(Duration(days: random.nextInt(90)));
      
      final firstResponse = status != 'Open' ? postDate.add(Duration(minutes: random.nextInt(120))) : null;

      return Query(
        id: 'Q${index + 101}',
        subject: '$category Issue from $source',
        source: source,
        category: category,
        datePosted: postDate,
        status: status,
        userConfirmedSolved: isSolved,
        firstResponseTime: firstResponse,
      );
    });
  }

  List<Query> get _filteredQueries {
    // 1. Filter by Time Range
    DateTime cutoffDate = DateTime.now().subtract(const Duration(days: 30));
    if (_selectedTimeRange == 'Last 7 Days') {
      cutoffDate = DateTime.now().subtract(const Duration(days: 7));
    } else if (_selectedTimeRange == 'Last Quarter') {
      cutoffDate = DateTime.now().subtract(const Duration(days: 90));
    } else if (_selectedTimeRange == 'Year to Date') {
      cutoffDate = DateTime(DateTime.now().year, 1, 1);
    } 

    List<Query> filtered = _queries.where((q) => q.datePosted.isAfter(cutoffDate)).toList();

    // 2. Filter by Source
    if (_selectedSource != 'All') {
      filtered = filtered.where((q) => q.source == _selectedSource).toList();
    }
    
    return filtered;
  }
  
  void _applyFilters() {
    setState(() {
      _statCardController.forward(from: 0.0);
    });
  }

  // --- Metrics Calculation ---

  double _calculateAvgResponseTime(List<Query> queries) {
    final respondedQueries = queries.where((q) => q.firstResponseTime != null);
    if (respondedQueries.isEmpty) return 0.0;
    final totalMinutes = respondedQueries.fold(0.0, (sum, q) {
      if (q.firstResponseTime == null) return sum;
      return sum + q.firstResponseTime!.difference(q.datePosted).inMinutes;
    });
    return totalMinutes / respondedQueries.length / 60;
  }

  double _calculateResolutionRate(List<Query> queries) {
    if (queries.isEmpty) return 0.0;
    final resolved = queries.where((q) => q.status == 'Resolved' || q.status == 'Closed').length;
    return (resolved / queries.length) * 100;
  }
  
  // =======================================================
  // UI WIDGETS
  // =======================================================

  Widget _buildReportHeader() {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _buildFilterDropdown(
                  'Time Range', _selectedTimeRange, _timeRanges, (String? newValue) {
                    setState(() { 
                      _selectedTimeRange = newValue!;
                      _applyFilters();
                    });
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildFilterDropdown(
                  'Source', _selectedSource, _sources, (String? newValue) {
                    setState(() { 
                      _selectedSource = newValue!; 
                      _applyFilters();
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Metrics for: $_selectedTimeRange, Source: $_selectedSource',
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterDropdown(String label, String value, List<String> items, Function(String?) onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 13, color: Colors.grey.shade700, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          value: value,
          decoration: InputDecoration(
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            filled: true,
            fillColor: Colors.grey.shade50,
          ),
          items: items.map<DropdownMenuItem<String>>((String item) {
            return DropdownMenuItem<String>(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, List<Color> gradient) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: gradient),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: gradient.first.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ]
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStatsRow() {
    final queries = _filteredQueries;
    final totalQueries = queries.length;
    final avgResponseTime = _calculateAvgResponseTime(queries);
    final resolutionRate = _calculateResolutionRate(queries);

    final totalCard = _buildStatCard('Total Queries', totalQueries.toString(), Icons.format_list_numbered, AppTheme.primaryGradient);
    final responseCard = _buildStatCard('Avg. Response', '${avgResponseTime.toStringAsFixed(1)}h', Icons.timer_outlined, AppTheme.infoGradient);
    final resolutionCard = _buildStatCard('Resolution Rate', '${resolutionRate.toStringAsFixed(0)}%', Icons.check_circle_outline, AppTheme.successGradient);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      // 🛠️ FIX: IntrinsicHeight ensures all cards are the same height
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(child: _AnimatedStatCard(controller: _statCardController, delayFactor: 0.0, child: totalCard)),
            const SizedBox(width: 12),
            Expanded(child: _AnimatedStatCard(controller: _statCardController, delayFactor: 0.1, child: responseCard)),
            const SizedBox(width: 12),
            Expanded(child: _AnimatedStatCard(controller: _statCardController, delayFactor: 0.2, child: resolutionCard)),
          ],
        ),
      ),
    );
  }

  Widget _buildChartCard(String title, Widget chartContent) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.primaryColor),
            ),
            const Divider(height: 20),
            chartContent,
          ],
        ),
      ),
    );
  }

  // Visualization 1: Queries by Category (Bar Chart Simulation)
  Widget _buildQueriesByCategoryChart() {
    final queries = _filteredQueries;
    Map<String, int> categoryCounts = {};
    for (var query in queries) {
      categoryCounts[query.category] = (categoryCounts[query.category] ?? 0) + 1;
    }

    List<String> sortedCategories = ['Verification', 'Placement', 'Academic', 'Technical'];
    sortedCategories.retainWhere(categoryCounts.containsKey);
    
    List<MapEntry<String, int>> sortedEntries = sortedCategories
      .map((key) => MapEntry(key, categoryCounts[key]!))
      .toList();

    if (queries.isEmpty) {
      return const SizedBox(
        height: 150,
        child: Center(child: Text("No data to display in chart.")),
      );
    }

    return Column(
      children: sortedEntries.map((entry) {
        final percentage = (entry.value / queries.length) * 100;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            children: [
              SizedBox(
                width: 120,
                child: Text(entry.key, style: TextStyle(fontSize: 14, color: Colors.grey.shade700)),
              ),
              Expanded(
                child: LinearProgressIndicator(
                  value: percentage / 100,
                  backgroundColor: Colors.grey.shade200,
                  valueColor: AlwaysStoppedAnimation<Color>(AppTheme.primaryGradient.first),
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(width: 8),
              Text('${entry.value} (${percentage.toStringAsFixed(0)}%)', style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        );
      }).toList(),
    );
  }

  // Visualization 2: Status Over Time (Placeholder for Advanced Chart)
  Widget _buildStatusOverTimeChart() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.blue.shade200),
          ),
          child: const Center(
            child: Text(
              '[Placeholder for Interactive Time-Series Line Chart]\nShows trend of Open vs. Resolved tickets over time.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.blueGrey),
            ),
          ),
        ),
        const SizedBox(height: 12),
        // UX Feature: Automated Insight/Narrative Data & Actionability
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppTheme.warningGradient.first.withOpacity(0.05),
            border: Border.all(color: AppTheme.warningGradient.first.withOpacity(0.3)),
            borderRadius: BorderRadius.circular(8),
          ),
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 14, color: Colors.grey.shade800),
              children: [
                const TextSpan(
                  text: '⚡ Automated Insight: ',
                  style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
                ),
                TextSpan(
                  text: 'Resolution volume has increased 15% in the last week, but Technical queries remain the most time-consuming to close. ',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
                TextSpan(
                  text: 'Action required: Review technical documentation for gaps.',
                  style: TextStyle(color: AppTheme.primaryColor, decoration: TextDecoration.underline),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // --- Main Build Method ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        title: const Text('Queries Report Dashboard 📊'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildReportHeader(),
            _buildQuickStatsRow(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildChartCard(
                    'Query Volume by Category',
                    _buildQueriesByCategoryChart(),
                  ),
                  _buildChartCard(
                    'Status Trends Over Time',
                    _buildStatusOverTimeChart(),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Report scheduled for weekly email delivery.')),
                    ),
                    icon: const Icon(Icons.schedule, color: AppTheme.primaryColor),
                    label: const Text('Schedule Weekly Report'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: AppTheme.primaryColor,
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: AppTheme.primaryColor.withOpacity(0.2))),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
      // Actionability: Download Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Downloading Report for $_selectedTimeRange and $_selectedSource...')),
        ),
        icon: const Icon(Icons.download, color: Colors.white),
        label: const Text('Download Report', style: TextStyle(color: Colors.white)),
        backgroundColor: AppTheme.successGradient.first,
      ),
    );
  }
}

// =======================================================
// Main function to run the app (for completeness)
// =======================================================
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Queries Report App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppTheme.primaryColor,
        primarySwatch: MaterialColor(
          AppTheme.primaryColor.value,
          const <int, Color>{
            50: Color(0xFFE3E5E8),
            500: AppTheme.primaryColor,
            900: Color(0xFF071227),
          },
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        cardColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: AppTheme.primaryColor,
        ),
        useMaterial3: true,
      ),
      home: const QueriesReportScreen(),
    );
  }
}