import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../services/firebase_service.dart';
import '../models/user_profile_model.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:timeago/timeago.dart' as timeago;

// Note: Comment aur Reply models ab FirebaseService file mein hain

class CommentSheet extends StatefulWidget {
  final String postId;

  const CommentSheet({super.key, required this.postId});

  @override
  State<CommentSheet> createState() => _CommentSheetState();
}

class _CommentSheetState extends State<CommentSheet> {
  final _commentController = TextEditingController();
  final _replyController = TextEditingController();
  String? _replyingToCommentId;
  final FirebaseService _firebaseService = FirebaseService();
  UserProfile? _currentUserProfile;
  final FocusNode _replyFocusNode = FocusNode();

  // Edit state ke liye
  Comment? _editingComment;
  late TextEditingController _editController;

  @override
  void initState() {
    super.initState();
    _fetchCurrentUserProfile();
    _editController = TextEditingController();
  }

  void _fetchCurrentUserProfile() async {
    final userId = _firebaseService.currentUserId;
    if (userId != null) {
      final profile = await _firebaseService.getUserProfile(userId);
      if (mounted) {
        // Mounted check
        setState(() {
          _currentUserProfile = profile;
        });
      }
    }
  }

  // --- DELETE LOGIC ---
  void _deleteComment(Comment comment) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Delete Comment?'),
          content: const Text(
            'Are you sure you want to delete this comment? This action cannot be undone.',
          ),
          actions: [
            TextButton(
              child: const Text('Cancel'),
              onPressed: () => Navigator.of(dialogContext).pop(),
            ),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
              onPressed: () async {
                Navigator.of(dialogContext).pop();
                try {
                  await _firebaseService.deleteComment(
                    widget.postId,
                    comment.id,
                  );
                  if (mounted) {
                    // Mounted check
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Comment deleted.')),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    // Mounted check
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Failed to delete comment: $e')),
                    );
                  }
                }
              },
            ),
          ],
        );
      },
    );
  }

  // --- EDIT LOGIC: Save Editing ---
  void _saveEdit() async {
    if (_editController.text.isEmpty || _editingComment == null) return;

    try {
      final updatedComment = Comment(
        id: _editingComment!.id,
        authorId: _editingComment!.authorId,
        name: _editingComment!.name,
        pic: _editingComment!.pic,
        text: _editController.text, // Naya text
        timestamp: _editingComment!.timestamp,
      );

      await _firebaseService.updateComment(widget.postId, updatedComment);

      if (mounted) {
        // Mounted check
        setState(() {
          _editingComment = null; // Edit mode se bahar
          _editController.clear();
        });
        FocusScope.of(context).unfocus(); // Keyboard band karein
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Comment updated.')));
      }
    } catch (e) {
      if (mounted) {
        // Mounted check
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to update comment: $e')));
      }
    }
  }

  // Main comment add karne ka function
  void _addComment() async {
    if (_commentController.text.isEmpty || _currentUserProfile == null) return;

    final newComment = Comment(
      id: '',
      authorId: _currentUserProfile!.uid,
      name: _currentUserProfile!.fullName,
      pic: _currentUserProfile!.profilePicUrl ?? '',
      text: _commentController.text,
      timestamp: Timestamp.now(),
      likes: 0,
    );

    try {
      await _firebaseService.addComment(widget.postId, newComment);
      _commentController.clear();
      FocusScope.of(context).unfocus();
    } catch (e) {
      if (mounted) {
        // Mounted check
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to post comment: $e')));
      }
    }
  }

  // Reply post karne ka function
  void _postReply() async {
    if (_replyController.text.isEmpty ||
        _replyingToCommentId == null ||
        _currentUserProfile == null) {
      return;
    }

    final newReply = Reply(
      id: '',
      authorId: _currentUserProfile!.uid,
      name: _currentUserProfile!.fullName,
      pic: _currentUserProfile!.profilePicUrl ?? '',
      text: _replyController.text,
      timestamp: Timestamp.now(),
    );

    try {
      await _firebaseService.addReply(
        widget.postId,
        _replyingToCommentId!,
        newReply,
      );
      _replyController.clear();
      _replyingToCommentId = null;
      FocusScope.of(context).unfocus();
    } catch (e) {
      if (mounted) {
        // Mounted check
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to post reply: $e')));
      }
    }
  }

  // Comment ko Like/Unlike karne ka function (Placeholder)
  void _likeComment(String commentId) {
    if (mounted) {
      // Mounted check
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Comment Like functionality is WIP.')),
      );
    }
  }

  // Reply field ko show/hide karne ka function
  void _toggleReplyField(String commentId) {
    setState(() {
      if (_editingComment != null) _editingComment = null;

      if (_replyingToCommentId == commentId) {
        _replyingToCommentId = null;
      } else {
        _replyingToCommentId = commentId;
        _replyFocusNode.requestFocus();
      }
    });
  }

  // Edit shuru karne ka function
  void _startEditing(Comment comment) {
    setState(() {
      _replyingToCommentId = null;
      _editingComment = comment;
      _editController.text = comment.text;
    });
  }

  @override
  void dispose() {
    _commentController.dispose();
    _replyController.dispose();
    _editController.dispose();
    _replyFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        height: MediaQuery.of(context).size.height * 0.7,
        decoration: BoxDecoration(
          color: isDarkMode ? colors.surfaceContainerHigh : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        child: Column(
          children: [
            // --- Header (DYNAMIC COUNT) ---
            StreamBuilder<List<Comment>>(
              stream: _firebaseService.getCommentsStream(widget.postId),
              builder: (context, snapshot) {
                final commentCount = snapshot.data?.length ?? 0;

                return Padding(
                  padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 0.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Comments ($commentCount)',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      IconButton(
                        icon: const Icon(LucideIcons.x),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                );
              },
            ),
            const Divider(),

            // --- Comment List (DYNAMIC) ---
            Expanded(
              child: StreamBuilder<List<Comment>>(
                stream: _firebaseService.getCommentsStream(widget.postId),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  }
                  final comments = snapshot.data ?? [];

                  if (comments.isEmpty) {
                    return const Center(
                      child: Text('No comments yet. Be the first!'),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    itemCount: comments.length,
                    itemBuilder: (context, index) {
                      final comment = comments[index];
                      return _buildCommentWithReplies(context, comment, colors);
                    },
                  );
                },
              ),
            ),

            // --- Main Comment Input Field ---
            _buildMainCommentInputField(colors),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentWithReplies(
    BuildContext context,
    Comment comment,
    ColorScheme colors,
  ) {
    final isEditing = _editingComment?.id == comment.id;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isEditing)
          _buildEditInputField(comment, colors)
        else
          _buildCommentTile(comment, colors),

        // Replies StreamBuilder
        Padding(
          padding: const EdgeInsets.only(left: 40.0),
          child: StreamBuilder<List<Reply>>(
            stream: _firebaseService.getRepliesStream(
              widget.postId,
              comment.id,
            ),
            builder: (context, snapshot) {
              final replies = snapshot.data ?? [];
              if (snapshot.connectionState == ConnectionState.waiting &&
                  replies.isEmpty) {
                return const SizedBox.shrink();
              }

              return ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: replies.length,
                itemBuilder: (context, replyIndex) {
                  return _buildReplyTile(replies[replyIndex], colors);
                },
              );
            },
          ),
        ),

        if (_replyingToCommentId == comment.id) _buildReplyInputField(colors),
      ],
    );
  }

  // --- Edit Comment Input Field ---
  Widget _buildEditInputField(Comment comment, ColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage:
                (comment.pic.isNotEmpty) ? NetworkImage(comment.pic) : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: _editController,
                  autofocus: true,
                  minLines: 1,
                  maxLines: 3,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    color: colors.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Edit your comment...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => setState(() => _editingComment = null),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ),
                    TextButton(
                      onPressed: _saveEdit,
                      child: const Text(
                        'Save',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Main comment tile ke liye
  Widget _buildCommentTile(Comment comment, ColorScheme colors) {
    final isMyComment = comment.authorId == _firebaseService.currentUserId;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage:
                    (comment.pic.isNotEmpty) ? NetworkImage(comment.pic) : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          comment.name,
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        // Action menu (Edit/Delete) - Only for my comment
                        if (isMyComment)
                          PopupMenuButton<String>(
                            onSelected: (value) {
                              if (value == 'edit') {
                                _startEditing(comment);
                              } else if (value == 'delete') {
                                _deleteComment(comment);
                              }
                            },
                            itemBuilder:
                                (context) => [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Text('Edit'),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Text(
                                      'Delete',
                                      style: TextStyle(color: Colors.red),
                                    ),
                                  ),
                                ],
                            icon: Icon(
                              LucideIcons.moreVertical,
                              size: 16,
                              color: colors.onSurfaceVariant.withOpacity(0.6),
                            ),
                          )
                        else
                          Text(
                            timeago.format(comment.timestamp.toDate()),
                            style: TextStyle(
                              fontSize: 10,
                              color: colors.onSurfaceVariant.withOpacity(0.6),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      comment.text,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontFamily: 'Poppins',
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 42.0, top: 4.0),
            child: Row(
              children: [
                InkWell(
                  onTap: () => _likeComment(comment.id),
                  child: Row(
                    children: [
                      Icon(
                            comment.isLiked
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color:
                                comment.isLiked
                                    ? colors.error
                                    : colors.onSurfaceVariant,
                            size: 16.0,
                          )
                          .animate(target: comment.isLiked ? 1 : 0)
                          .scale(end: const Offset(1.2, 1.2), duration: 150.ms)
                          .then()
                          .scale(end: const Offset(1, 1), duration: 150.ms),
                      const SizedBox(width: 4),
                      if (comment.likes > 0)
                        Text(
                          '${comment.likes}',
                          style: TextStyle(
                            color:
                                comment.isLiked
                                    ? colors.error
                                    : colors.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                InkWell(
                  onTap: () => _toggleReplyField(comment.id),
                  child: Text(
                    'Reply',
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reply tile ke liye
  Widget _buildReplyTile(Reply reply, ColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14, // Chhota avatar
            backgroundImage:
                (reply.pic.isNotEmpty) ? NetworkImage(reply.pic) : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      reply.name,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    Text(
                      timeago.format(reply.timestamp.toDate()),
                      style: TextStyle(
                        fontSize: 10,
                        color: colors.onSurfaceVariant.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  reply.text,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontFamily: 'Poppins',
                    color: colors.onSurfaceVariant,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Reply text field ke liye
  Widget _buildReplyInputField(ColorScheme colors) {
    return Padding(
      padding: const EdgeInsets.only(left: 40.0, top: 8.0, bottom: 8.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _replyController,
              autofocus: true,
              focusNode: _replyFocusNode,
              maxLines: null,
              decoration: InputDecoration(
                hintText: 'Add a reply...',
                filled: true,
                fillColor: colors.surfaceContainer,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 10.0,
                ),
              ),
              style: const TextStyle(fontFamily: 'Poppins', fontSize: 14),
            ),
          ),
          IconButton(
            icon: Icon(LucideIcons.send, color: colors.primary, size: 20),
            onPressed: _postReply,
          ),
        ],
      ),
    ).animate().fadeIn(duration: 200.ms);
  }

  // Main comment (sabse neeche) text field
  Widget _buildMainCommentInputField(ColorScheme colors) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.outline.withOpacity(0.2))),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage:
                (_currentUserProfile != null &&
                        _currentUserProfile!.profilePicUrl != null)
                    ? NetworkImage(_currentUserProfile!.profilePicUrl!)
                    : null,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _commentController,
              maxLines: null,
              decoration: InputDecoration(
                hintText: 'Add a comment...',
                filled: true,
                fillColor: colors.surfaceContainer,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24.0),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 10.0,
                ),
              ),
              style: const TextStyle(fontFamily: 'Poppins'),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(LucideIcons.send, color: colors.primary),
            onPressed: _addComment,
          ),
        ],
      ),
    );
  }
}
