import 'dart:convert';
// import 'package:advanced_todo/enter/main.dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import 'package:shimmer/shimmer.dart';
import 'package:google_generative_ai/google_generative_ai.dart'; // <-- 1. GEMINI IMPORT ADD KELA
// import 'package:ai_hub/main.dart'; // <-- 2. HA IMPORT FIX KELA

class InnovationTrackerScreen extends StatefulWidget {
  const InnovationTrackerScreen({super.key});

  @override
  State<InnovationTrackerScreen> createState() =>
      _InnovationTrackerScreenState();
}

class _InnovationTrackerScreenState extends State<InnovationTrackerScreen> {
  // --- State Variables ---
  bool _isLoading = true;
  final TextEditingController _searchController = TextEditingController();

  // --- API Data Holders ---
  List _allArticles = []; // API varun alela original data
  List _filteredArticles = []; // Search kelenantr dakhvnyasathi
  
  // Pratyek article sathi summary store karu (Key: article link, Value: summary)
  final Map<String, String> _summaries = {};

  @override
  void initState() {
    super.initState();
    // Screen load hotanach news fetch kara
    _fetchInnovationNews();

    // Search bar sathi listener add kara
    _searchController.addListener(_filterNews);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // -----------------------------------------------------------------
  // 1. MAIN API FUNCTION
  // -----------------------------------------------------------------
  Future<void> _fetchInnovationNews() async {
    // API Key checks (FIXED: HuggingFace chya jagi Gemini check kara)
    if (newsDataApiKey == "YOUR_NEWSDATA_API_KEY" ||
        geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") { // <-- 3. API KEY CHECK BADALLA
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("API Error: NewsData.io kiva Gemini key set nahi kela."),
            backgroundColor: Colors.red),
      );
      setState(() => _isLoading = false);
      return;
    }

    setState(() {
      _isLoading = true;
      _allArticles = [];
      _filteredArticles = [];
      _summaries.clear();
    });

    try {
      // Step 1: NewsData.io varun 'latest innovations' shodha
      final articles = await _fetchNews();

      if (articles.isEmpty) {
        if (mounted) setState(() => _isLoading = false);
        return;
      }

      // Step 2: Pratyek article sathi Gemini varun 'summary' generate kara
      for (var article in articles) {
        final description = article['description'] ?? article['content'] ?? "";
        final link = article['link'] ?? "";
        
        if (description.isNotEmpty && link.isNotEmpty) {
          // <-- 4. GEMINI FUNCTION CALL KELA
          String summary = await _fetchGeminiSummary(description); 
          if (mounted) {
            setState(() {
              // Summary map madhe add kara
              _summaries[link] = summary;
            });
          }
        }
      }

      if (mounted) {
        setState(() {
          _allArticles = articles;
          _filteredArticles = articles; // Suruvatila saglya news dakhva
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text("Failed to fetch news: $e"),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  // -----------------------------------------------------------------
  // 2. API HELPER FUNCTIONS
  // -----------------------------------------------------------------

  /// NewsData.io API - Latest innovation news sathi
  Future<List> _fetchNews() async {
    final query = Uri.encodeComponent(
        'innovation OR "artificial intelligence" OR startup OR technology');
    final url = Uri.parse(
        'https://newsdata.io/api/1/news?apikey=$newsDataApiKey&q=$query&language=en&size=10'); // 10 news gheu

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return (json.decode(response.body)['results'] ?? []) as List;
      }
    } catch (e) {
      // Error
    }
    return [];
  }

  /// -----------------------------------------------------------------
  /// 3. NAVIN GEMINI FUNCTION (HuggingFace chya jagi)
  /// -----------------------------------------------------------------
  Future<String> _fetchGeminiSummary(String textToSummarize) async {
    // Key check (Double check)
    if (geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") {
      return "Gemini API key is not set.";
    }

    try {
      final model = GenerativeModel(
        model: 'gemini-2.5-flash',
        apiKey: geminiApiKey,
      );

      // Gemini sathi changla prompt
      final prompt =
          "Summarize this article in one short sentence (less than 30 words): \"$textToSummarize\"";
      
      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);

      if (response.text != null && response.text!.isNotEmpty) {
        return response.text!;
      } else {
        return "Gemini could not summarize.";
      }
    } catch (e) {
      return "Gemini API Error."; // Error dakhva
    }
  }


  /// URL Launcher - "Read More" sathi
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
  // 4. FILTER / SEARCH FUNCTION (Ha tumcha code aahe, barobar aahe)
  // -----------------------------------------------------------------
  void _filterNews() {
    final query = _searchController.text.toLowerCase();
    if (query.isEmpty) {
      setState(() {
        _filteredArticles = _allArticles; // Query nsel tar saglya news dakhva
      });
    } else {
      setState(() {
        _filteredArticles = _allArticles.where((article) {
          final title = (article['title'] ?? "").toLowerCase();
          final summary = (_summaries[article['link']] ?? "").toLowerCase();
          return title.contains(query) || summary.contains(query);
        }).toList();
      });
    }
  }

  // -----------------------------------------------------------------
  // 5. BUILD METHOD (UI)
  // -----------------------------------------------------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upcoming Innovations")),
      body: Column(
        children: [
          // --- Search Bar ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Filter by topic or keyword...",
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

          // --- Output List ---
          Expanded(
            child: _isLoading
                ? _buildLoadingShimmer()
                : _filteredArticles.isEmpty
                    ? Center(
                        child: Text(
                          _allArticles.isEmpty
                              ? "Failed to load news. (Check NewsData API Key)"
                              : "No news found matching your search.",
                          textAlign: TextAlign.center,
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        itemCount: _filteredArticles.length,
                        itemBuilder: (context, index) {
                          final article = _filteredArticles[index];
                          final link = article['link'] ?? "";
                          // Summary bhetli nasel tar "Loading..." dakhva
                          final summary = _summaries[link] ?? "Loading AI summary...";
                          
                          return _buildNewsCard(
                            title: article['title'] ?? "No Title",
                            summary: summary,
                            date: article['pubDate'] ?? "",
                            link: link,
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  // -----------------------------------------------------------------
  // 6. UI HELPER WIDGETS
  // -----------------------------------------------------------------

  /// Pratyek news sathi attractive card
  Widget _buildNewsCard({
    required String title,
    required String summary,
    required String date,
    required String link,
  }) {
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
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w600, color: kPrimaryColor),
            ),
            const SizedBox(height: 4),
            Text(
              date.split(' ')[0], // Fakt date dakhva (e.g., "2025-11-03")
              style: const TextStyle(fontSize: 12, color: kTextColor, fontWeight: FontWeight.w500),
            ),
            const Divider(height: 24),
            Text(
              "AI Summary:",
              style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.grey.shade800),
            ),
            const SizedBox(height: 4),
            Text(
              summary,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, fontStyle: FontStyle.italic),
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

  /// Loading Shimmer UI
  Widget _buildLoadingShimmer() {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        itemCount: 5,
        itemBuilder: (context, index) => Container(
          height: 180,
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
      ),
    );
  }
}