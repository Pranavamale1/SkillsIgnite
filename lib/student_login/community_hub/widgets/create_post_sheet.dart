import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:ui'; // For BackdropFilter
import 'package:image_cropper/image_cropper.dart'; // NAYA IMPORT
import '../models/mock_data.dart';
import '../models/user_profile_model.dart'; // NAYA IMPORT
import '../services/firebase_service.dart'; // NAYA IMPORT
// NAYA IMPORT
import 'package:cloud_firestore/cloud_firestore.dart'; // NAYA IMPORT

class CreatePostSheet extends StatefulWidget {
  final FirebaseService firebaseService;
  final FeedPost? existingPost;

  const CreatePostSheet({
    super.key,
    required this.firebaseService,
    this.existingPost,
  });

  @override
  State<CreatePostSheet> createState() => _CreatePostSheetState();
}

class _CreatePostSheetState extends State<CreatePostSheet> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _linkController = TextEditingController();
  final _skillsController = TextEditingController();
  final _membersController = TextEditingController();

  File? _pickedImage;
  String? _existingImageUrl; // Edit mode mein purani image URL
  final ImagePicker _picker = ImagePicker();

  int _selectedPostType = 0;
  bool _isEditMode = false;
  bool _isLoading = false; // Loading state

  @override
  void initState() {
    super.initState();
    if (widget.existingPost != null) {
      _isEditMode = true;
      _selectedPostType = 0;

      _titleController.text = widget.existingPost!.title;
      _descriptionController.text = widget.existingPost!.description;
      _linkController.text = widget.existingPost!.linkUrl ?? '';
      _existingImageUrl = widget.existingPost!.imageUrl;
    }
  }

  Future<void> _pickImage() async {
    // 1. Image ko gallery se pick karein
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (pickedFile == null) return; // User ne cancel kar diya

    // 2. Cropper ko kholein (Corrected code)
    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: Theme.of(context).colorScheme.primary,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.ratio16x9,
          lockAspectRatio: false,
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
        IOSUiSettings(
          title: 'Crop Image',
          aspectRatioPresets: [
            CropAspectRatioPreset.square,
            CropAspectRatioPreset.ratio3x2,
            CropAspectRatioPreset.original,
            CropAspectRatioPreset.ratio4x3,
            CropAspectRatioPreset.ratio16x9,
          ],
        ),
      ],
    );

    // 3. Cropped image ko set karein
    if (croppedFile != null) {
      setState(() {
        _pickedImage = File(croppedFile.path);
        _existingImageUrl = null;
      });
    }
  }

  void _removeImage() {
    setState(() {
      _pickedImage = null;
      _existingImageUrl = null;
    });
  }

  Future<void> _submitPost() async {
    final String? currentUserId = widget.firebaseService.currentUserId;
    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: User not logged in.')),
      );
      return;
    }

    if (_titleController.text.isEmpty || _descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill in a title and description.'),
        ),
      );
      return;
    }

    setState(() => _isLoading = true); // Loading shuru

    try {
      // --- NAYA: Post karne se pehle user ka profile fetch karein ---
      UserProfile currentUserProfile;
      try {
        currentUserProfile = await widget.firebaseService.getUserProfile(
          currentUserId,
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: Could not load user profile data. $e'),
          ),
        );
        setState(() => _isLoading = false);
        return;
      }
      // --- END NAYA ---

      if (_isEditMode && widget.existingPost != null) {
        // --- EDIT MODE ---
        final updatedPost = FeedPost(
          id: widget.existingPost!.id,
          authorId: widget.existingPost!.authorId,
          authorName: widget.existingPost!.authorName,
          authorCollege: widget.existingPost!.authorCollege,
          authorProfilePic: widget.existingPost!.authorProfilePic,
          timestamp: widget.existingPost!.timestamp,
          title: _titleController.text,
          description: _descriptionController.text,
          linkUrl:
              _linkController.text.isNotEmpty ? _linkController.text : null,
          imageUrl: _existingImageUrl,
          likes: widget.existingPost!.likes,
          comments: widget.existingPost!.comments,
        );

        await widget.firebaseService.updatePost(updatedPost, _pickedImage);
      } else if (!_isEditMode) {
        // --- CREATE MODE ---
        if (_selectedPostType == 0) {
          // --- Naya FeedPost ---
          final newPost = FeedPost(
            id: '',
            authorId: currentUserId,
            // --- FIX: Placeholders ki jagah real profile data ---
            authorName: currentUserProfile.fullName,
            authorCollege:
                '${currentUserProfile.collegeName}, ${currentUserProfile.year}',
            authorProfilePic: currentUserProfile.profilePicUrl ?? '',
            // --- END FIX ---
            timestamp: Timestamp.now(),
            title: _titleController.text,
            description: _descriptionController.text,
            linkUrl:
                _linkController.text.isNotEmpty ? _linkController.text : null,
            imageUrl: null,
            likes: 0,
            comments: 0,
          );

          await widget.firebaseService.createPost(newPost, _pickedImage);
        } else if (_selectedPostType == 1) {
          // --- Nayi Team ---
          if (_skillsController.text.isEmpty ||
              _membersController.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Please add skills and total members for the team.',
                ),
              ),
            );
            setState(() => _isLoading = false); // Loading rokein
            return;
          }

          final newTeam = TeamPost(
            id: '',
            authorId: currentUserId,
            // --- FIX: Placeholders ki jagah real profile data ---
            authorName: currentUserProfile.fullName,
            authorCollege:
                '${currentUserProfile.collegeName}, ${currentUserProfile.year}',
            authorProfilePic: currentUserProfile.profilePicUrl ?? '',
            // --- END FIX ---
            timestamp: Timestamp.now(),
            eventName: _titleController.text,
            idea: _descriptionController.text,
            skills:
                _skillsController.text.split(',').map((s) => s.trim()).toList(),
            currentMembers: 1,
            totalMembers: int.tryParse(_membersController.text) ?? 1,
            imageUrl: null,
          );

          await widget.firebaseService.createTeam(newTeam, _pickedImage);
        }
      }

      Navigator.pop(context); // Sheet band karein (success ke baad)
    } catch (e) {
      // Error handle karein
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error: $e')));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false); // Loading khatm
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _linkController.dispose();
    _skillsController.dispose();
    _membersController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24.0)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15.0, sigmaY: 15.0),
          child: Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color:
                  isDarkMode
                      ? colors.surface.withOpacity(0.85)
                      : Colors.white.withOpacity(0.95),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24.0),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.onSurfaceVariant.withOpacity(0.4),
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed:
                          _isLoading ? null : () => Navigator.pop(context),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(fontFamily: 'Poppins'),
                      ),
                    ),
                    Text(
                      _isEditMode
                          ? 'Edit Post'
                          : (_selectedPostType == 0
                              ? 'Create New Post'
                              : 'Create New Team'),
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    if (_isLoading)
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.0),
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 3),
                        ),
                      )
                    else
                      ElevatedButton(
                        onPressed: _submitPost,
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
                                Color.lerp(
                                  colors.primary,
                                  colors.secondary,
                                  0.5,
                                )!,
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 8.0,
                              horizontal: 16.0,
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              _isEditMode ? 'Save' : 'Post',
                              style: TextStyle(
                                fontFamily: 'Poppins',
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
                const Divider(height: 24),

                if (!_isEditMode)
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment<int>(
                        value: 0,
                        label: Text(
                          'New Post',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                        icon: Icon(LucideIcons.fileText, size: 16),
                      ),
                      ButtonSegment<int>(
                        value: 1,
                        label: Text(
                          'Create Team',
                          style: TextStyle(fontFamily: 'Poppins'),
                        ),
                        icon: Icon(LucideIcons.users, size: 16),
                      ),
                    ],
                    selected: {_selectedPostType},
                    onSelectionChanged: (Set<int> newSelection) {
                      setState(() => _selectedPostType = newSelection.first);
                    },
                    style: SegmentedButton.styleFrom(
                      backgroundColor: colors.surfaceContainerLowest,
                      selectedBackgroundColor: colors.primary.withOpacity(0.15),
                      selectedForegroundColor: colors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                    ),
                  ),

                if (!_isEditMode) const SizedBox(height: 16),

                Flexible(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _titleController,
                          autofocus: true,
                          decoration: InputDecoration(
                            hintText:
                                _selectedPostType == 0
                                    ? 'Post Title...'
                                    : 'Project / Event Name...',
                            border: InputBorder.none,
                            hintStyle: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Poppins',
                              color: Colors.grey,
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Poppins',
                          ),
                        ),
                        TextField(
                          controller: _descriptionController,
                          maxLines: null,
                          minLines: 3,
                          decoration: InputDecoration(
                            hintText:
                                _selectedPostType == 0
                                    ? 'Share details, ask a question...'
                                    : 'Describe your project idea and goals...',
                            border: InputBorder.none,
                            hintStyle: const TextStyle(fontFamily: 'Poppins'),
                          ),
                          style: const TextStyle(
                            fontFamily: 'Poppins',
                            height: 1.5,
                          ),
                        ),

                        if (_selectedPostType == 0)
                          TextField(
                            controller: _linkController,
                            decoration: InputDecoration(
                              hintText: 'Add event link... (Optional)',
                              border: InputBorder.none,
                              icon: Icon(
                                LucideIcons.link,
                                size: 16,
                                color: colors.onSurfaceVariant,
                              ),
                              hintStyle: const TextStyle(
                                fontFamily: 'Poppins',
                                fontSize: 14,
                              ),
                            ),
                            style: const TextStyle(
                              fontFamily: 'Poppins',
                              fontSize: 14,
                              color: Colors.blue,
                            ),
                          ),

                        if (_selectedPostType == 1)
                          Column(
                            children: [
                              TextField(
                                controller: _skillsController,
                                decoration: InputDecoration(
                                  hintText:
                                      'Required skills (comma separated, e.g., Flutter, ML)...',
                                  border: InputBorder.none,
                                  icon: Icon(
                                    LucideIcons.award,
                                    size: 16,
                                    color: colors.onSurfaceVariant,
                                  ),
                                  hintStyle: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                  ),
                                ),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                ),
                              ),
                              TextField(
                                controller: _membersController,
                                keyboardType: TextInputType.number,
                                decoration: InputDecoration(
                                  hintText: 'Total team members needed...',
                                  border: InputBorder.none,
                                  icon: Icon(
                                    LucideIcons.users,
                                    size: 16,
                                    color: colors.onSurfaceVariant,
                                  ),
                                  hintStyle: const TextStyle(
                                    fontFamily: 'Poppins',
                                    fontSize: 14,
                                  ),
                                ),
                                style: const TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),

                        if (_pickedImage != null || _existingImageUrl != null)
                          Container(
                            height: 150,
                            width: double.infinity,
                            margin: const EdgeInsets.only(
                              top: 16.0,
                              bottom: 8.0,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              image: DecorationImage(
                                image:
                                    _pickedImage != null
                                        ? FileImage(_pickedImage!)
                                        : NetworkImage(_existingImageUrl!)
                                            as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                            alignment: Alignment.topRight,
                            child: IconButton(
                              icon: const Icon(
                                LucideIcons.xCircle,
                                color: Colors.white,
                                shadows: [
                                  Shadow(blurRadius: 5, color: Colors.black54),
                                ],
                              ),
                              onPressed: _removeImage,
                              tooltip: 'Remove Image',
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const Divider(height: 1),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    _ToolbarButton(
                      icon: LucideIcons.image,
                      text: 'Photo',
                      onTap: _pickImage,
                    ),
                    if (_selectedPostType == 0)
                      _ToolbarButton(
                        icon: LucideIcons.link,
                        text: 'Link',
                        onTap: () {},
                      ),
                    if (_selectedPostType == 1)
                      _ToolbarButton(
                        icon: LucideIcons.award,
                        text: 'Skills',
                        onTap: () {},
                      ),
                    if (_selectedPostType == 1)
                      _ToolbarButton(
                        icon: LucideIcons.users,
                        text: 'Members',
                        onTap: () {},
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ToolbarButton extends StatelessWidget {
  final IconData icon;
  final String text;
  final VoidCallback onTap;
  const _ToolbarButton({
    required this.icon,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: Theme.of(context).colorScheme.primary),
      tooltip: text,
    );
  }
}
