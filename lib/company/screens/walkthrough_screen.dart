import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../utils/glass_container.dart'; // Humara custom glass widget

class WalkthroughScreen extends StatefulWidget {
  const WalkthroughScreen({super.key});

  @override
  State<WalkthroughScreen> createState() => _WalkthroughScreenState();
}

class _WalkthroughScreenState extends State<WalkthroughScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Walkthrough slides ka data
  final List<Map<String, dynamic>> _slides = [
    {
      "icon": LucideIcons.bookOpen,
      "title": "Learn Anytime, Anywhere",
      "description":
          "Access world-class courses and unlock your potential with personalized learning paths.",
      "gradient": const [Color(0xFF3B82F6), Color(0xFF06B6D4)],
    },
    {
      "icon": LucideIcons.trophy,
      "title": "Develop In-Demand Skills",
      "description":
          "Master the skills that employers are looking for and stay ahead in your career.",
      "gradient": const [Color(0xFFA855F7), Color(0xFFEC4899)],
    },
    {
      "icon": LucideIcons.rocket,
      "title": "Achieve Your Goals",
      "description":
          "Connect with companies, showcase your skills, and land your dream job.",
      "gradient": const [Color(0xFFF97316), Color(0xFFEF4444)],
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onSkip() {
    // Seedha Login Selection screen par bhej denge
    Navigator.pushReplacementNamed(context, '/login-selector');
  }

  void _onNext() {
    if (_currentPage == _slides.length - 1) {
      // Aakhri slide hai, "Get Started" par click hua
      _onSkip();
    } else {
      // Agli slide par jao
      _pageController.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Global Background Gradient (Indigo -> Purple -> Pink)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4F46E5), Color(0xFF9333EA), Color(0xFFEC4899)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            // 2.1: PageView
            PageView.builder(
              controller: _pageController,
              itemCount: _slides.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              itemBuilder: (context, index) {
                return WalkthroughPage(
                  icon: _slides[index]['icon'],
                  title: _slides[index]['title'],
                  description: _slides[index]['description'],
                  gradient: _slides[index]['gradient'],
                  step: "${index + 1}/3",
                );
              },
            ),

            // 2.2: Skip Button
            Positioned(
              top: 50,
              right: 20,
              child: TextButton(
                onPressed: _onSkip,
                child: const Text(
                  "Skip",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),

            // 2.13: Page Indicator Dots
            Positioned(
              bottom: 112,
              left: 0,
              right: 0,
              child: Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: _slides.length,
                  effect: const ExpandingDotsEffect(
                    activeDotColor: Colors.white,
                    dotColor: Colors.white38,
                    dotHeight: 8,
                    dotWidth: 8,
                    expansionFactor: 4,
                  ),
                ),
              ),
            ),

            // 2.14: Navigation Buttons
            Positioned(
              bottom: 24,
              left: 24,
              right: 24,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Previous Button
                  Opacity(
                    opacity: _currentPage == 0
                        ? 0.3
                        : 1.0, // First slide par disabled
                    child: IconButton(
                      onPressed: _currentPage == 0
                          ? null
                          : () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 500),
                              curve: Curves.easeInOut,
                            ),
                      icon: const Icon(
                        LucideIcons.chevronLeft,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  // Next / Get Started Button
                  ElevatedButton(
                    onPressed: _onNext,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF9333EA), // Purple
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 48,
                        vertical: 16,
                      ),
                    ),
                    child: Text(
                      _currentPage == _slides.length - 1
                          ? "Get Started"
                          : "Next",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  // Forward Button (hiding on last slide)
                  Opacity(
                    opacity: _currentPage == _slides.length - 1 ? 0.0 : 1.0,
                    child: IconButton(
                      onPressed: _currentPage == _slides.length - 1
                          ? null
                          : _onNext,
                      icon: const Icon(
                        LucideIcons.chevronRight,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Har slide ke UI ke liye ek alag widget
class WalkthroughPage extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final String step;
  final List<Color> gradient;

  const WalkthroughPage({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.step,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 80.0),
      child: Column(
        children: [
          // 2.8: Step Badge
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981), // Green
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    "Step $step",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // 2.4 & 2.6: Illustration Card
          Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.9),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 4,
              ),
            ),
            child: Icon(
              icon,
              size: 96,
              color: const Color(0xFF9333EA),
            ), // Purple
          ),

          // TODO: 2.7 Feature Badges (neeche 3 icon)
          const SizedBox(height: 40),

          // 2.10: Title
          GlassContainer(
            borderRadius: 16,
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.1),
                Colors.white.withOpacity(0.05),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 2.11: Description
          GlassContainer(
            borderRadius: 16,
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(0.05),
                Colors.white.withOpacity(0.02),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.9),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
