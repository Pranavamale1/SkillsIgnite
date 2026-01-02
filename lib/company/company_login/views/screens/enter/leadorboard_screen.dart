// import 'package:advanced_todo/enter/main.dart';

// import 'dart.async';
import 'dart:convert';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shimmer/shimmer.dart';
// import 'package:ai_hub/main.dart'; // Aplya Colors, API Keys, ani Helper Widgets sathi

class InnovationLeaderboardScreen extends StatefulWidget {
  const InnovationLeaderboardScreen({super.key});

  @override
  State<InnovationLeaderboardScreen> createState() =>
      _InnovationLeaderboardScreenState();
}

class _InnovationLeaderboardScreenState
    extends State<InnovationLeaderboardScreen> {
  // --- State Variables ---
  bool _isViewingIndustries = true; // Toggle sathi
  bool _isLoading = true;
  String _errorMessage = "";

  // --- API Data Holders ---
  // Apan data Map madhe store karu (e.g., {'FinTech': 120, 'HealthTech': 90})
  Map<String, int> _industryData = {};
  Map<String, int> _toolData = {};

  String _industryChartUrl = "";
  String _toolChartUrl = "";

  // Leaderboard sathi industries ani tools chi list
  final List<String> _industriesToTrack = ["HealthTech", "FinTech", "EdTech", "AI"];
  final Map<String, String> _toolsToTrack = {
    "Flutter": "flutter/flutter",
    "React": "facebook/react",
    "TensorFlow": "tensorflow/tensorflow",
    "PyTorch": "pytorch/pytorch",
  };

  @override
  void initState() {
    super.initState();
    // Screen load hotanach donhi leaderboard data fetch kara
    _fetchLeaderboardData();
  }

  // -----------------------------------------------------------------
  // 1. MAIN API FUNCTION
  // -----------------------------------------------------------------
  Future<void> _fetchLeaderboardData() async {
    setState(() {
      _isLoading = true;
      _errorMessage = "";
    });

    // API Key checks
    if (newsDataApiKey == "YOUR_NEWSDATA_API_KEY") {
       setState(() {
         _isLoading = false;
         _errorMessage = "API Error: NewsData.io Key set kelela nahi.";
       });
      return;
    }

    try {
      // Donhi data (Industry ani Tools) ekach veli (parallel) fetch karu
      final results = await Future.wait([
        _fetchIndustryData(), // NewsData.io calls
        _fetchToolData(),     // GitHub API calls
      ]);

      final industryData = results[0] as Map<String, int>;
      final toolData = results[1] as Map<String, int>;

      // Data bhetlyavar, charts generate kara
      final industryChart = _generateChartUrl(
        data: industryData,
        title: "Top Industries by Innovation News",
        label: "News Articles",
      );
      final toolChart = _generateChartUrl(
        data: toolData,
        title: "Top Tools by Developer Adoption (GitHub Stars)",
        label: "Stars",
      );

      // Sagla data state madhe set kara
      if (mounted) {
        setState(() {
          _industryData = industryData;
          _toolData = toolData;
          _industryChartUrl = industryChart;
          _toolChartUrl = toolChart;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoading = false;
          _errorMessage = "Failed to load leaderboard: $e";
        });
      }
    }
  }

  // -----------------------------------------------------------------
  // 2. API HELPER FUNCTIONS
  // -----------------------------------------------------------------

  /// NewsData.io API - Pratyek industry sathi TOTAL results fetch karto
  Future<Map<String, int>> _fetchIndustryData() async {
    Map<String, int> industryCounts = {};
    
    // Pratyek industry sathi ek vegla API call kara
    for (String industry in _industriesToTrack) {
      final query = Uri.encodeComponent('$industry innovation');
      final url = Uri.parse(
          'https://newsdata.io/api/1/news?apikey=$newsDataApiKey&q=$query&language=en');

      try {
        final response = await http.get(url);
        if (response.statusCode == 200) {
          // Apan fakt total results cha count gheu
          industryCounts[industry] = json.decode(response.body)['totalResults'] ?? 0;
        } else {
          industryCounts[industry] = 0;
        }
      } catch (e) {
        industryCounts[industry] = 0;
      }
    }
    // Data sort karu (Highest first)
    return Map.fromEntries(industryCounts.entries.toList()
      ..sort((e1, e2) => e2.value.compareTo(e1.value)));
  }

  /// GitHub API - Pratyek tool sathi total stars fetch karto
  Future<Map<String, int>> _fetchToolData() async {
    Map<String, int> toolCounts = {};
    
    // Pratyek tool sathi ek vegla API call kara
    for (String toolName in _toolsToTrack.keys) {
      final repoPath = _toolsToTrack[toolName];
      final url = Uri.parse('https://api.github.com/repos/$repoPath');
      
      try {
        final response = await http.get(url, headers: {
          'Accept': 'application/vnd.github.v3+json',
        });
        if (response.statusCode == 200) {
          // Apan fakt 'stargazers_count' gheu
          toolCounts[toolName] = json.decode(response.body)['stargazers_count'] ?? 0;
        } else {
          toolCounts[toolName] = 0;
        }
      } catch (e) {
        toolCounts[toolName] = 0;
      }
    }
     // Data sort karu (Highest first)
    return Map.fromEntries(toolCounts.entries.toList()
      ..sort((e1, e2) => e2.value.compareTo(e1.value)));
  }

  /// QuickChart.io - Dynamic Bar Chart banavto
  String _generateChartUrl({
    required Map<String, int> data,
    required String title,
    required String label,
  }) {
    if (data.isEmpty) return "";

    final labels = data.keys.map((e) => "'$e'").toList();
    final values = data.values.toList();

    // Horizontal Bar chart banvu
    final chartConfig = """
    {
      type: 'horizontalBar',
      data: {
        labels: $labels,
        datasets: [{
          label: '$label',
          data: $values,
          backgroundColor: ['$kPrimaryColor', '$kSecondaryColor', '$kAccentColor', '#FF6384', '#FFCE56']
        }]
      },
      options: {
        title: { display: true, text: '$title', fontSize: 16, fontColor: '#333' },
        legend: { display: false },
        scales: {
          xAxes: [{ ticks: { beginAtZero: true } }]
        }
      }
    }
    """;

    final encodedConfig = Uri.encodeComponent(chartConfig.replaceAll("\n", ""));
    return 'https://quickchart.io/chart?c=$encodedConfig&width=500&height=300&backgroundColor=transparent';
  }

  // -----------------------------------------------------------------
  // 3. BUILD METHOD (UI)
  // -----------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Industry Innovation Leaderboard")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Toggle Buttons ---
            ToggleButtons(
              isSelected: [_isViewingIndustries, !_isViewingIndustries],
              onPressed: (index) {
                setState(() {
                  _isViewingIndustries = (index == 0);
                });
              },
              borderRadius: BorderRadius.circular(10),
              selectedColor: Colors.white,
              fillColor: kPrimaryColor, // Selected color
              color: kPrimaryColor, // Unselected color
              selectedBorderColor: kPrimaryColor,
              borderColor: kPrimaryColor,
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.business_center),
                      SizedBox(width: 8),
                      Text("Industries"),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.build_circle),
                      SizedBox(width: 8),
                      Text("Tools"),
                    ],
                  ),
                ),
              ],
            ),
            
            // --- Output Section ---
            if (_isLoading)
              _buildLoadingShimmer()
            else if (_errorMessage.isNotEmpty)
              Center(child: Padding(padding: const EdgeInsets.all(32.0), child: Text(_errorMessage, style: const TextStyle(color: Colors.red))))
            else
              _buildResults(),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------------------
  // 4. UI HELPER WIDGETS
  // -----------------------------------------------------------------

  /// Results (Chart ani List) dakhavnara widget
  Widget _buildResults() {
    // Current view pramane data select kara
    final chartUrl = _isViewingIndustries ? _industryChartUrl : _toolChartUrl;
    final dataMap = _isViewingIndustries ? _industryData : _toolData;
    final valueLabel = _isViewingIndustries ? "Articles" : "Stars";

    if (chartUrl.isEmpty || dataMap.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(48.0),
          child: Text("No data found for this category.", textAlign: TextAlign.center),
        ),
      );
    }
    
    return Column(
      children: [
        // --- 1. Chart Section ---
        const SectionTitle(title: "Leaderboard Chart"),
        _buildChartCard(chartUrl),
        
        // --- 2. List Section ---
        const SectionTitle(title: "Leaderboard Details"),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dataMap.length,
          itemBuilder: (context, index) {
            String name = dataMap.keys.elementAt(index);
            int value = dataMap.values.elementAt(index);
            return _buildLeaderboardItem(
              rank: index + 1,
              name: name,
              value: "$value $valueLabel",
            );
          },
        ),
      ],
    );
  }

  /// QuickChart Card
  Widget _buildChartCard(String chartUrl) {
    return Card(
      elevation: 2,
      shadowColor: kPrimaryColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.antiAlias,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.network(
          chartUrl,
          fit: BoxFit.contain,
          errorBuilder: (c, e, s) => const Center(child: Text("Failed to load chart")),
          loadingBuilder: (c, child, progress) => (progress == null)
              ? child
              : const Center(child: CircularProgressIndicator(color: kPrimaryColor)),
        ),
      ),
    );
  }

  /// Pratyek Leaderboard item sathi List Tile
  Widget _buildLeaderboardItem(
      {required int rank, required String name, required String value}) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          // Top 3 sathi vegla color
          backgroundColor:
              rank <= 3 ? kPrimaryColor.withOpacity(0.8) : Colors.grey.shade400,
          child: Text(
            "$rank",
            style: const TextStyle(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        trailing: Text(
          value,
          style: const TextStyle(
              color: kSecondaryColor, fontWeight: FontWeight.bold, fontSize: 15),
        ),
      ),
    );
  }

  /// Loading Shimmer UI
  Widget _buildLoadingShimmer() {
    return Column(
      children: [
        const SectionTitle(title: "..."), // Shimmer title
        buildShimmerBox(height: 300), // Chart
        const SizedBox(height: 24),
        const SectionTitle(title: "..."), // Shimmer title
        buildShimmerBox(height: 70), // List Item 1
        const SizedBox(height: 8),
        buildShimmerBox(height: 70), // List Item 2
        const SizedBox(height: 8),
        buildShimmerBox(height: 70), // List Item 3
      ],
    );
  }
}