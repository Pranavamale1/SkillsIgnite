import 'dart:convert';

import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;

import 'package:url_launcher/url_launcher.dart';

import 'package:shimmer/shimmer.dart';

import 'package:google_generative_ai/google_generative_ai.dart'; // <-- 1. GEMINI IMPORT ADD KELA

// import 'package:ai_hub/main.dart'; // <-- 2. HA IMPORT FIX KELA



class CompetitorAnalysisScreen extends StatefulWidget {

  const CompetitorAnalysisScreen({super.key});



  @override

  State<CompetitorAnalysisScreen> createState() =>

      _CompetitorAnalysisScreenState();

}



class _CompetitorAnalysisScreenState extends State<CompetitorAnalysisScreen> {

  // --- State Variables ---

  final TextEditingController _competitorController = TextEditingController();

  final TextEditingController _searchController = TextEditingController(); // <-- 3. SEARCH SATHI NAVIN CONTROLLER

  bool _isLoading = false;

  bool _hasSearched = false;



  // --- API Data Holders (Filter sathi badalle) ---

  List _allCompetitorNews = [];

  List _allCompetitorRepos = [];

  List _filteredCompetitorNews = [];

  List _filteredCompetitorRepos = [];

  String _aiSummary = "";

  String _chartUrl = "";

  String _analyzedName = "";



  @override

  void initState() {

    super.initState();

    // Search bar sathi listener add kara

    _searchController.addListener(_filterResults);

  }



  @override

  void dispose() {

    _competitorController.dispose();

    _searchController.dispose(); // <-- Search controller la dispose kara

    super.dispose();

  }



  // -----------------------------------------------------------------

  // 1. MAIN API FUNCTION

  // -----------------------------------------------------------------

  Future<void> _analyzeCompetitor() async {

    final String competitorName = _competitorController.text.trim();

    if (competitorName.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(content: Text("Please enter a competitor name.")),

      );

      return;

    }



    // API Key checks (FIXED: HuggingFace chya jagi Gemini check kara)

    if (newsDataApiKey == "YOUR_NEWSDATA_API_KEY" ||

        geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") { // <-- 4. API KEY CHECK BADALLA

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

            content: Text("API Error: NewsData.io kiva Gemini key set nahi kela."),

            backgroundColor: Colors.red),

      );

      return;

    }

    

    // UI update kara

    FocusScope.of(context).unfocus(); // Keyboard hide kara

    setState(() {

      _isLoading = true;

      _hasSearched = true;

      _analyzedName = competitorName;

      // Sagla data reset kara

      _allCompetitorNews = [];

      _allCompetitorRepos = [];

      _filteredCompetitorNews = [];

      _filteredCompetitorRepos = [];

      _searchController.clear();

      _aiSummary = "";

      _chartUrl = "";

    });



    try {

      // Donhi APIs (News ani GitHub) ekach veli (parallel) call karu

      final results = await Future.wait([

        _fetchCompetitorNews(competitorName),

        _fetchCompetitorRepos(competitorName),

      ]);



      final news = results[0] as List;

      final repos = results[1] as List;



      // Data bhetlyavar, pudhche APIs call kara

      String summary = "No data found to summarize.";

      String chart = "";



      if (news.isNotEmpty || repos.isNotEmpty) {

        // Step 3: Repos varun QuickChart URL generate kara

        chart = _generateChartUrl(repos);



        // Step 4: News ani Repos varun Gemini summary generate kara

        summary = await _fetchAISummary(competitorName, news, repos); // <-- 5. GEMINI FUNCTION CALL KELA

      }

      

      // Step 5: Sagla data state madhe set kara

      if (mounted) {

        setState(() {

          _allCompetitorNews = news;

          _allCompetitorRepos = repos;

          _filteredCompetitorNews = news; // Suruvatila sagla data dakhva

          _filteredCompetitorRepos = repos; // Suruvatila sagla data dakhva

          _aiSummary = summary;

          _chartUrl = chart;

          _isLoading = false;

        });

      }

    } catch (e) {

      if (mounted) {

        setState(() => _isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(

              content: Text("Failed to analyze: $e"),

              backgroundColor: Colors.red),

        );

      }

    }

  }



  // -----------------------------------------------------------------

  // 2. API HELPER FUNCTIONS

  // -----------------------------------------------------------------



  /// NewsData.io API - Competitor chi news shodhto

  Future<List> _fetchCompetitorNews(String name) async {

    // Query jast specific banvuya

    final query = Uri.encodeComponent('"$name" AND (innovation OR ai OR tech)');

    final url = Uri.parse(

        'https://newsdata.io/api/1/news?apikey=$newsDataApiKey&q=$query&language=en&size=5'); // 5 news gheu



    try {

      final response = await http.get(url);

      if (response.statusCode == 200) {

        return (json.decode(response.body)['results'] ?? []) as List;

      }

    } catch (e) { /* Fail silently */ }

    return [];

  }



  /// GitHub API - Competitor che repos shodhto

  Future<List> _fetchCompetitorRepos(String name) async {

    final query = Uri.encodeComponent('user:$name OR topic:$name');

    final url = Uri.parse(

        'https://api.github.com/search/repositories?q=$query&sort=stars&order=desc&per_page=5'); // 5 repos gheu

    

    try {

      final response = await http.get(url, headers: {

        'Accept': 'application/vnd.github.v3+json',

      });

      if (response.statusCode == 200) {

        return (json.decode(response.body)['items'] ?? []) as List;

      }

    } catch (e) { /* Fail silently */ }

    return [];

  }



  /// -----------------------------------------------------------------

  /// 3. NAVIN GEMINI FUNCTION (HuggingFace chya jagi)

  /// -----------------------------------------------------------------

  Future<String> _fetchAISummary(String name, List news, List repos) async {

    if (geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") {

      return "Gemini API key is not set.";

    }



    // Sagla data ektra karun ek changla prompt banvu

    String newsText = news.isEmpty

        ? "No recent news found. "

        : "Recent News: " + news.map((n) => n['title']).join(". ");

        

    String repoText = repos.isEmpty

        ? "No public repositories found. "

        : "Public Repositories: " + repos.map((r) => "${r['name']} (${r['description'] ?? 'No description'})").join(". ");



    String prompt = "Provide a brief 1-paragraph competitive analysis summary for '$name' based only on this data: $newsText $repoText";



    try {

      final model = GenerativeModel(

        model: 'gemini-2.5-flash',

        apiKey: geminiApiKey,

      );

      

      final content = [Content.text(prompt)];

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





  /// QuickChart.io - Repo activity (language) chart banavto

  String _generateChartUrl(List repos) {

    if (repos.isEmpty) return "";



    Map<String, int> langCounts = {};

    for (var repo in repos) {

      String? lang = repo['language'];

      if (lang != null && lang.isNotEmpty) {

        langCounts[lang] = (langCounts[lang] ?? 0) + 1;

      }

    }

    if (langCounts.isEmpty) return "";



    final labels = langCounts.keys.map((e) => "'$e'").toList();

    final data = langCounts.values.toList();



    // Bar chart banvu

    final chartConfig = """

    {

      type: 'bar',

      data: {

        labels: $labels,

        datasets: [{

          label: 'Languages',

          data: $data,

          backgroundColor: ['$kPrimaryColor', '$kSecondaryColor', '$kAccentColor', '#FF6384', '#FFCE56']

        }]

      },

      options: {

        title: { display: true, text: 'Repo Language Distribution', fontSize: 16, fontColor: '#333' },

        legend: { display: false }

      }

    }

    """;



    final encodedConfig = Uri.encodeComponent(chartConfig.replaceAll("\n", ""));

    return 'https://quickchart.io/chart?c=$encodedConfig&width=500&height=300&backgroundColor=transparent';

  }



  /// URL Launcher

  Future<void> _launchUrl(String url) async {

    try {

      final uri = Uri.parse(url);

      if (await canLaunchUrl(uri)) {

        await launchUrl(uri, mode: LaunchMode.externalApplication);

      }

    } catch (e) { /* Error */ }

  }



  // -----------------------------------------------------------------

  // 4. FILTER / SEARCH FUNCTION (NAVIN ADD KELA)

  // -----------------------------------------------------------------

  void _filterResults() {

    final query = _searchController.text.toLowerCase();

    setState(() {

      _filteredCompetitorNews = _allCompetitorNews.where((news) {

        final title = (news['title'] ?? "").toLowerCase();

        final description = (news['description'] ?? "").toLowerCase();

        return title.contains(query) || description.contains(query);

      }).toList();

      

      _filteredCompetitorRepos = _allCompetitorRepos.where((repo) {

        final name = (repo['name'] ?? "").toLowerCase();

        final description = (repo['description'] ?? "").toLowerCase();

        return name.contains(query) || description.contains(query);

      }).toList();

    });

  }



  // -----------------------------------------------------------------

  // 5. BUILD METHOD (UI)

  // -----------------------------------------------------------------

  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(title: const Text("Competitor Intelligence")),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16.0),

        child: Column(

          children: [

            // --- Input Section ---

            Card(

              elevation: 3,

              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),

              child: Padding(

                padding: const EdgeInsets.all(16.0),

                child: Column(

                  children: [

                    TextField(

                      controller: _competitorController,

                      decoration: InputDecoration(

                        labelText: "Enter competitor name (e.g., Infosys, Google)",

                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

                        prefixIcon: const Icon(Icons.business, color: kPrimaryColor),

                      ),

                      onSubmitted: (_) => _analyzeCompetitor(),

                    ),

                    const SizedBox(height: 16),

                    GradientButton(

                      text: "Analyze",

                      icon: Icons.analytics_rounded,

                      onPressed: _analyzeCompetitor,

                      isLoading: _isLoading,

                    ),

                  ],

                ),

              ),

            ),

            

            // --- Output Section ---

            if (_isLoading)

              _buildLoadingShimmer()

            else if (!_hasSearched)

              _buildInitialMessage()

            else

              _buildResults(),

          ],

        ),

      ),

    );

  }



  // -----------------------------------------------------------------

  // 6. UI HELPER WIDGETS

  // -----------------------------------------------------------------

  

  /// Suruvaticha message

  Widget _buildInitialMessage() {

    return const Center(

      child: Padding(

        padding: EdgeInsets.all(48.0),

        child: Text(

          "Enter a competitor name to start analysis.",

          textAlign: TextAlign.center,

          style: TextStyle(fontSize: 16, color: Colors.grey),

        ),

      ),

    );

  }



  /// Sagla results dakhavnara main widget

  Widget _buildResults() {

    // Data nsel tar message dakhva

    if (_allCompetitorNews.isEmpty && _allCompetitorRepos.isEmpty) {

      return Center(

        child: Padding(

          padding: const EdgeInsets.all(48.0),

          child: Text(

            "No public innovation data found for '$_analyzedName'.",

            textAlign: TextAlign.center,

            style: const TextStyle(fontSize: 16, color: Colors.grey),

          ),

        ),

      );

    }



    // Data aahe, mhanun results + search bar dakhva

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        SectionTitle(title: "Analysis for '$_analyzedName'"),

        

        // --- 1. AI Summary Card ---

        if (_aiSummary.isNotEmpty)

          _buildSummaryCard(_aiSummary),

        

        // --- 2. NAVIN SEARCH BAR ---

        Padding(

          padding: const EdgeInsets.symmetric(vertical: 16.0),

          child: TextField(

            controller: _searchController,

            decoration: InputDecoration(

              hintText: "Filter news or repos by keyword...",

              prefixIcon: const Icon(Icons.search, color: kPrimaryColor),

              border: OutlineInputBorder(

                borderRadius: BorderRadius.circular(10.0),

                borderSide: BorderSide(color: Colors.grey.shade300),

              ),

              filled: true,

              fillColor: Colors.white,

              contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),

            ),

          ),

        ),



        // --- 3. "No filter results" Message ---

        if (_filteredCompetitorNews.isEmpty && _filteredCompetitorRepos.isEmpty)

          const Center(

            child: Padding(

              padding: EdgeInsets.all(32.0),

              child: Text("No results found matching your filter.", textAlign: TextAlign.center),

            ),

          ),

        

        // --- 4. News List (Filtered) ---

        if (_filteredCompetitorNews.isNotEmpty) ...[

          const SectionTitle(title: "Recent News"),

          ..._filteredCompetitorNews.map((news) => _buildNewsCard(news)).toList(),

        ],

        

        // --- 5. Repos + Chart (Filtered) ---

        if (_filteredCompetitorRepos.isNotEmpty) ...[

          const SectionTitle(title: "Open Source Activity"),

          // Chart filter nahi karat, to sagla data dakhvto

          if (_chartUrl.isNotEmpty) _buildChartCard(_chartUrl), 

          ..._filteredCompetitorRepos.map((repo) => _buildRepoCard(repo)).toList(), // List filter zali

        ],

      ],

    );

  }



  /// AI Summary Card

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



  // -----------------------------------------------------------------

  // 7. ⭐ NAVIN ATTRACTIVE NEWS CARD (UI IMPROVED) ⭐

  // -----------------------------------------------------------------

  Widget _buildNewsCard(Map<String, dynamic> news) {

    final String title = news['title'] ?? "No Title";

    final String date = news['pubDate']?.split(' ')[0] ?? "";

    final String link = news['link'] ?? "";

    // Description/snippet gheu (ani HTML tags kadhu)

    final String snippet = (news['description'] ?? news['snippet'] ?? "No description available.")

                            .replaceAll(RegExp(r'<[^>]*>'), ''); 



    return Card(

      elevation: 2,

      shadowColor: kPrimaryColor.withOpacity(0.1),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(

        padding: const EdgeInsets.all(16.0),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Text(

              title,

              maxLines: 2,

              overflow: TextOverflow.ellipsis,

              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: kPrimaryColor),

            ),

            const SizedBox(height: 4),

            Text(

              date,

              style: const TextStyle(fontSize: 12, color: kTextColor, fontWeight: FontWeight.w500),

            ),

            const Divider(height: 20),

            Text(

              snippet,

              maxLines: 3,

              overflow: TextOverflow.ellipsis,

              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4),

            ),

            const SizedBox(height: 12),

            Align(

              alignment: Alignment.centerRight,

              child: TextButton(

                child: const Text("Read More", style: TextStyle(color: kSecondaryColor, fontWeight: FontWeight.bold)),

                onPressed: () => _launchUrl(link),

              ),

            ),

          ],

        ),

      ),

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

  

  /// GitHub Repo Card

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

              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: kPrimaryColor),

            ),

            const SizedBox(height: 8),

            Row(

              children: [

                const Icon(Icons.star_border, size: 18, color: Colors.amber),

                const SizedBox(width: 4),

                Text("${repo['stargazers_count'] ?? 0} Stars", style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),

                const SizedBox(width: 16),

                CircleAvatar(radius: 5, backgroundColor: kAccentColor),

                const SizedBox(width: 6),

                Text(repo['language'] ?? 'N/A', style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),

              ],

            ),

            const SizedBox(height: 12),

            Align(

              alignment: Alignment.centerRight,

              child: TextButton(

                child: const Text("View on GitHub", style: TextStyle(color: kSecondaryColor, fontWeight: FontWeight.bold)),

                onPressed: () => _launchUrl(repo['html_url']),

              ),

            ),

          ],

        ),

      ),

    );

  }



  /// Loading Shimmer UI

  Widget _buildLoadingShimmer() {

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        const SectionTitle(title: "..."), // Shimmer title

        buildShimmerBox(height: 100), // Summary Card

        const SizedBox(height: 24),

        const SectionTitle(title: "..."), // Shimmer title

        buildShimmerBox(height: 150), // News Card

        const SizedBox(height: 12),

        buildShimmerBox(height: 150), // News Card

        const SizedBox(height: 24),

        const SectionTitle(title: "..."), // Shimmer title

        buildShimmerBox(height: 200), // Chart

        const SizedBox(height: 12),

        buildShimmerBox(height: 100), // Repo Card

      ],

    );

  }

}