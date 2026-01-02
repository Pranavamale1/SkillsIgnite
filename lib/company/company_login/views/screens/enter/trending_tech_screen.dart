import 'dart:convert';
// import 'package:advanced_todo/enter/main./dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:shimmer/shimmer.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:google_generative_ai/google_generative_ai.dart'; // <-- 1. GEMINI IMPORT ADD KELA
// import 'package:ai_hub/main.dart'; // <-- 2. HA IMPORT FIX KELA

class TrendingTechScreen extends StatefulWidget {
  const TrendingTechScreen({super.key});

  @override
  State<TrendingTechScreen> createState() => _TrendingTechScreenState();
}

class _TrendingTechScreenState extends State<TrendingTechScreen> {
  // --- State Variables ---
  final List<String> _domains = ["AI", "Cloud", "FinTech", "HealthTech", "EdTech"];
  String? _selectedDomain = "AI";
  bool _isLoading = true; // App start hotana direct load karu

  // --- API Data Holders ---
  List _repositories = [];
  String _chartUrl = "";
  String _techTrendSummary = "";

  @override
  void initState() {
    super.initState();
    // Screen load hotanach default domain (AI) sathi data fetch kara
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _fetchTrendingTechData();
    });
  }

  // -----------------------------------------------------------------
  // 1. MAIN API FUNCTION
  // -----------------------------------------------------------------
  Future<void> _fetchTrendingTechData() async {
    if (_selectedDomain == null) return;
    
    // API Key check (FIXED: HuggingFace chya jagi Gemini check kara)
    if (geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") { // <-- 3. API KEY CHECK BADALLA
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("API Error: Gemini API Key set kelela nahi."),
            backgroundColor: Colors.red),
      );
      setState(() => _isLoading = false);
      return;
    }

    setState(() {
      _isLoading = true;
      _repositories = []; // Old data clear kara
      _chartUrl = "";
      _techTrendSummary = "";
    });

    try {
      // Step 1: GitHub varun Top Repos fetch kara
      final repos = await _fetchGithubRepos(_selectedDomain!);
      if (repos.isEmpty) {
         if (mounted) setState(() => _isLoading = false);
         return; // Data nasel tar pudhe jau naka
      }

      // Step 2: Repos varun QuickChart URL generate kara
      final chartUrl = _generateChartUrl(repos);

      // Step 3: Repos varun Gemini summary generate kara
      String summary = await _fetchGeminiSummary(repos); // <-- 4. GEMINI FUNCTION CALL KELA

      // Step 4: Sagla data state madhe set kara
      if (mounted) {
        setState(() {
          _repositories = repos;
          _chartUrl = chartUrl;
          _techTrendSummary = summary;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Failed to fetch data: $e"),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  // -----------------------------------------------------------------
  // 2. API HELPER FUNCTIONS
  // -----------------------------------------------------------------

  /// GitHub API - Top 5 repos fetch karto
  Future<List> _fetchGithubRepos(String domain) async {
    final query = Uri.encodeComponent('$domain framework OR $domain library');
    final url = Uri.parse(
        'https://api.github.com/search/repositories?q=$query&sort=stars&order=desc&per_page=5');
    
    try {
      final response = await http.get(url, headers: {
        'Accept': 'application/vnd.github.v3+json',
      });
      if (response.statusCode == 200) {
        return (json.decode(response.body)['items'] ?? []) as List;
      }
    } catch (e) {
      // Error
    }
    return [];
  }

  /// -----------------------------------------------------------------
  /// 3. NAVIN GEMINI FUNCTION (HuggingFace chya jagi)
  /// -----------------------------------------------------------------
  Future<String> _fetchGeminiSummary(List repos) async {
    if (repos.isEmpty) return "No repository data found to summarize.";
    if (geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") {
       return "Gemini API key is not set.";
    }

    // Saglya descriptions ekatra karun summary sathi pathvu
    String longText = "Analyze the key tech trends from these GitHub projects. Provide a 1-sentence summary (less than 30 words): ";
    for (var repo in repos) {
      longText += "${repo['name']}: ${repo['description'] ?? ''}. ";
    }

    try {
      final model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: geminiApiKey,
      );
      
      final content = [Content.text(longText)];
      final response = await model.generateContent(content);

      if (response.text != null && response.text!.isNotEmpty) {
        return response.text!;
      } else {
        return "Gemini could not generate a summary.";
      }
    } catch (e) {
      return "Gemini API Error.";
    }
  }


  /// QuickChart.io - Dynamic Pie Chart banavto
  String _generateChartUrl(List repos) {
    if (repos.isEmpty) return "";

    // Language pramane count karu
    Map<String, int> langCounts = {};
    for (var repo in repos) {
      String? lang = repo['language'];
      if (lang != null && lang.isNotEmpty) {
        langCounts[lang] = (langCounts[lang] ?? 0) + 1;
      }
    }
    if (langCounts.isEmpty) return ""; // Chart sathi data nahi

    final labels = langCounts.keys.map((e) => "'$e'").toList();
    final data = langCounts.values.toList();

    // Chart JSON config
    final chartConfig = """
    {
      type: 'pie',
      data: {
        labels: $labels,
        datasets: [{
          data: $data,
          backgroundColor: ['#4B0082', '#0073FF', '#4FC3F7', '#FF6384', '#FFCE56'],
          borderColor: '#fff',
          borderWidth: 2
        }]
      },
      options: {
        responsive: true,
        plugins: {
          legend: { position: 'right', labels: {fontColor: '#333'} },
          title: { display: true, text: 'Top Languages in $_selectedDomain', fontSize: 16, fontColor: '#333' }
        }
      }
    }
    """;

    final encodedConfig = Uri.encodeComponent(chartConfig.replaceAll("\n", ""));
    return 'https://quickchart.io/chart?c=$encodedConfig&width=500&height=300&backgroundColor=transparent';
  }

  /// URL Launcher - GitHub links sathi
  Future<void> _launchUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Could not launch $url")));
    }
  }

  // -----------------------------------------------------------------
  // 4. BUILD METHOD (UI)
  // -----------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Trending Tech Stack")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Input Section ---
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    DropdownButtonHideUnderline(
                      child: DropdownButton2<String>(
                        isExpanded: true,
                        hint: const Text('Select Domain'),
                        value: _selectedDomain,
                        items: _domains.map((String item) => DropdownMenuItem<String>(
                          value: item,
                          child: Text(item, style: const TextStyle(fontSize: 14, color: kTextColor)),
                        )).toList(),
                        onChanged: (String? value) {
                          setState(() { _selectedDomain = value; });
                        },
                        buttonStyleData: ButtonStyleData(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          height: 50,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.grey.shade300),
                            color: Colors.white,
                          ),
                        ),
                        menuItemStyleData: const MenuItemStyleData(height: 40),
                      ),
                    ),
                    const SizedBox(height: 16),
                    GradientButton(
                      text: "Fetch Trends",
                      icon: Icons.search,
                      onPressed: _fetchTrendingTechData,
                      isLoading: _isLoading,
                    ),
                  ],
                ),
              ),
            ),
            
            // --- Output Section ---
            if (_isLoading)
              _buildLoadingShimmer()
            else if (_repositories.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(48.0),
                  child: Text("No trending repositories found for this domain.", textAlign: TextAlign.center),
                ))
            else
              _buildResults(),
          ],
        ),
      ),
    );
  }

  // -----------------------------------------------------------------
  // 5. UI HELPER WIDGETS
  // -----------------------------------------------------------------

  /// Sagla results dakhavnara main widget
  Widget _buildResults() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // --- 1. AI Summary Card ---
        const SectionTitle(title: "AI Tech Trend Summary"),
        _buildSummaryCard(_techTrendSummary),
        
        // --- 2. Chart Card ---
        if (_chartUrl.isNotEmpty) ...[
          const SectionTitle(title: "Language Distribution"),
          _buildChartCard(_chartUrl),
        ],

        // --- 3. Repo List ---
        const SectionTitle(title: "Top Frameworks & Tools"),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _repositories.length,
          itemBuilder: (context, index) {
            final repo = _repositories[index];
            return _buildRepoCard(repo);
          },
        ),
      ],
    );
  }

  /// AI Summary sathi card
  Widget _buildSummaryCard(String summary) {
    return Card(
      elevation: 2,
      shadowColor: kPrimaryColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.psychology, color: kPrimaryColor, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                summary,
                style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic, color: kTextColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  /// QuickChart sathi card
  Widget _buildChartCard(String chartUrl) {
    return Card(
      elevation: 2,
      shadowColor: kPrimaryColor.withOpacity(0.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      clipBehavior: Clip.antiAlias, // Image la rounded corners denyasathi
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Image.network(
          chartUrl,
          fit: BoxFit.contain,
          errorBuilder: (c, e, s) => const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text("Failed to load chart"),
            )),
          loadingBuilder: (c, child, progress) => (progress == null)
              ? child
              : const Center(
                  child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(color: kPrimaryColor),
                )),
        ),
      ),
    );
  }
  
  /// GitHub Repo sathi card
  Widget _buildRepoCard(Map<String, dynamic> repo) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              repo['name'] ?? 'No Name',
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: kPrimaryColor),
            ),
            const SizedBox(height: 8),
            Text(
              repo['description'] ?? 'No description available.',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
            ),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Stars ani Language
                Row(
                  children: [
                    const Icon(Icons.star_border, size: 18, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text("${repo['stargazers_count'] ?? 0}", style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                    const SizedBox(width: 16),
                    CircleAvatar(radius: 5, backgroundColor: kAccentColor),
                    const SizedBox(width: 6),
                    Text(repo['language'] ?? 'N/A', style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
                  ],
                ),
                // GitHub Button
                TextButton(
                  child: const Text("View on GitHub", style: TextStyle(color: kSecondaryColor, fontWeight: FontWeight.bold)),
                  onPressed: () => _launchUrl(repo['html_url']),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Loading Shimmer UI
  Widget _buildLoadingShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: "..."), // Shimmer title
          buildShimmerBox(height: 80), // Summary Card
          const SizedBox(height: 24),
          const SectionTitle(title: "..."), // Shimmer title
          buildShimmerBox(height: 250), // Chart
          const SizedBox(height: 24),
          const SectionTitle(title: "..."), // Shimmer title
          buildShimmerBox(height: 120), // Repo Card
          const SizedBox(height: 12),
          buildShimmerBox(height: 120), // Repo Card
        ],
      ),
    );
  }
}