import 'package:educourse/student_login/community_hub/widgets/create_post_sheet.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../widgets/post_widgets.dart';
import '../models/mock_data.dart'; // FeedPost model ke liye
import 'package:flutter_animate/flutter_animate.dart';
import '../services/firebase_service.dart'; // <-- NAYA IMPORT

class MyPostsTab extends StatelessWidget {
  final FirebaseService firebaseService;

  const MyPostsTab({super.key, required this.firebaseService});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        await Future.delayed(const Duration(seconds: 1));
      },
      // --- NAYA: StreamBuilder ---
      child: StreamBuilder<List<FeedPost>>(
        stream: firebaseService.getMyPostsStream(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(LucideIcons.fileQuestion, size: 40, color: Colors.grey),
                  SizedBox(height: 10),
                  Text(
                    'You haven\'t posted anything yet.',
                    style: TextStyle(color: Colors.grey, fontFamily: 'Poppins'),
                  ),
                ],
              ),
            );
          }

          final myPosts = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.fromLTRB(12.0, 16.0, 12.0, 80.0),
            itemCount: myPosts.length,
            itemBuilder: (context, index) {
              final post = myPosts[index];
              return PostCard(
                    post: post,
                    isMyPost: true,

                    // NAYA: Edit/Delete logic pass karein

                    // Edit button dabane par, hum CreatePostSheet ko 'edit mode' mein kholenge
                    onUpdatePost: (FeedPost postToEdit) {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder:
                            (context) => CreatePostSheet(
                              firebaseService: firebaseService,
                              existingPost:
                                  postToEdit, // <-- Post ko edit ke liye pass karein
                            ),
                      );
                    },

                    // Delete button dabane par, service ka deletePost function call karein
                    onPostDeleted: (String postId) {
                      firebaseService.deletePost(postId).catchError((e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Error deleting post: $e')),
                        );
                      });
                    },
                  )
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
