import 'package:flutter/material.dart';
import '../widgets/post_widgets.dart';
import '../models/mock_data.dart'; // FeedPost model ke liye
import 'package:flutter_animate/flutter_animate.dart';
import '../services/firebase_service.dart'; // <-- NAYA IMPORT

class FeedTab extends StatelessWidget {
  // NAYA: Service ko accept karein
  final FirebaseService firebaseService;
  const FeedTab({super.key, required this.firebaseService});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        // Refresh logic abhi zaroori nahi hai stream ke saath, par rakh sakte hain
        await Future.delayed(const Duration(seconds: 1));
      },
      // --- NAYA: StreamBuilder ---
      child: StreamBuilder<List<FeedPost>>(
        stream: firebaseService.getFeedPostsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No posts in the community yet. Be the first!',
                style: TextStyle(color: Colors.grey, fontFamily: 'Poppins'),
              ),
            );
          }

          final posts = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 80.0),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              return PostCard(post: posts[index])
                  .animate()
                  .fadeIn(duration: 400.ms, delay: (100 * index).ms)
                  .slideY(begin: 0.1, end: 0, curve: Curves.easeOutCubic);
            },
          );
        },
      ),
      // --- END NAYA ---
    );
  }
}
