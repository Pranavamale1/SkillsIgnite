import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/mock_data.dart';
import '../services/firebase_service.dart';
import 'student_profile_screen.dart';
import 'package:share_plus/share_plus.dart';
import 'comment_sheet.dart';
import 'create_post_sheet.dart';
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:timeago/timeago.dart' as timeago;

final FirebaseService _firebaseService = FirebaseService();

// --- 1. CARD FOR THE MAIN FEED ---
class PostCard extends StatefulWidget {
  final FeedPost post;
  final bool isMyPost;
  final Function(FeedPost)? onUpdatePost;
  final Function(String)? onPostDeleted;
  final bool isCompanyView; // NAYA: Company View flag

  const PostCard({
    super.key,
    required this.post,
    this.isMyPost = false,
    this.onUpdatePost,
    this.onPostDeleted,
    this.isCompanyView = false, // Default false
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isDarkMode ? colors.surfaceContainerHigh : Colors.white,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withOpacity(isDarkMode ? 0.2 : 0.05),
              blurRadius: 10.0,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: colors.outline.withOpacity(isDarkMode ? 0.3 : 0.1),
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PostHeader(
                name: widget.post.authorName,
                college: widget.post.authorCollege,
                timestamp: widget.post.timestamp,
                profilePic: widget.post.authorProfilePic,
                postData: widget.post,
                isCompanyView: widget.isCompanyView, // Flag pass karein
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.post.title,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Poppins',
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      widget.post.description,
                      style: textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                        height: 1.5,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ],
                ),
              ),

              if (widget.post.imageUrl != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: _buildPostImage(widget.post, colors),
                  ),
                ),

              if (widget.post.linkUrl != null)
                _LinkPreview(url: widget.post.linkUrl!, colors: colors),

              if (widget.isMyPost)
                _buildMyPostFooter(context, colors)
              else
                _buildFeedFooter(context, colors),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPostImage(FeedPost post, ColorScheme colors) {
    if (post.imageUrl != null) {
      return Image.network(
        post.imageUrl!,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        loadingBuilder: (
          BuildContext context,
          Widget child,
          ImageChunkEvent? loadingProgress,
        ) {
          if (loadingProgress == null) return child;
          return Container(
            height: 200,
            width: double.infinity,
            color: colors.surfaceVariant,
            child: Center(
              child: CircularProgressIndicator(
                value:
                    loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
              ),
            ),
          );
        },
        errorBuilder: (c, e, s) => _imageErrorPlaceholder(colors),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _imageErrorPlaceholder(ColorScheme colors) {
    return Container(
      height: 200,
      width: double.infinity,
      color: colors.surfaceVariant,
      child: const Icon(LucideIcons.imageOff),
    );
  }

  // --- "Like/Comment/Share" Footer (DYNAMIC LIKES) ---
  Widget _buildFeedFooter(BuildContext context, ColorScheme colors) {
    return StreamBuilder<bool>(
      stream: _firebaseService.isPostLiked(widget.post.id),
      builder: (context, likedSnapshot) {
        final bool isLiked = likedSnapshot.data ?? false;
        final int currentLikes = widget.post.likes;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                    onPressed: () {
                      if (_firebaseService.currentUserId != null) {
                        _firebaseService.togglePostLike(
                          widget.post.id,
                          isLiked,
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Please log in to like a post.'),
                          ),
                        );
                      }
                    },
                    icon: Icon(
                      isLiked ? Icons.favorite : LucideIcons.heart,
                      size: 16,
                      color: isLiked ? colors.error : colors.onSurfaceVariant,
                    ),
                    label: Text(
                      '$currentLikes Likes',
                      style: TextStyle(
                        color: isLiked ? colors.error : colors.onSurfaceVariant,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 12.0,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                  )
                  .animate(
                    target: isLiked ? 1 : 0,
                    onPlay: (controller) {
                      if (isLiked) controller.forward(from: 0);
                    },
                  )
                  .scale(
                    end: const Offset(1.2, 1.2),
                    duration: 150.ms,
                    curve: Curves.easeOut,
                  )
                  .then(duration: 150.ms)
                  .scale(end: const Offset(1, 1), curve: Curves.easeIn),

              _FooterButton(
                icon: LucideIcons.messageSquare,
                text: '${widget.post.comments} Comments',
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => CommentSheet(postId: widget.post.id),
                  );
                },
              ),
              _FooterButton(
                icon: LucideIcons.share2,
                text: 'Share',
                onTap: () {
                  final String postText =
                      'Check out this post: *${widget.post.title}*\n\n${widget.post.description}';
                  final String shareContent =
                      widget.post.linkUrl != null
                          ? '$postText\n\nLink: ${widget.post.linkUrl}'
                          : postText;

                  Share.share(shareContent);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // --- "Edit/Delete" Footer (My Posts ke liye) ---
  Widget _buildMyPostFooter(BuildContext context, ColorScheme colors) {
    return StreamBuilder<bool>(
      stream: _firebaseService.isPostLiked(widget.post.id),
      builder: (context, likedSnapshot) {
        final bool isLiked = likedSnapshot.data ?? false;

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const Divider(height: 1),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    isLiked ? Icons.favorite : LucideIcons.heart,
                    size: 14,
                    color: isLiked ? colors.error : colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.post.likes}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    LucideIcons.messageSquare,
                    size: 14,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.post.comments}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    icon: const Icon(LucideIcons.edit3, size: 16),
                    label: const Text('Edit'),
                    onPressed: () {
                      if (widget.onUpdatePost != null) {
                        widget.onUpdatePost!(widget.post);
                      }
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: colors.primary,
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                  TextButton.icon(
                    icon: const Icon(LucideIcons.trash2, size: 16),
                    label: const Text('Delete'),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext dialogContext) {
                          return AlertDialog(
                            title: const Text('Delete Post?'),
                            content: const Text(
                              'Are you sure you want to delete this post? This action cannot be undone.',
                            ),
                            actions: [
                              TextButton(
                                child: const Text('Cancel'),
                                onPressed: () {
                                  Navigator.of(dialogContext).pop();
                                },
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                  foregroundColor: colors.error,
                                ),
                                child: const Text('Delete'),
                                onPressed: () {
                                  Navigator.of(dialogContext).pop();
                                  if (widget.onPostDeleted != null) {
                                    widget.onPostDeleted!(widget.post.id);
                                  }
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: colors.error,
                      textStyle: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

// --- 2. CARD FOR THE TEAMS TAB ---
class TeamCard extends StatelessWidget {
  final TeamPost teamPost;
  final bool isMyTeam;
  final bool isCompanyView;

  const TeamCard({
    super.key,
    required this.teamPost,
    this.isMyTeam = false,
    this.isCompanyView = false,
  });

  Widget _buildTeamImage(TeamPost post, ColorScheme colors) {
    if (post.imageUrl != null) {
      return Image.network(
        post.imageUrl!,
        width: double.infinity,
        fit: BoxFit.fitWidth,
        loadingBuilder: (
          BuildContext context,
          Widget child,
          ImageChunkEvent? loadingProgress,
        ) {
          if (loadingProgress == null) return child;
          return Container(
            height: 180,
            width: double.infinity,
            color: colors.surfaceVariant,
            child: Center(
              child: CircularProgressIndicator(
                value:
                    loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                        : null,
              ),
            ),
          );
        },
        errorBuilder: (c, e, s) => _imageErrorPlaceholder(colors),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _imageErrorPlaceholder(ColorScheme colors) {
    return Container(
      height: 180,
      width: double.infinity,
      color: colors.surfaceVariant,
      child: const Icon(LucideIcons.imageOff),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
      color: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.0),
          color: isDarkMode ? colors.surfaceContainerHigh : Colors.white,
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withOpacity(isDarkMode ? 0.2 : 0.05),
              blurRadius: 10.0,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: colors.outline.withOpacity(isDarkMode ? 0.3 : 0.1),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PostHeader(
                name: teamPost.authorName,
                college: teamPost.authorCollege,
                timestamp: teamPost.timestamp,
                profilePic: teamPost.authorProfilePic,
                teamData: teamPost,
                isCompanyView: isCompanyView, // Flag pass karein
              ),
              const SizedBox(height: 12),
              // ... (Baaki TeamCard UI)
              if (teamPost.imageUrl != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: _buildTeamImage(teamPost, colors),
                  ),
                ),

              Text(
                teamPost.eventName.toUpperCase(),
                style: textTheme.labelSmall?.copyWith(
                  color: colors.primary,
                  fontFamily: 'Poppins',
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                teamPost.idea,
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'SKILLS NEEDED:',
                style: textTheme.labelSmall?.copyWith(
                  color: colors.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children:
                    teamPost.skills
                        .map(
                          (skill) => Chip(
                            label: Text(
                              skill,
                              style: const TextStyle(fontFamily: 'Poppins'),
                            ),
                            backgroundColor: colors.secondaryContainer
                                .withOpacity(0.7),
                            labelStyle: TextStyle(
                              color: colors.onSecondaryContainer,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            side: BorderSide(
                              color: colors.outline.withOpacity(0.1),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
                          ),
                        )
                        .toList(),
              ),
              const Divider(height: 32.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${teamPost.currentMembers} / ${teamPost.totalMembers} Members Joined',
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4.0),
                          child: LinearProgressIndicator(
                            value:
                                teamPost.currentMembers / teamPost.totalMembers,
                            minHeight: 6,
                            backgroundColor: colors.surfaceVariant,
                            color: colors.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    flex: 1,
                    child:
                        isMyTeam
                            ? _buildMyTeamActions(context, colors, teamPost.id)
                            : _buildJoinButton(context, colors),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildJoinButton(BuildContext context, ColorScheme colors) {
    return Animate(
      onComplete: (controller) {
        controller.reverse(from: 1.0);
      },
      effects: const [
        ScaleEffect(
          end: Offset(0.9, 0.9),
          duration: Duration(milliseconds: 100),
          curve: Curves.easeOut,
        ),
      ],
      onPlay: (controller) {
        controller.forward(from: 0.0);
      },
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Join request sent! (Mock)'),
              duration: Duration(seconds: 1),
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: colors.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          padding: EdgeInsets.zero,
          elevation: 3.0,
          shadowColor: colors.primary.withOpacity(0.4),
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colors.primary,
                Color.lerp(colors.primary, colors.secondary, 0.5)!,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            alignment: Alignment.center,
            child: const Text(
              'Join',
              style: TextStyle(
                fontFamily: 'Poppins',
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMyTeamActions(
    BuildContext context,
    ColorScheme colors,
    String teamId,
  ) {
    return TextButton.icon(
      icon: Icon(LucideIcons.trash2, size: 20, color: colors.error),
      label: Text(
        'Delete Team',
        style: TextStyle(
          color: colors.error,
          fontFamily: 'Poppins',
          fontWeight: FontWeight.bold,
          fontSize: 13,
        ),
      ),
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext dialogContext) {
            return AlertDialog(
              title: const Text('Delete Team?'),
              content: const Text(
                'Are you sure you want to delete this team post? This action cannot be undone.',
              ),
              actions: [
                TextButton(
                  child: const Text('Cancel'),
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: colors.error),
                  child: const Text('Delete'),
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    _firebaseService.deleteTeam(teamId).catchError((e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Error deleting team: $e')),
                      );
                    });
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }
}

// --- Helper Widget: Post Header (Reusable) ---
class _PostHeader extends StatelessWidget {
  final String name, college, profilePic;
  final Timestamp timestamp;
  final FeedPost? postData;
  final TeamPost? teamData;
  final bool isCompanyView; // NAYA: Company View flag

  const _PostHeader({
    required this.name,
    required this.college,
    required this.timestamp,
    required this.profilePic,
    this.postData,
    this.teamData,
    this.isCompanyView = false, // Default false
  });

  void _showMoreOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        final colors = Theme.of(context).colorScheme;
        final isDarkMode = Theme.of(context).brightness == Brightness.dark;

        return Container(
          decoration: BoxDecoration(
            color: isDarkMode ? colors.surfaceContainerHigh : Colors.white,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12.0),
                decoration: BoxDecoration(
                  color: colors.onSurfaceVariant.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(2.0),
                ),
              ),
              _buildModalOption(
                context,
                icon: LucideIcons.bookmark,
                text: 'Save',
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              _buildModalOption(
                context,
                icon: LucideIcons.share2,
                text: 'Share via...',
                onTap: () {
                  Navigator.pop(context);

                  String title = "";
                  String description = "";
                  String? linkUrl;

                  if (postData != null) {
                    title = postData!.title;
                    description = postData!.description;
                    linkUrl = postData!.linkUrl;
                  } else if (teamData != null) {
                    title = teamData!.eventName;
                    description = teamData!.idea;
                  }

                  if (title.isNotEmpty) {
                    final String postText =
                        'Check out this post: *$title*\n\n$description';
                    final String shareContent =
                        (linkUrl != null)
                            ? '$postText\n\nLink: $linkUrl'
                            : postText;
                    Share.share(shareContent);
                  }
                },
              ),
              _buildModalOption(
                context,
                icon: LucideIcons.eyeOff,
                text: 'Not interested',
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              // Company View mein un-necessary options chhupa sakte hain (Optional)
              if (!isCompanyView) ...[
                _buildModalOption(
                  context,
                  icon: LucideIcons.userX,
                  text: 'Unfollow',
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
                _buildModalOption(
                  context,
                  icon: LucideIcons.flag,
                  text: 'Report post',
                  isDestructive: true,
                  onTap: () {
                    Navigator.pop(context);
                  },
                ),
              ],
              const SizedBox(height: 24),
            ],
          ).animate().slideY(
            begin: 0.5,
            duration: 300.ms,
            curve: Curves.easeOutCubic,
          ),
        );
      },
    );
  }

  Widget _buildModalOption(
    BuildContext context, {
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    final color =
        isDestructive
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.onSurfaceVariant;

    return ListTile(
      leading: Icon(icon, color: color, size: 22),
      title: Text(
        text,
        style: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.w500,
          color: color,
        ),
      ),
      onTap: onTap,
    );
  }

  @override
  Widget build(BuildContext context) {
    final String timeAgoString = timeago.format(timestamp.toDate());

    return InkWell(
      onTap: () {
        String? authorId = postData?.authorId ?? teamData?.authorId;
        if (authorId != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => StudentProfileScreen(
                    userId: authorId,
                    isCompanyView:
                        isCompanyView, // Company flag ko profile screen tak pass karein
                  ),
            ),
          );
        }
      },
      borderRadius: BorderRadius.circular(12.0),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 8, 0, 8),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: Theme.of(context).colorScheme.surfaceVariant,
              backgroundImage:
                  (profilePic.isNotEmpty) ? NetworkImage(profilePic) : null,
              onBackgroundImageError:
                  (profilePic.isNotEmpty)
                      ? (e, s) => const Icon(LucideIcons.user, size: 18)
                      : null,
              child:
                  (profilePic.isEmpty)
                      ? const Icon(LucideIcons.user, size: 18)
                      : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Poppins',
                    ),
                  ),
                  Text(
                    '$college • $timeAgoString',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(
                LucideIcons.moreVertical,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                size: 20,
              ),
              onPressed: () {
                _showMoreOptions(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --- Helper Widget: Link Preview (Reusable) ---
class _LinkPreview extends StatelessWidget {
  final String url;
  final ColorScheme colors;
  const _LinkPreview({required this.url, required this.colors});

  Future<void> _launchLink(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open link: $url')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 0.0),
      child: InkWell(
        onTap: () => _launchLink(context, url),
        borderRadius: BorderRadius.circular(12.0),
        child: Container(
          padding: const EdgeInsets.all(12.0),
          decoration: BoxDecoration(
            border: Border.all(color: colors.outline.withOpacity(0.2)),
            borderRadius: BorderRadius.circular(12.0),
            color: colors.surfaceContainerHighest.withOpacity(0.3),
          ),
          child: Row(
            children: [
              Icon(LucideIcons.link, size: 20, color: colors.onSurfaceVariant),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Event Link",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      url,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.primary,
                        fontFamily: 'Poppins',
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(
                LucideIcons.arrowUpRight,
                size: 16,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// --- Helper Widget: Footer Button (Reusable) ---
class _FooterButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  const _FooterButton({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
      onPressed: onTap,
      icon: Icon(
        icon,
        size: 16,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
      label: Text(
        text,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
    );
  }
}
