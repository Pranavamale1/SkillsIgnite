// import 'package:flutter/material.dart';

// class AboutUsPage extends StatefulWidget {
//   @override
//   _AboutUsPageState createState() => _AboutUsPageState();
// }

// class _AboutUsPageState extends State<AboutUsPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _animation;
//   final PageController _pageController = PageController(viewportFraction: 0.8);
//   int _currentPage = 0;

//   final List<String> features = [
//     'Comprehensive Notes & Previous Year Questions',
//     'Interactive DSA and STL Visualizations',
//     'Personalized Career Roadmaps',
//     'ATS-Friendly Resume & Portfolio Builder',
//     'AI-Powered Resume Analyzer',
//     'Aptitude & Mock Interview Practice',
//     'Alumni Networking & Internship Filters',
//     'Innovation Pitching Platform',
//     '24/7 Intelligent Chatbot and Reminders',
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       duration: Duration(seconds: 2),
//       vsync: this,
//     )..repeat(reverse: true);
//     _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

//     // Auto page switching timer
//     Future.delayed(Duration.zero, () {
//       _autoScroll();
//     });
//   }

//   void _autoScroll() {
//     Future.delayed(Duration(seconds: 3), () {
//       if (_pageController.hasClients) {
//         _currentPage = (_currentPage + 1) % features.length;
//         _pageController.animateToPage(
//           _currentPage,
//           duration: Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//         _autoScroll();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     _pageController.dispose();
//     super.dispose();
//   }

//   Widget _buildFeatureCard(String feature) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
//       padding: EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         gradient: LinearGradient(
//           colors: [Colors.lightBlue.shade300, Colors.blue.shade700],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.blue.shade200.withOpacity(0.6),
//             blurRadius: 8,
//             offset: Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Center(
//         child: Text(
//           feature,
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.w700,
//             letterSpacing: 0.4,
//             height: 1.3,
//           ),
//           textAlign: TextAlign.center,
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Color(0xFF163968),
//         foregroundColor: Colors.white,
//         title: Text('About Us'),
//         flexibleSpace: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               colors: [Colors.lightBlue.shade200, Colors.lightBlue.shade50],
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(20),
//         child: FadeTransition(
//           opacity: _animation,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Center(
//                 child: ClipOval(
//                   child: Image.asset(
//                     'assets/images/shashi_sir.png',
//                     height: 200,
//                     width: 200,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(height: 24),
//               Text(
//                 'About Shashi Sir',
//                 style: TextStyle(
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.6,
//                   color: Colors.blue.shade700,
//                 ),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 'Shashi Sir is a renowned mentor and educator in software development and incubation. '
//                 'He has supported many students and projects, especially in Core2Web and incubator programs.',
//                 style: TextStyle(
//                   fontSize: 18,
//                   height: 1.5,
//                   color: Colors.black87,
//                 ),
//               ),
//               SizedBox(height: 28),
//               Text(
//                 'My Project',
//                 style: TextStyle(
//                   fontSize: 26,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.6,
//                   color: Colors.blue.shade700,
//                 ),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 'This project is a comprehensive educational and career support app combining AI-powered tools and interactive learning. '
//                 'It offers personalized study materials, roadmap guidance, resume building, internships, and interview practice, all designed to help students excel and innovate.',
//                 style: TextStyle(
//                   fontSize: 18,
//                   height: 1.5,
//                   color: Colors.black87,
//                 ),
//               ),
//               SizedBox(height: 36),

//               Text(
//                 'Key Features of My Project:',
//                 style: TextStyle(
//                   fontSize: 24,
//                   fontWeight: FontWeight.bold,
//                   letterSpacing: 0.6,
//                   color: Colors.blue.shade700,
//                 ),
//               ),
//               SizedBox(height: 16),

//               ClipRRect(
//                 borderRadius: BorderRadius.circular(
//                   25,
//                 ), // Prevent white flash on page change
//                 child: Container(
//                   height: 140,
//                   color: Colors.transparent, // ensures smooth fading background
//                   child: PageView.builder(
//                     controller: _pageController,
//                     itemCount: features.length,
//                     itemBuilder: (context, index) {
//                       return _buildFeatureCard(features[index]);
//                     },
//                   ),
//                 ),
//               ),

//               SizedBox(height: 40),

//               Center(
//                 child: Text(
//                   'Thank you, Shashi Sir, for your invaluable guidance and support!',
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blueAccent.shade700,
//                     letterSpacing: 0.3,
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';

class AboutUsPage extends StatefulWidget {
  @override
  _AboutUsPageState createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
  final PageController _pageController = PageController(viewportFraction: 0.8);
  int _currentPage = 0;

  final List<String> features = [
    'Comprehensive Notes & Previous Year Questions',
    'Interactive DSA and STL Visualizations',
    'Personalized Career Roadmaps',
    'ATS-Friendly Resume & Portfolio Builder',
    'AI-Powered Resume Analyzer',
    'Aptitude & Mock Interview Practice',
    'Alumni Networking & Internship Filters',
    'Innovation Pitching Platform',
    '24/7 Intelligent Chatbot and Reminders',
  ];

  @override
  void initState() {
    super.initState();
    // Removed animation & auto-scroll to make it static
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Widget _buildFeatureCard(String feature) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [Colors.lightBlue.shade300, Colors.blue.shade700],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.shade200.withOpacity(0.6),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Center(
        child: Text(
          feature,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
            height: 1.3,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF163968),
        foregroundColor: Colors.white,
        title: Text('About Us'),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.lightBlue.shade200, Colors.lightBlue.shade50],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipOval(
                child: Image.asset(
                  'assets/images/shashi_sir.png',
                  height: 200,
                  width: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 24),
            Text(
              'About Shashi Sir',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
                color: Colors.blue.shade700,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'Shashi Sir is a renowned mentor and educator in software development and incubation. '
              'He has supported many students and projects, especially in Core2Web and incubator programs.',
              style: TextStyle(
                fontSize: 18,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 28),
            Text(
              'My Project',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
                color: Colors.blue.shade700,
              ),
            ),
            SizedBox(height: 12),
            Text(
              'This project is a comprehensive educational and career support app combining AI-powered tools and interactive learning. '
              'It offers personalized study materials, roadmap guidance, resume building, internships, and interview practice, all designed to help students excel and innovate.',
              style: TextStyle(
                fontSize: 18,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 36),
            Text(
              'Key Features of My Project:',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.6,
                color: Colors.blue.shade700,
              ),
            ),
            SizedBox(height: 16),

            // Static PageView (manual swipe only)
            ClipRRect(
              borderRadius: BorderRadius.circular(25),
              child: Container(
                height: 140,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: features.length,
                  itemBuilder: (context, index) {
                    return _buildFeatureCard(features[index]);
                  },
                ),
              ),
            ),
            SizedBox(height: 40),

            Center(
              child: Text(
                'Thank you, Shashi Sir, for your invaluable guidance and support!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent.shade700,
                  letterSpacing: 0.3,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
