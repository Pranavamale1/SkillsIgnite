import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart'; // NAYA IMPORT
import '../models/user_profile_model.dart';
import '../services/firebase_service.dart';
import 'package:lucide_icons/lucide_icons.dart';

class EditProfileScreen extends StatefulWidget {
  final UserProfile userProfile;

  const EditProfileScreen({super.key, required this.userProfile});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final FirebaseService _firebaseService = FirebaseService();
  bool _isLoading = false;

  // Controllers
  late TextEditingController _fullNameController;
  late TextEditingController _collegeNameController;
  late TextEditingController _branchController;
  late TextEditingController _yearController;
  late TextEditingController _skillsController;

  // Image Handling
  File? _pickedImage;
  String? _existingImageUrl;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    // Controllers ko purane data se initialize karein
    _fullNameController = TextEditingController(
      text: widget.userProfile.fullName,
    );
    _collegeNameController = TextEditingController(
      text: widget.userProfile.collegeName,
    );
    _branchController = TextEditingController(text: widget.userProfile.branch);
    _yearController = TextEditingController(text: widget.userProfile.year);
    _existingImageUrl = widget.userProfile.profilePicUrl;

    _skillsController = TextEditingController(
      text: widget.userProfile.skills.map((skill) => skill.name).join(', '),
    );
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _collegeNameController.dispose();
    _branchController.dispose();
    _yearController.dispose();
    _skillsController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (pickedFile == null) return;

    // --- YEH HAI 100% CORRECTED CODE ---
    final CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,

      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),

      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Profile Picture',
          toolbarColor: Theme.of(context).colorScheme.primary,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.square,
          lockAspectRatio: true,
        ),
        IOSUiSettings(
          title: 'Crop Profile Picture',
          aspectRatioLockEnabled: true,
        ),
      ],
    );
    // --- END CORRECTED CODE ---

    if (croppedFile != null) {
      setState(() {
        _pickedImage = File(croppedFile.path);
        _existingImageUrl = null; // Purani network image clear karein
      });
    }
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    String? finalProfilePicUrl = _existingImageUrl; // Purana URL

    try {
      // 1. Agar nayi image hai, toh upload karein
      if (_pickedImage != null) {
        finalProfilePicUrl = await _firebaseService.uploadImage(
          'profile_images/${widget.userProfile.uid}',
          _pickedImage!,
        );
      }

      // 2. Skills ko update karein
      List<Skill> updatedSkills =
          _skillsController.text
              .split(',')
              .where((s) => s.trim().isNotEmpty)
              .map((name) {
                final existingSkill = widget.userProfile.skills.firstWhere(
                  (s) => s.name.toLowerCase() == name.trim().toLowerCase(),
                  orElse: () => Skill(name.trim(), 50),
                );
                return existingSkill;
              })
              .toList();

      // 3. Naya Profile Object Banayein
      UserProfile updatedProfile = UserProfile(
        uid: widget.userProfile.uid,
        email: widget.userProfile.email,
        profilePicUrl: finalProfilePicUrl, // Naya ya purana URL
        fullName: _fullNameController.text,
        collegeName: _collegeNameController.text,
        branch: _branchController.text,
        year: _yearController.text,
        skills: updatedSkills,
        stats: widget.userProfile.stats,
        achievements: widget.userProfile.achievements,
        recentActivity: widget.userProfile.recentActivity,
      );

      // 4. Profile ko Database mein Save Karein
      await _firebaseService.updateUserProfile(updatedProfile);

      // 5. Saare puraane posts ko bhi update karein
      _firebaseService.updateUserPostsInFeed(updatedProfile).catchError((e) {
        print("Error updating old posts: $e");
      });

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Profile Updated!')));
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Failed to update profile: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        actions: [
          _isLoading
              ? const Padding(
                padding: EdgeInsets.all(16.0),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 3,
                  ),
                ),
              )
              : IconButton(
                icon: const Icon(Icons.save),
                onPressed: _saveProfile,
                tooltip: 'Save',
              ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Image Picker UI ---
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.grey.shade200,
                      backgroundImage:
                          _pickedImage != null
                              ? FileImage(_pickedImage!)
                              : (_existingImageUrl != null &&
                                  _existingImageUrl!.isNotEmpty)
                              ? NetworkImage(_existingImageUrl!)
                              : null as ImageProvider?,
                      child:
                          (_pickedImage == null &&
                                  (_existingImageUrl == null ||
                                      _existingImageUrl!.isEmpty))
                              ? Icon(
                                LucideIcons.user,
                                size: 50,
                                color: Colors.grey.shade600,
                              )
                              : null,
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: InkWell(
                        onTap: _pickImage,
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(
                            LucideIcons.edit,
                            color: Colors.white,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              Text(
                "Basic Information",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _fullNameController,
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(LucideIcons.user),
                ),
                validator:
                    (value) => value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _collegeNameController,
                decoration: const InputDecoration(
                  labelText: 'College Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(LucideIcons.school),
                ),
                validator:
                    (value) =>
                        value!.isEmpty ? 'Please enter your college' : null,
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _branchController,
                      decoration: const InputDecoration(
                        labelText: 'Branch',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(LucideIcons.book),
                      ),
                      validator:
                          (value) => value!.isEmpty ? 'Enter branch' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _yearController,
                      decoration: const InputDecoration(
                        labelText: 'Year',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(LucideIcons.calendar),
                      ),
                      validator:
                          (value) => value!.isEmpty ? 'Enter year' : null,
                    ),
                  ),
                ],
              ),
              const Divider(height: 40),

              Text(
                "Skills",
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text(
                "Enter skills separated by commas (e.g., Flutter, Python, ML)",
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _skillsController,
                decoration: const InputDecoration(
                  labelText: 'Skills',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(LucideIcons.award),
                ),
                minLines: 2,
                maxLines: 4,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
