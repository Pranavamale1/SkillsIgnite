import 'dart:convert';

import 'dart:math'; // Random feasibility sathi

// import 'package:advanced_todo/enter/main.dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';

import 'package:google_generative_ai/google_generative_ai.dart';

import 'package:http/http.dart' as http;

import 'package:shimmer/shimmer.dart';

import 'package:dropdown_button2/dropdown_button2.dart';

// import 'package:ai_hub/main.dart'; // Aplya Colors, API Keys, ani Helper Widgets sathi



class MarketGapFinderScreen extends StatefulWidget {

  const MarketGapFinderScreen({super.key});



  @override

  State<MarketGapFinderScreen> createState() => _MarketGapFinderScreenState();

}



class _MarketGapFinderScreenState extends State<MarketGapFinderScreen> {

  // --- State Variables ---

  final List<String> _industries = ["Education", "Health", "Finance", "AI", "Cloud"];

  String? _selectedIndustry = "Education";

  bool _isLoading = false;



  // --- API Data Holder ---

  List _allMarketGaps = []; // API varun alela original data

  List _filteredMarketGaps = []; // Search kelenantr dakhvnyasathi

  final Random _random = Random();



  // --- Search Controller ---

  final TextEditingController _searchController = TextEditingController();



  @override

  void initState() {

    super.initState();

    // Search bar sathi listener add kara

    _searchController.addListener(_filterGaps);

  }



  @override

  void dispose() {

    _searchController.dispose();

    super.dispose();

  }



  // -----------------------------------------------------------------

  // 1. MAIN API FUNCTION

  // -----------------------------------------------------------------

  Future<void> _findMarketGaps() async {

    if (_selectedIndustry == null) return;

    

    // API Key checks (FIXED: HuggingFace chya jagi Gemini check kara)

    if (newsDataApiKey == "YOUR_NEWSDATA_API_KEY" ||

        geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(

            content: Text("API Error: NewsData.io kiva Gemini key set nahi kela."),

            backgroundColor: Colors.red),

      );

      return;

    }



    setState(() {

      _isLoading = true;

      _allMarketGaps.clear(); // Old results clear kara

      _filteredMarketGaps.clear();

      _searchController.clear();

    });



    try {

      // Step 1: NewsData.io varun 'problems' shodha

      final articles = await _fetchIndustryProblems(_selectedIndustry!);



      if (articles.isEmpty) {

        if (mounted) setState(() => _isLoading = false);

        return; // Problems bhetle nahit

      }



      // Step 2: Pratyek problem sathi Gemini varun 'AI idea' generate kara

      List generatedGaps = []; // Temporary list

      for (var article in articles) {

        String problemStatement = article['title'] ?? "No title";

        if (problemStatement.isNotEmpty) {

          String aiIdea = await _fetchAIdea(problemStatement);

          

          generatedGaps.add({

            'problem': problemStatement,

            'idea': aiIdea,

            // Feasibility score (API nasta, visual sathi random generate karu)

            'feasibility': 0.5 + _random.nextDouble() * 0.45, // 50% to 95%

          });

        }

      }



      if (mounted) {

        setState(() {

          _allMarketGaps = generatedGaps;

          _filteredMarketGaps = _allMarketGaps; // Suruvatila sagla data dakhva

          _isLoading = false;

        });

      }

    } catch (e) {

      if (mounted) {

        setState(() => _isLoading = false);

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(

              content: Text("Failed to find gaps: $e"),

              backgroundColor: Colors.red),

        );

      }

    }

  }



  // -----------------------------------------------------------------

  // 2. API HELPER FUNCTIONS

  // -----------------------------------------------------------------



  /// NewsData.io API - Industry problems/challenges shodhto

  Future<List> _fetchIndustryProblems(String industry) async {

    // Query thodi specific karu (problems/gaps/challenges)

    final query = Uri.encodeComponent(

        '$industry industry challenges OR $industry market gap OR $industry problems');

    // Fakt 3-4 news gheu

    final url = Uri.parse(

        'https://newsdata.io/api/1/news?apikey=$newsDataApiKey&q=$query&language=en&size=3');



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



  /// 3. Gemini API - AI Idea generation sathi (FIXED)

  Future<String> _fetchAIdea(String problemStatement) async {

    // API Key check

    if (geminiApiKey == "YOUR_GEMINI_API_KEY_HERE") {

      return "Gemini API key is not set in main.dart";

    }



    try {

      // Model initialize kara

      final model = GenerativeModel(

        model: 'gemini-2.5-flash', // FIXED: Valid model name

        apiKey: geminiApiKey,

      );



      // Gemini sathi changla prompt banvuya

      final prompt =

          "Generate a concise, creative startup idea (less than 20 words) to solve this specific problem: \"$problemStatement\"";



      final content = [Content.text(prompt)];



      // API la call kara

      final response = await model.generateContent(content);



      // Response check kara ani text return kara

      if (response.text != null && response.text!.isNotEmpty) {

        return response.text!;

      } else {

        return "Gemini could not generate an idea.";

      }

    } catch (e) {

      // Error handling

      return "Gemini API error: ${e.toString()}";

    }

  }

  

  // -----------------------------------------------------------------

  // 4. FILTER / SEARCH FUNCTION (NEW)

  // -----------------------------------------------------------------

  void _filterGaps() {

    final query = _searchController.text.toLowerCase();

    if (query.isEmpty) {

      setState(() {

        _filteredMarketGaps = _allMarketGaps; // Query nsel tar sagla data dakhva

      });

    } else {

      setState(() {

        _filteredMarketGaps = _allMarketGaps.where((gap) {

          final problem = (gap['problem'] ?? "").toLowerCase();

          final idea = (gap['idea'] ?? "").toLowerCase();

          return problem.contains(query) || idea.contains(query);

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

      appBar: AppBar(title: const Text("Market Gap & AI Innovation Ideas")),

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

                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [

                    const Text("Select Industry", style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15)),

                    const SizedBox(height: 8),

                    // --- Dropdown ---

                    DropdownButtonHideUnderline(

                      child: DropdownButton2<String>(

                        isExpanded: true,

                        hint: const Text('Select Domain'),

                        value: _selectedIndustry,

                        items: _industries.map((String item) => DropdownMenuItem<String>(

                          value: item,

                          child: Text(item, style: const TextStyle(fontSize: 14, color: kTextColor)),

                        )).toList(),

                        onChanged: (String? value) {

                          setState(() { _selectedIndustry = value; });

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

                    

                    // --- Search Bar (NEW) ---

                    TextField(

                      controller: _searchController,

                      decoration: InputDecoration(

                        hintText: "Filter results by keyword...",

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

                    const SizedBox(height: 16),



                    // --- Button ---

                    GradientButton(

                      text: "Find Gaps",

                      icon: Icons.psychology_rounded,

                      onPressed: _findMarketGaps,

                      isLoading: _isLoading,

                    ),

                  ],

                ),

              ),

            ),

            

            // --- Output Section ---

            if (_isLoading)

              _buildLoadingShimmer()

            else if (_allMarketGaps.isEmpty) // Check source list

              const Center(

                child: Padding(

                  padding: EdgeInsets.all(48.0),

                  child: Text("Select an industry and click 'Find Gaps' to see results.", textAlign: TextAlign.center),

                ))

            else

              _buildResults(), // Results dakhva

          ],

        ),

      ),

    );

  }



  // -----------------------------------------------------------------

  // 6. UI HELPER WIDGETS

  // -----------------------------------------------------------------



  /// Results (list) dakhavnara widget

  Widget _buildResults() {

    // Jar filter kelyanantar kahi milala nahi tar

    if (_filteredMarketGaps.isEmpty && _allMarketGaps.isNotEmpty) {

      return const Center(

        child: Padding(

          padding: EdgeInsets.all(48.0),

          child: Text("No results found matching your filter.", textAlign: TextAlign.center),

        ),

      );

    }

    

    return Column(

      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        const SectionTitle(title: "AI-Generated Opportunities"),

        ListView.builder(

          shrinkWrap: true,

          physics: const NeverScrollableScrollPhysics(),

          itemCount: _filteredMarketGaps.length, // Filtered list vapra

          itemBuilder: (context, index) {

            final gap = _filteredMarketGaps[index]; // Filtered list vapra

            return _buildGapCard(

              problem: gap['problem'],

              idea: gap['idea'],

              feasibility: gap['feasibility'],

            );

          },

        ),

      ],

    );

  }



  /// Pratyek "Gap" sathi attractive card

  Widget _buildGapCard(

      {required String problem,

      required String idea,

      required double feasibility}) {

    return Card(

      elevation: 2,

      shadowColor: kPrimaryColor.withOpacity(0.1),

      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

      margin: const EdgeInsets.only(bottom: 16),

      child: Padding(

        padding: const EdgeInsets.all(16.0),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // --- Problem ---

            Text(

              "PROBLEM STATEMENT:",

              style: TextStyle(

                  fontSize: 12,

                  fontWeight: FontWeight.w700,

                  color: Colors.red.shade700,

                  letterSpacing: 0.5),

            ),

            const SizedBox(height: 4),

            Text(problem, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),

            const Divider(height: 24),

            

            // --- Idea ---

            Text(

              "AI-SUGGESTED IDEA:",

              style: TextStyle(

                  fontSize: 12,

                  fontWeight: FontWeight.w700,

                  color: Colors.green.shade700,

                  letterSpacing: 0.5),

            ),

            const SizedBox(height: 4),

            Text(idea, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),

            const SizedBox(height: 16),

            

            // --- Feasibility ---

            Text(

                "Feasibility Score: ${(feasibility * 100).toStringAsFixed(0)}%",

                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),

            const SizedBox(height: 6),

            ClipRRect(

              borderRadius: BorderRadius.circular(10),

              child: LinearProgressIndicator(

                value: feasibility,

                minHeight: 10,

                backgroundColor: Colors.grey.shade300,

                // Gradient progress bar

                valueColor: const AlwaysStoppedAnimation<Color>(kAccentColor),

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

      child: Column(

        children: [

          const SectionTitle(title: "..."), // Shimmer title

          buildShimmerBox(height: 170), // Card 1

          const SizedBox(height: 16),

          buildShimmerBox(height: 170), // Card 2

          const SizedBox(height: 16),

          buildShimmerBox(height: 170), // Card 3

        ],

      ),

    );

  }

}