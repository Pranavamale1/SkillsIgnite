// import 'package:advanced_todo/enter/main.dart';
import 'package:educourse/company/company_login/views/screens/enter/explore_innovation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
// import 'package:ai_hub/main.dart'; // Aplya Colors ani Theme sathi

class InnovationHubScreen extends StatelessWidget {
  const InnovationHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ------------------------------------------------
      // 🎨 AppBar (Tumchya prompt pramane Gradient sobat)
      // ------------------------------------------------
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                kPrimaryColor,
                kSecondaryColor,
              ], // Dark Purple -> Neon Blue
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text("AI Industry Innovation Hub"),
      ),

      // ------------------------------------------------
      // 📇 Body (5 Animated Cards)
      // ------------------------------------------------
      body: AnimationLimiter(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: AnimationConfiguration.toStaggeredList(
            duration: const Duration(milliseconds: 375),
            // Animation settings
            childAnimationBuilder:
                (widget) => SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
            children: [
              // --- Card 1: Trending Tech ---
              _FeatureCard(
                icon: Icons.data_array_rounded,
                title: "Trending Tech Stack Explorer",
                description: "Discover which frameworks & tools are trending.",
                routeName: '/trendingTech',
                iconColor: Colors.deepPurple,
              ),

              // --- Card 2: Market Gap ---
              _FeatureCard(
                icon: Icons.lightbulb_outline_rounded,
                title: "Market Gap Finder (AI Idea Generator)",
                description:
                    "Find new opportunities and generate AI-driven ideas.",
                routeName: '/marketGapFinder',
                iconColor: Colors.orange.shade700,
              ),

              // --- Card 3: Innovations Tracker ---
              _FeatureCard(
                icon: Icons.rocket_launch_outlined,
                title: "Upcoming Innovations Tracker",
                description: "Track the next big thing in technology.",
                routeName: '/innovationTracker',
                iconColor: Colors.green.shade600,
              ),

              // --- Card 4: Competitor Analysis ---
              _FeatureCard(
                icon: Icons.policy_outlined,
                title: "Competitor Analysis Panel",
                description: "Get AI-powered insights on your competitors.",
                routeName: '/competitorAnalysis',
                iconColor: Colors.red.shade600,
              ),

              // --- Card 5: Leaderboard ---
              _FeatureCard(
                icon: Icons.leaderboard_outlined,
                title: "Innovation Leaderboard",
                description: "See which industries and tools are leading.",
                routeName: '/innovationLeaderboard',
                iconColor: Colors.blue.shade600,
              ),
            ],
          ),
        ),
      ),

      // ------------------------------------------------
      // 🚀 Footer Button (Bonus Module sathi)
      // ------------------------------------------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          icon: const Icon(Icons.picture_as_pdf_outlined, color: Colors.white),
          label: const Text(
            "Generate AI Research Report",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            backgroundColor: kPrimaryColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            elevation: 5,
          ),
          onPressed: () {
            // Bonus screen var navigate kara
            Navigator.pushNamed(context, '/innovationReport');
          },
        ),
      ),
    );
  }
}

// ------------------------------------------------
// 🎨 CARD WIDGET (Tumchya design pramane)
// ------------------------------------------------
class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String description;
  final String routeName;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.routeName,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      shadowColor: kPrimaryColor.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      margin: const EdgeInsets.only(bottom: 16.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(12.0),
        onTap: () {
          // Yogya route var navigate kara
          Navigator.pushNamed(context, routeName);
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Icon ani Title ---
              Row(
                children: [
                  Icon(icon, size: 28.0, color: iconColor),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w600,
                        color: kTextColor,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 24.0, thickness: 0.5),

              // --- Description ---
              Text(
                description,
                style: TextStyle(
                  fontSize: 14.0,
                  color: Colors.grey[700],
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16.0),

              // --- "Explore" Button ---
              Align(
                alignment: Alignment.centerRight,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Explore",
                      style: TextStyle(
                        fontSize: 15.0,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(width: 4.0),
                    Icon(
                      Icons.arrow_forward, // Arrow icon
                      size: 16.0,
                      color: Theme.of(context).primaryColor,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
