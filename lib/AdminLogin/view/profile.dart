// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';

// import '../../controller/admin/admin_profile_controller.dart';
// import '../../model/admin/admin_profile_model.dart';

// const Color kPrimary = Color(0xff0066ff);
// const Color kPrimaryDark = Color(0xff004d99);
// const Color kBg = Color(0xFFF7F9FA);
// const Color kSuccess = Color(0xFF2ECC71);
// const Color kError = Color(0xFFFF5267);
// const Color kInfo = Color(0xFF3498DB);
// const Color kCard = Colors.white;

// class AdminProfileScreen extends StatefulWidget {
//   final String userEmail;

//   const AdminProfileScreen({super.key, required this.userEmail});

//   @override
//   State<AdminProfileScreen> createState() => _AdminProfileScreenState();
// }

// class _AdminProfileScreenState extends State<AdminProfileScreen>
//     with TickerProviderStateMixin {
//   final AdminProfileController _controller = AdminProfileController();
//   AdminProfileModel? _profile;

//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _fullNameController;
//   late TextEditingController _phoneController;
//   late TextEditingController _bioController;
//   late TextEditingController _emailController;

//   late bool _emailNotificationsEnabled;
//   late bool _is2FAEnabled;
//   late String _selectedTheme;
//   late String _selectedLanguage;

//   bool _isSaving = false;

//   XFile? _selectedImageFile;
//   final ImagePicker _imagePicker = ImagePicker();

//   late AnimationController _progressAnimController;
//   late Animation<double> _progressAnim;

//   final List<String> _themes = ["Light", "Dark", "System Default"];
//   final List<String> _languages = ["English", "Spanish", "French"];

//   @override
//   void initState() {
//     super.initState();
//     _fullNameController = TextEditingController();
//     _phoneController = TextEditingController();
//     _bioController = TextEditingController();
//     _emailController = TextEditingController(text: widget.userEmail);
//     _emailNotificationsEnabled = true;
//     _is2FAEnabled = false;
//     _selectedTheme = "Light";
//     _selectedLanguage = "English";

//     _progressAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fetchProfile();
//   }

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _phoneController.dispose();
//     _bioController.dispose();
//     _emailController.dispose();
//     _progressAnimController.dispose();
//     super.dispose();
//   }

//   Future<void> _fetchProfile() async {
//     final profile = await _controller.fetchProfileByEmail(widget.userEmail);
//     if (!mounted) return;
//     setState(() {
//       _profile = profile;
//       if (profile != null) {
//         _fullNameController.text = profile.fullName;
//         _phoneController.text = profile.phoneNumber ?? '';
//         _bioController.text = profile.bio ?? '';
//         _emailNotificationsEnabled = profile.emailNotificationsEnabled;
//         _is2FAEnabled = profile.is2FAEnabled;
//         _selectedTheme = profile.selectedTheme;
//         _selectedLanguage = profile.selectedLanguage;
//       }
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     });
//   }

//   Future<void> _pickAndCropImage() async {
//     final XFile? pickedFile = await _imagePicker.pickImage(
//       source: ImageSource.gallery,
//     );
//     if (pickedFile == null) return;
//     final croppedFile = await ImageCropper().cropImage(
//       sourcePath: pickedFile.path,
//       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//       uiSettings: [
//         AndroidUiSettings(
//           toolbarTitle: 'Crop Image',
//           toolbarColor: kPrimaryDark,
//           toolbarWidgetColor: Colors.white,
//           lockAspectRatio: true,
//         ),
//         IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
//       ],
//     );
//     if (croppedFile != null) {
//       setState(() {
//         _selectedImageFile = XFile(croppedFile.path);
//       });
//     }
//   }

//   double _calculateProfileCompletion() {
//     int total = 8;
//     int filled = 0;
//     if (_fullNameController.text.trim().isNotEmpty) filled++;
//     if (_phoneController.text.trim().isNotEmpty) filled++;
//     if (_bioController.text.trim().isNotEmpty) filled++;
//     if (_emailController.text.trim().isNotEmpty) filled++;
//     if (_profile?.profilePicUrl?.isNotEmpty == true ||
//         _selectedImageFile != null)
//       filled++;
//     if (_emailNotificationsEnabled) filled++;
//     if (_is2FAEnabled) filled++;
//     if (_selectedTheme.isNotEmpty) filled++;
//     if (_selectedLanguage.isNotEmpty) filled++;
//     return filled / total;
//   }

//   Future<void> _saveProfile() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _isSaving = true);
//     String? uploadedImageUrl = _profile?.profilePicUrl;
//     if (_selectedImageFile != null) {
//       // Upload image to Firebase Storage and get URL here
//       uploadedImageUrl = 'https://firebase.mock.url/profile.jpg';
//     }

//     final updatedProfile = AdminProfileModel(
//       fullName: _fullNameController.text.trim(),
//       email: _emailController.text.trim(),
//       phoneNumber: _phoneController.text.trim(),
//       bio: _bioController.text.trim(),
//       is2FAEnabled: _is2FAEnabled,
//       emailNotificationsEnabled: _emailNotificationsEnabled,
//       selectedTheme: _selectedTheme,
//       selectedLanguage: _selectedLanguage,
//       profilePicUrl: uploadedImageUrl,
//     );

//     try {
//       await _controller.saveProfile(updatedProfile);
//       setState(() {
//         _profile = updatedProfile;
//         _selectedImageFile = null;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar(
//           'Profile updated successfully!',
//           kSuccess,
//           Icons.check_circle,
//         ),
//       );
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(
//         begin: _progressAnim.value,
//         end: completion,
//       ).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar('Error saving profile: $e', kError, Icons.error),
//       );
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }

//   SnackBar _styledSnackBar(String message, Color color, IconData icon) {
//     return SnackBar(
//       content: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 22),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               message,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: color,
//       behavior: SnackBarBehavior.floating,
//       elevation: 8,
//       margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       duration: const Duration(seconds: 2),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final completion = _calculateProfileCompletion();
//     final completionPercent = (completion * 100).toStringAsFixed(0);
//     _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//       CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//     );

//     return Scaffold(
//       backgroundColor: kBg,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: kPrimaryDark,
//         title: const Text(
//           'Admin Profile',
//           style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body:
//           _isSaving
//               ? const Center(child: CircularProgressIndicator(color: kPrimary))
//               : _profile == null
//               ? Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Form(
//                   key: _formKey,
//                   child: ListView(
//                     shrinkWrap: true,
//                     children: [
//                       Text(
//                         'No profile found. Please enter your details below:',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: kPrimaryDark,
//                           fontSize: 18,
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _fullNameController,
//                         decoration: _inputDecoration('Full Name'),
//                         validator:
//                             (val) =>
//                                 val == null || val.trim().isEmpty
//                                     ? 'Full Name is required'
//                                     : null,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _emailController,
//                         decoration: _inputDecoration('Email'),
//                         readOnly: true,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _phoneController,
//                         decoration: _inputDecoration('Phone Number'),
//                         keyboardType: TextInputType.phone,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _bioController,
//                         decoration: _inputDecoration('Bio'),
//                         maxLines: 3,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Two-Factor Authentication'),
//                         value: _is2FAEnabled,
//                         onChanged: (val) => setState(() => _is2FAEnabled = val),
//                         activeColor: kPrimary,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Email Notifications'),
//                         value: _emailNotificationsEnabled,
//                         onChanged:
//                             (val) => setState(
//                               () => _emailNotificationsEnabled = val,
//                             ),
//                         activeColor: kPrimary,
//                       ),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Theme'),
//                         value: _selectedTheme,
//                         items:
//                             _themes
//                                 .map(
//                                   (theme) => DropdownMenuItem(
//                                     value: theme,
//                                     child: Text(theme),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) =>
//                                 setState(() => _selectedTheme = val ?? "Light"),
//                       ),
//                       const SizedBox(height: 18),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Language'),
//                         value: _selectedLanguage,
//                         items:
//                             _languages
//                                 .map(
//                                   (lang) => DropdownMenuItem(
//                                     value: lang,
//                                     child: Text(lang),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) => setState(
//                               () => _selectedLanguage = val ?? "English",
//                             ),
//                       ),
//                       const SizedBox(height: 24),
//                       ElevatedButton(
//                         onPressed: _saveProfile,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kPrimary,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 6,
//                         ),
//                         child: const Text(
//                           'Create Profile',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 17,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//               : SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 24,
//                   horizontal: 20,
//                 ),
//                 child: _buildProfileContent(completionPercent),
//               ),
//     );
//   }

//   Widget _buildProfileContent(String completionPercent) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           Hero(
//             tag: 'profilePic',
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.white,
//                   backgroundImage:
//                       _selectedImageFile != null
//                           ? FileImage(File(_selectedImageFile!.path))
//                           : (_profile?.profilePicUrl != null
//                                   ? NetworkImage(_profile!.profilePicUrl!)
//                                   : null)
//                               as ImageProvider<Object>?,
//                   child:
//                       (_profile?.profilePicUrl == null &&
//                               _selectedImageFile == null)
//                           ? const Icon(Icons.person, size: 64, color: kInfo)
//                           : null,
//                 ),
//                 Material(
//                   color: Colors.transparent,
//                   child: IconButton(
//                     icon: const Icon(Icons.edit, color: kPrimary, size: 26),
//                     onPressed: _pickAndCropImage,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 22),
//           AnimatedBuilder(
//             animation: _progressAnimController,
//             builder:
//                 (context, _) => Column(
//                   children: [
//                     LinearProgressIndicator(
//                       value: _progressAnim.value,
//                       backgroundColor: Colors.grey.shade300,
//                       valueColor: const AlwaysStoppedAnimation(kPrimary),
//                       minHeight: 8,
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       completionPercent + '% Complete',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color:
//                             double.parse(completionPercent) >= 100
//                                 ? kSuccess
//                                 : kPrimaryDark,
//                       ),
//                     ),
//                   ],
//                 ),
//           ),
//           const SizedBox(height: 22),
//           _styledCard(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _styledLabel('Full Name'),
//                 TextFormField(
//                   controller: _fullNameController,
//                   decoration: _inputDecoration('Enter your full name'),
//                   validator:
//                       (val) =>
//                           val == null || val.trim().isEmpty
//                               ? 'Name is required'
//                               : null,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Phone Number'),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _inputDecoration('Your phone number'),
//                   keyboardType: TextInputType.phone,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Bio'),
//                 TextFormField(
//                   controller: _bioController,
//                   decoration: _inputDecoration('Short bio for your profile'),
//                   maxLines: 3,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Email'),
//                 TextFormField(
//                   initialValue: _profile?.email ?? '',
//                   decoration: _inputDecoration('Email'),
//                   readOnly: true,
//                 ),
//                 const SizedBox(height: 18),
//                 SwitchListTile(
//                   title: const Text('Two-Factor Authentication'),
//                   value: _is2FAEnabled,
//                   onChanged: (val) => setState(() => _is2FAEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 SwitchListTile(
//                   title: const Text('Email Notifications'),
//                   value: _emailNotificationsEnabled,
//                   onChanged:
//                       (val) => setState(() => _emailNotificationsEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Theme'),
//                   value: _selectedTheme,
//                   items:
//                       _themes
//                           .map(
//                             (theme) => DropdownMenuItem(
//                               value: theme,
//                               child: Text(theme),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) => setState(() => _selectedTheme = val ?? 'Light'),
//                 ),
//                 const SizedBox(height: 18),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Language'),
//                   value: _selectedLanguage,
//                   items:
//                       _languages
//                           .map(
//                             (lang) => DropdownMenuItem(
//                               value: lang,
//                               child: Text(lang),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) =>
//                           setState(() => _selectedLanguage = val ?? 'English'),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               icon:
//                   _isSaving
//                       ? const SizedBox(
//                         width: 22,
//                         height: 22,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 3,
//                         ),
//                       )
//                       : const Icon(Icons.save_alt, color: Colors.white),
//               label: const Text(
//                 'Save Profile',
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: kPrimary,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 elevation: 8,
//               ),
//               onPressed: _isSaving ? null : _saveProfile,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _styledLabel(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 2),
//     child: Text(
//       text,
//       style: TextStyle(
//         fontWeight: FontWeight.bold,
//         color: kPrimaryDark,
//         fontSize: 15,
//       ),
//     ),
//   );

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     filled: true,
//     fillColor: Colors.grey.shade50,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: kPrimary),
//     ),
//   );

//   Widget _styledCard({required Widget child}) => Card(
//     elevation: 6,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//     color: kCard,
//     child: Padding(padding: const EdgeInsets.all(18), child: child),
//   );
// }

/*Give me the complete corrected code  */

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';

// import '../../controller/admin/admin_profile_controller.dart';
// import '../../model/admin/admin_profile_model.dart';

// const Color kPrimary = Color(0xff0066ff);
// const Color kPrimaryDark = Color(0xff004d99);
// const Color kBg = Color(0xFFF7F9FA);
// const Color kSuccess = Color(0xFF2ECC71);
// const Color kError = Color(0xFFFF5267);
// const Color kInfo = Color(0xFF3498DB);
// const Color kCard = Colors.white;

// class AdminProfileScreen extends StatefulWidget {
//   final String userEmail;

//   const AdminProfileScreen({super.key, required this.userEmail});

//   @override
//   State<AdminProfileScreen> createState() => _AdminProfileScreenState();
// }

// class _AdminProfileScreenState extends State<AdminProfileScreen>
//     with TickerProviderStateMixin {
//   final AdminProfileController _controller = AdminProfileController();
//   AdminProfileModel? _profile;

//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _fullNameController;
//   late TextEditingController _phoneController;
//   late TextEditingController _bioController;
//   late TextEditingController _emailController;

//   late bool _emailNotificationsEnabled;
//   late bool _is2FAEnabled;
//   late String _selectedTheme;
//   late String _selectedLanguage;

//   bool _isSaving = false;

//   XFile? _selectedImageFile;
//   final ImagePicker _imagePicker = ImagePicker();

//   late AnimationController _progressAnimController;
//   late Animation<double> _progressAnim;

//   final List<String> _themes = ["Light", "Dark", "System Default"];
//   final List<String> _languages = ["English", "Spanish", "French"];

//   @override
//   void initState() {
//     super.initState();
//     _fullNameController = TextEditingController();
//     _phoneController = TextEditingController();
//     _bioController = TextEditingController();
//     _emailController = TextEditingController(text: widget.userEmail);
//     _emailNotificationsEnabled = true;
//     _is2FAEnabled = false;
//     _selectedTheme = "Light";
//     _selectedLanguage = "English";

//     _progressAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fetchProfile();
//   }

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _phoneController.dispose();
//     _bioController.dispose();
//     _emailController.dispose();
//     _progressAnimController.dispose();
//     super.dispose();
//   }

//   Future<void> _fetchProfile() async {
//     final profile = await _controller.fetchProfileByEmail(widget.userEmail);
//     if (!mounted) return;
//     setState(() {
//       _profile = profile;
//       if (profile != null) {
//         _fullNameController.text = profile.fullName;
//         _phoneController.text = profile.phoneNumber ?? '';
//         _bioController.text = profile.bio ?? '';
//         _emailNotificationsEnabled = profile.emailNotificationsEnabled;
//         _is2FAEnabled = profile.is2FAEnabled;
//         _selectedTheme = profile.selectedTheme;
//         _selectedLanguage = profile.selectedLanguage;
//       }
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     });
//   }

//   Future<void> _pickAndCropImage() async {
//     final XFile? pickedFile = await _imagePicker.pickImage(
//       source: ImageSource.gallery,
//     );
//     if (pickedFile == null) return;
//     final croppedFile = await ImageCropper().cropImage(
//       sourcePath: pickedFile.path,
//       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//       uiSettings: [
//         AndroidUiSettings(
//           toolbarTitle: 'Crop Image',
//           toolbarColor: kPrimaryDark,
//           toolbarWidgetColor: Colors.white,
//           lockAspectRatio: true,
//         ),
//         IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
//       ],
//     );
//     if (croppedFile != null) {
//       setState(() {
//         _selectedImageFile = XFile(croppedFile.path);
//       });
//     }
//   }

//   double _calculateProfileCompletion() {
//     int total = 8;
//     int filled = 0;
//     if (_fullNameController.text.trim().isNotEmpty) filled++;
//     if (_phoneController.text.trim().isNotEmpty) filled++;
//     if (_bioController.text.trim().isNotEmpty) filled++;
//     if (_emailController.text.trim().isNotEmpty) filled++;
//     if (_profile?.profilePicUrl?.isNotEmpty == true ||
//         _selectedImageFile != null)
//       filled++;
//     if (_emailNotificationsEnabled) filled++;
//     if (_is2FAEnabled) filled++;
//     if (_selectedTheme.isNotEmpty) filled++;
//     if (_selectedLanguage.isNotEmpty) filled++;
//     return filled / total;
//   }

//   Future<void> _saveProfile() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _isSaving = true);
//     String? uploadedImageUrl = _profile?.profilePicUrl;
//     if (_selectedImageFile != null) {
//       // Here do Firebase Storage upload and get the real URL
//       // For demo, we mock URL:
//       uploadedImageUrl = 'https://firebase.mock.url/profile.jpg';
//     }

//     final updatedProfile = AdminProfileModel(
//       fullName: _fullNameController.text.trim(),
//       email: _emailController.text.trim(),
//       phoneNumber: _phoneController.text.trim(),
//       bio: _bioController.text.trim(),
//       is2FAEnabled: _is2FAEnabled,
//       emailNotificationsEnabled: _emailNotificationsEnabled,
//       selectedTheme: _selectedTheme,
//       selectedLanguage: _selectedLanguage,
//       profilePicUrl: uploadedImageUrl,
//     );

//     try {
//       await _controller.saveProfile(updatedProfile);
//       setState(() {
//         _profile = updatedProfile;
//         _selectedImageFile = null;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar(
//           'Profile updated successfully!',
//           kSuccess,
//           Icons.check_circle,
//         ),
//       );
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(
//         begin: _progressAnim.value,
//         end: completion,
//       ).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar('Error saving profile: $e', kError, Icons.error),
//       );
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }

//   SnackBar _styledSnackBar(String message, Color color, IconData icon) {
//     return SnackBar(
//       content: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 22),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               message,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: color,
//       behavior: SnackBarBehavior.floating,
//       elevation: 8,
//       margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       duration: const Duration(seconds: 2),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final completion = _calculateProfileCompletion();
//     final completionPercent = (completion * 100).toStringAsFixed(0);
//     _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//       CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//     );

//     return Scaffold(
//       backgroundColor: kBg,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: kPrimaryDark,
//         title: const Text(
//           'Admin Profile',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body:
//           _isSaving
//               ? const Center(child: CircularProgressIndicator(color: kPrimary))
//               : _profile == null
//               ? Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Form(
//                   key: _formKey,
//                   child: ListView(
//                     shrinkWrap: true,
//                     children: [
//                       Center(
//                         child: Stack(
//                           alignment: Alignment.bottomRight,
//                           children: [
//                             CircleAvatar(
//                               radius: 60,
//                               backgroundColor: Colors.grey.shade200,
//                               backgroundImage:
//                                   _selectedImageFile != null
//                                       ? FileImage(
//                                         File(_selectedImageFile!.path),
//                                       )
//                                       : null,
//                               child:
//                                   _selectedImageFile == null
//                                       ? const Icon(
//                                         Icons.person,
//                                         size: 64,
//                                         color: kInfo,
//                                       )
//                                       : null,
//                             ),
//                             Material(
//                               color: Colors.transparent,
//                               child: IconButton(
//                                 icon: const Icon(
//                                   Icons.edit,
//                                   color: kPrimary,
//                                   size: 26,
//                                 ),
//                                 onPressed: _pickAndCropImage,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         'No profile found. Please enter your details below:',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: kPrimaryDark,
//                           fontSize: 18,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _fullNameController,
//                         decoration: _inputDecoration('Full Name'),
//                         validator:
//                             (val) =>
//                                 val == null || val.trim().isEmpty
//                                     ? 'Full Name is required'
//                                     : null,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _emailController,
//                         decoration: _inputDecoration('Email'),
//                         readOnly: true,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _phoneController,
//                         decoration: _inputDecoration('Phone Number'),
//                         keyboardType: TextInputType.phone,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _bioController,
//                         decoration: _inputDecoration('Bio'),
//                         maxLines: 3,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Two-Factor Authentication'),
//                         value: _is2FAEnabled,
//                         onChanged: (val) => setState(() => _is2FAEnabled = val),
//                         activeColor: kPrimary,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Email Notifications'),
//                         value: _emailNotificationsEnabled,
//                         onChanged:
//                             (val) => setState(
//                               () => _emailNotificationsEnabled = val,
//                             ),
//                         activeColor: kPrimary,
//                       ),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Theme'),
//                         value: _selectedTheme,
//                         items:
//                             _themes
//                                 .map(
//                                   (theme) => DropdownMenuItem(
//                                     value: theme,
//                                     child: Text(theme),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) =>
//                                 setState(() => _selectedTheme = val ?? 'Light'),
//                       ),
//                       const SizedBox(height: 18),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Language'),
//                         value: _selectedLanguage,
//                         items:
//                             _languages
//                                 .map(
//                                   (lang) => DropdownMenuItem(
//                                     value: lang,
//                                     child: Text(lang),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) => setState(
//                               () => _selectedLanguage = val ?? 'English',
//                             ),
//                       ),
//                       const SizedBox(height: 24),
//                       ElevatedButton(
//                         onPressed: _saveProfile,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kPrimary,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 6,
//                         ),
//                         child: const Text(
//                           'Create Profile',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 17,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//               : SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 24,
//                   horizontal: 20,
//                 ),
//                 child: _buildProfileContent(completionPercent),
//               ),
//     );
//   }

//   Widget _buildProfileContent(String completionPercent) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           Hero(
//             tag: 'profilePic',
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.white,
//                   backgroundImage:
//                       _selectedImageFile != null
//                           ? FileImage(File(_selectedImageFile!.path))
//                           : (_profile?.profilePicUrl != null
//                                   ? NetworkImage(_profile!.profilePicUrl!)
//                                   : null)
//                               as ImageProvider<Object>?,
//                   child:
//                       (_profile?.profilePicUrl == null &&
//                               _selectedImageFile == null)
//                           ? const Icon(Icons.person, size: 64, color: kInfo)
//                           : null,
//                 ),
//                 Material(
//                   color: Colors.transparent,
//                   child: IconButton(
//                     icon: const Icon(Icons.edit, color: kPrimary, size: 26),
//                     onPressed: _pickAndCropImage,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 22),
//           AnimatedBuilder(
//             animation: _progressAnimController,
//             builder:
//                 (context, _) => Column(
//                   children: [
//                     LinearProgressIndicator(
//                       value: _progressAnim.value,
//                       backgroundColor: Colors.grey.shade300,
//                       valueColor: const AlwaysStoppedAnimation(kPrimary),
//                       minHeight: 8,
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       '$completionPercent% Complete',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color:
//                             double.parse(completionPercent) >= 100
//                                 ? kSuccess
//                                 : kPrimaryDark,
//                       ),
//                     ),
//                   ],
//                 ),
//           ),
//           const SizedBox(height: 22),
//           _styledCard(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _styledLabel('Full Name'),
//                 TextFormField(
//                   controller: _fullNameController,
//                   decoration: _inputDecoration('Enter your full name'),
//                   validator:
//                       (val) =>
//                           val == null || val.trim().isEmpty
//                               ? 'Name is required'
//                               : null,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Phone Number'),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _inputDecoration('Your phone number'),
//                   keyboardType: TextInputType.phone,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Bio'),
//                 TextFormField(
//                   controller: _bioController,
//                   decoration: _inputDecoration('Short bio for your profile'),
//                   maxLines: 3,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Email'),
//                 TextFormField(
//                   initialValue: _profile?.email ?? '',
//                   decoration: _inputDecoration('Email'),
//                   readOnly: true,
//                 ),
//                 const SizedBox(height: 18),
//                 SwitchListTile(
//                   title: const Text('Two-Factor Authentication'),
//                   value: _is2FAEnabled,
//                   onChanged: (val) => setState(() => _is2FAEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 SwitchListTile(
//                   title: const Text('Email Notifications'),
//                   value: _emailNotificationsEnabled,
//                   onChanged:
//                       (val) => setState(() => _emailNotificationsEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Theme'),
//                   value: _selectedTheme,
//                   items:
//                       _themes
//                           .map(
//                             (theme) => DropdownMenuItem(
//                               value: theme,
//                               child: Text(theme),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) => setState(() => _selectedTheme = val ?? 'Light'),
//                 ),
//                 const SizedBox(height: 18),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Language'),
//                   value: _selectedLanguage,
//                   items:
//                       _languages
//                           .map(
//                             (lang) => DropdownMenuItem(
//                               value: lang,
//                               child: Text(lang),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) =>
//                           setState(() => _selectedLanguage = val ?? 'English'),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               icon:
//                   _isSaving
//                       ? const SizedBox(
//                         width: 22,
//                         height: 22,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 3,
//                         ),
//                       )
//                       : const Icon(Icons.save_alt, color: Colors.white),
//               label: const Text(
//                 'Save Profile',
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: kPrimary,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 elevation: 8,
//               ),
//               onPressed: _isSaving ? null : _saveProfile,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _styledLabel(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 2),
//     child: Text(
//       text,
//       style: TextStyle(
//         fontWeight: FontWeight.bold,
//         color: kPrimaryDark,
//         fontSize: 15,
//       ),
//     ),
//   );

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     filled: true,
//     fillColor: Colors.grey.shade50,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: kPrimary),
//     ),
//   );

//   Widget _styledCard({required Widget child}) => Card(
//     elevation: 6,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//     color: kCard,
//     child: Padding(padding: const EdgeInsets.all(18), child: child),
//   );
// }

// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';

// import '../../controller/admin/admin_profile_controller.dart';
// import '../../model/admin/admin_profile_model.dart';

// const Color kPrimary = Color(0xff0066ff);
// const Color kPrimaryDark = Color(0xff004d99);
// const Color kBg = Color(0xFFF7F9FA);
// const Color kSuccess = Color(0xFF2ECC71);
// const Color kError = Color(0xFFFF5267);
// const Color kInfo = Color(0xFF3498DB);
// const Color kCard = Colors.white;

// class AdminProfileScreen extends StatefulWidget {
//   final String userEmail;

//   const AdminProfileScreen({super.key, required this.userEmail});

//   @override
//   State<AdminProfileScreen> createState() => _AdminProfileScreenState();
// }

// class _AdminProfileScreenState extends State<AdminProfileScreen>
//     with TickerProviderStateMixin {
//   final AdminProfileController _controller = AdminProfileController();
//   AdminProfileModel? _profile;

//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _fullNameController;
//   late TextEditingController _phoneController;
//   late TextEditingController _bioController;
//   late TextEditingController _emailController;

//   late bool _emailNotificationsEnabled;
//   late bool _is2FAEnabled;
//   late String _selectedTheme;
//   late String _selectedLanguage;

//   bool _isSaving = false;

//   XFile? _selectedImageFile;
//   final ImagePicker _imagePicker = ImagePicker();

//   late AnimationController _progressAnimController;
//   late Animation<double> _progressAnim;

//   final List<String> _themes = ["Light", "Dark", "System Default"];
//   final List<String> _languages = ["English", "Spanish", "French"];

//   @override
//   void initState() {
//     super.initState();
//     _fullNameController = TextEditingController();
//     _phoneController = TextEditingController();
//     _bioController = TextEditingController();
//     _emailController = TextEditingController(text: widget.userEmail);
//     _emailNotificationsEnabled = true;
//     _is2FAEnabled = false;
//     _selectedTheme = "Light";
//     _selectedLanguage = "English";

//     _progressAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fetchProfile();
//   }

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _phoneController.dispose();
//     _bioController.dispose();
//     _emailController.dispose();
//     _progressAnimController.dispose();
//     super.dispose();
//   }

//   Future<void> _fetchProfile() async {
//     final profile = await _controller.fetchProfileByEmail(widget.userEmail);
//     if (!mounted) return;
//     setState(() {
//       _profile = profile;
//       if (profile != null) {
//         _fullNameController.text = profile.fullName;
//         _phoneController.text = profile.phoneNumber ?? '';
//         _bioController.text = profile.bio ?? '';
//         _emailNotificationsEnabled = profile.emailNotificationsEnabled;
//         _is2FAEnabled = profile.is2FAEnabled;
//         _selectedTheme = profile.selectedTheme;
//         _selectedLanguage = profile.selectedLanguage;
//       }
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     });
//   }

//   Future<void> _pickAndCropImage() async {
//     final XFile? pickedFile = await _imagePicker.pickImage(
//       source: ImageSource.gallery,
//     );
//     if (pickedFile == null) return;
//     final croppedFile = await ImageCropper().cropImage(
//       sourcePath: pickedFile.path,
//       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//       uiSettings: [
//         AndroidUiSettings(
//           toolbarTitle: 'Crop Image',
//           toolbarColor: kPrimaryDark,
//           toolbarWidgetColor: Colors.white,
//           lockAspectRatio: true,
//         ),
//         IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
//       ],
//     );
//     if (croppedFile != null) {
//       setState(() {
//         _selectedImageFile = XFile(croppedFile.path);
//       });
//     }
//   }

//   double _calculateProfileCompletion() {
//     int total = 8;
//     int filled = 0;
//     if (_fullNameController.text.trim().isNotEmpty) filled++;
//     if (_phoneController.text.trim().isNotEmpty) filled++;
//     if (_bioController.text.trim().isNotEmpty) filled++;
//     if (_emailController.text.trim().isNotEmpty) filled++;
//     if (_profile?.profilePicUrl?.isNotEmpty == true ||
//         _selectedImageFile != null)
//       filled++;
//     if (_emailNotificationsEnabled) filled++;
//     if (_is2FAEnabled) filled++;
//     if (_selectedTheme.isNotEmpty) filled++;
//     if (_selectedLanguage.isNotEmpty) filled++;
//     return filled / total;
//   }

//   Future<void> _saveProfile() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _isSaving = true);

//     String? uploadedImageUrl = _profile?.profilePicUrl;

//     if (_selectedImageFile != null) {
//       try {
//         final storageRef = FirebaseStorage.instance
//             .ref()
//             .child('profile_pictures')
//             .child('${_emailController.text}.jpg');
//         await storageRef.putFile(File(_selectedImageFile!.path));
//         uploadedImageUrl = await storageRef.getDownloadURL();
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           _styledSnackBar('Image upload failed: $e', kError, Icons.error),
//         );
//         setState(() => _isSaving = false);
//         return;
//       }
//     }

//     final updatedProfile = AdminProfileModel(
//       fullName: _fullNameController.text.trim(),
//       email: _emailController.text.trim(),
//       phoneNumber: _phoneController.text.trim(),
//       bio: _bioController.text.trim(),
//       is2FAEnabled: _is2FAEnabled,
//       emailNotificationsEnabled: _emailNotificationsEnabled,
//       selectedTheme: _selectedTheme,
//       selectedLanguage: _selectedLanguage,
//       profilePicUrl: uploadedImageUrl,
//     );

//     try {
//       await _controller.saveProfile(updatedProfile);
//       setState(() {
//         _profile = updatedProfile;
//         _selectedImageFile = null;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar(
//           'Profile updated successfully!',
//           kSuccess,
//           Icons.check_circle,
//         ),
//       );
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(
//         begin: _progressAnim.value,
//         end: completion,
//       ).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar('Error saving profile: $e', kError, Icons.error),
//       );
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }

//   SnackBar _styledSnackBar(String message, Color color, IconData icon) {
//     return SnackBar(
//       content: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 22),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               message,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: color,
//       behavior: SnackBarBehavior.floating,
//       elevation: 8,
//       margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       duration: const Duration(seconds: 2),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final completion = _calculateProfileCompletion();
//     final completionPercent = (completion * 100).toStringAsFixed(0);
//     _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//       CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//     );

//     return Scaffold(
//       backgroundColor: kBg,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: kPrimaryDark,
//         title: const Text(
//           'Admin Profile',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body:
//           _isSaving
//               ? const Center(child: CircularProgressIndicator(color: kPrimary))
//               : _profile == null
//               ? Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Form(
//                   key: _formKey,
//                   child: ListView(
//                     shrinkWrap: true,
//                     children: [
//                       Center(
//                         child: Stack(
//                           alignment: Alignment.bottomRight,
//                           children: [
//                             CircleAvatar(
//                               radius: 60,
//                               backgroundColor: Colors.grey.shade200,
//                               backgroundImage:
//                                   _selectedImageFile != null
//                                       ? FileImage(
//                                         File(_selectedImageFile!.path),
//                                       )
//                                       : null,
//                               child:
//                                   _selectedImageFile == null
//                                       ? const Icon(
//                                         Icons.person,
//                                         size: 64,
//                                         color: kInfo,
//                                       )
//                                       : null,
//                             ),
//                             Material(
//                               color: Colors.transparent,
//                               child: IconButton(
//                                 icon: const Icon(
//                                   Icons.edit,
//                                   color: kPrimary,
//                                   size: 26,
//                                 ),
//                                 onPressed: _pickAndCropImage,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         'No profile found. Please enter your details below:',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: kPrimaryDark,
//                           fontSize: 18,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _fullNameController,
//                         decoration: _inputDecoration('Full Name'),
//                         validator:
//                             (val) =>
//                                 val == null || val.trim().isEmpty
//                                     ? 'Full Name is required'
//                                     : null,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _emailController,
//                         decoration: _inputDecoration('Email'),
//                         readOnly: true,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _phoneController,
//                         decoration: _inputDecoration('Phone Number'),
//                         keyboardType: TextInputType.phone,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _bioController,
//                         decoration: _inputDecoration('Bio'),
//                         maxLines: 3,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Two-Factor Authentication'),
//                         value: _is2FAEnabled,
//                         onChanged: (val) => setState(() => _is2FAEnabled = val),
//                         activeColor: kPrimary,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Email Notifications'),
//                         value: _emailNotificationsEnabled,
//                         onChanged:
//                             (val) => setState(
//                               () => _emailNotificationsEnabled = val,
//                             ),
//                         activeColor: kPrimary,
//                       ),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Theme'),
//                         value: _selectedTheme,
//                         items:
//                             _themes
//                                 .map(
//                                   (theme) => DropdownMenuItem(
//                                     value: theme,
//                                     child: Text(theme),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) =>
//                                 setState(() => _selectedTheme = val ?? 'Light'),
//                       ),
//                       const SizedBox(height: 18),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Language'),
//                         value: _selectedLanguage,
//                         items:
//                             _languages
//                                 .map(
//                                   (lang) => DropdownMenuItem(
//                                     value: lang,
//                                     child: Text(lang),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) => setState(
//                               () => _selectedLanguage = val ?? 'English',
//                             ),
//                       ),
//                       const SizedBox(height: 24),
//                       ElevatedButton(
//                         onPressed: _saveProfile,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kPrimary,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 6,
//                         ),
//                         child: const Text(
//                           'Create Profile',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 17,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//               : SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 24,
//                   horizontal: 20,
//                 ),
//                 child: _buildProfileContent(completionPercent),
//               ),
//     );
//   }

//   Widget _buildProfileContent(String completionPercent) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           Hero(
//             tag: 'profilePic',
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.white,
//                   backgroundImage:
//                       _selectedImageFile != null
//                           ? FileImage(File(_selectedImageFile!.path))
//                           : (_profile?.profilePicUrl != null
//                                   ? NetworkImage(_profile!.profilePicUrl!)
//                                   : null)
//                               as ImageProvider<Object>?,
//                   child:
//                       (_profile?.profilePicUrl == null &&
//                               _selectedImageFile == null)
//                           ? const Icon(Icons.person, size: 64, color: kInfo)
//                           : null,
//                 ),
//                 Material(
//                   color: Colors.transparent,
//                   child: IconButton(
//                     icon: const Icon(Icons.edit, color: kPrimary, size: 26),
//                     onPressed: _pickAndCropImage,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 22),
//           AnimatedBuilder(
//             animation: _progressAnimController,
//             builder:
//                 (context, _) => Column(
//                   children: [
//                     LinearProgressIndicator(
//                       value: _progressAnim.value,
//                       backgroundColor: Colors.grey.shade300,
//                       valueColor: const AlwaysStoppedAnimation(kPrimary),
//                       minHeight: 8,
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       '$completionPercent% Complete',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color:
//                             double.parse(completionPercent) >= 100
//                                 ? kSuccess
//                                 : kPrimaryDark,
//                       ),
//                     ),
//                   ],
//                 ),
//           ),
//           const SizedBox(height: 22),
//           _styledCard(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _styledLabel('Full Name'),
//                 TextFormField(
//                   controller: _fullNameController,
//                   decoration: _inputDecoration('Enter your full name'),
//                   validator:
//                       (val) =>
//                           val == null || val.trim().isEmpty
//                               ? 'Name is required'
//                               : null,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Phone Number'),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _inputDecoration('Your phone number'),
//                   keyboardType: TextInputType.phone,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Bio'),
//                 TextFormField(
//                   controller: _bioController,
//                   decoration: _inputDecoration('Short bio for your profile'),
//                   maxLines: 3,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Email'),
//                 TextFormField(
//                   initialValue: _profile?.email ?? '',
//                   decoration: _inputDecoration('Email'),
//                   readOnly: true,
//                 ),
//                 const SizedBox(height: 18),
//                 SwitchListTile(
//                   title: const Text('Two-Factor Authentication'),
//                   value: _is2FAEnabled,
//                   onChanged: (val) => setState(() => _is2FAEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 SwitchListTile(
//                   title: const Text('Email Notifications'),
//                   value: _emailNotificationsEnabled,
//                   onChanged:
//                       (val) => setState(() => _emailNotificationsEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Theme'),
//                   value: _selectedTheme,
//                   items:
//                       _themes
//                           .map(
//                             (theme) => DropdownMenuItem(
//                               value: theme,
//                               child: Text(theme),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) => setState(() => _selectedTheme = val ?? 'Light'),
//                 ),
//                 const SizedBox(height: 18),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Language'),
//                   value: _selectedLanguage,
//                   items:
//                       _languages
//                           .map(
//                             (lang) => DropdownMenuItem(
//                               value: lang,
//                               child: Text(lang),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) =>
//                           setState(() => _selectedLanguage = val ?? 'English'),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               icon:
//                   _isSaving
//                       ? const SizedBox(
//                         width: 22,
//                         height: 22,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 3,
//                         ),
//                       )
//                       : const Icon(Icons.save_alt, color: Colors.white),
//               label: const Text(
//                 'Save Profile',
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: kPrimary,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 elevation: 8,
//               ),
//               onPressed: _isSaving ? null : _saveProfile,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _styledLabel(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 2),
//     child: Text(
//       text,
//       style: TextStyle(
//         fontWeight: FontWeight.bold,
//         color: kPrimaryDark,
//         fontSize: 15,
//       ),
//     ),
//   );

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     filled: true,
//     fillColor: Colors.grey.shade50,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: kPrimary),
//     ),
//   );

//   Widget _styledCard({required Widget child}) => Card(
//     elevation: 6,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//     color: kCard,
//     child: Padding(padding: const EdgeInsets.all(18), child: child),
//   );
// }
/********************************************* */

/******************************************************************** */

// import 'dart:developer';
// import 'dart:io';
// import 'package:educourse/AdminLogin/controller/admin/admin_profile_controller.dart';
// import 'package:flutter/material.dart';
// import 'package:image_cropper/image_cropper.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:firebase_storage/firebase_storage.dart';

// // import '../../../controller/admin/admin_profile_controller.dart';
// import '../model/admin/admin_profile_model.dart';

// const Color kPrimary = Color(0xff0066ff);
// const Color kPrimaryDark = Color(0xff004d99);
// const Color kBg = Color(0xFFF7F9FA);
// const Color kSuccess = Color(0xFF2ECC71);
// const Color kError = Color(0xFFFF5267);
// const Color kInfo = Color(0xFF3498DB);
// const Color kCard = Colors.white;

// class AdminProfileScreen extends StatefulWidget {
//   final String userEmail;

//   const AdminProfileScreen({super.key, required this.userEmail});

//   @override
//   State<AdminProfileScreen> createState() => _AdminProfileScreenState();
// }

// class _AdminProfileScreenState extends State<AdminProfileScreen>
//     with TickerProviderStateMixin {
//   final AdminProfileController _controller = AdminProfileController();
//   AdminProfileModel? _profile;

//   final _formKey = GlobalKey<FormState>();
//   late TextEditingController _fullNameController;
//   late TextEditingController _phoneController;
//   late TextEditingController _bioController;
//   late TextEditingController _emailController;

//   late bool _emailNotificationsEnabled;
//   late bool _is2FAEnabled;
//   late String _selectedTheme;
//   late String _selectedLanguage;

//   bool _isSaving = false;

//   XFile? _selectedImageFile;
//   final ImagePicker _imagePicker = ImagePicker();

//   late AnimationController _progressAnimController;
//   late Animation<double> _progressAnim;

//   final List<String> _themes = ["Light", "Dark", "System Default"];
//   final List<String> _languages = ["English", "Spanish", "French"];

//   @override
//   void initState() {
//     super.initState();
//     _fullNameController = TextEditingController();
//     _phoneController = TextEditingController();
//     _bioController = TextEditingController();
//     _emailController = TextEditingController(text: widget.userEmail);
//     _emailNotificationsEnabled = true;
//     _is2FAEnabled = false;
//     _selectedTheme = "Light";
//     _selectedLanguage = "English";

//     _progressAnimController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 800),
//     );

//     _fetchProfile();
//   }

//   @override
//   void dispose() {
//     _fullNameController.dispose();
//     _phoneController.dispose();
//     _bioController.dispose();
//     _emailController.dispose();
//     _progressAnimController.dispose();
//     super.dispose();
//   }

//   Future<void> _fetchProfile() async {
//     final profile = await _controller.fetchProfileByEmail(widget.userEmail);
//     if (!mounted) return;
//     setState(() {
//       _profile = profile;
//       if (profile != null) {
//         _fullNameController.text = profile.fullName;
//         _phoneController.text = profile.phoneNumber ?? '';
//         _bioController.text = profile.bio ?? '';
//         _emailNotificationsEnabled = profile.emailNotificationsEnabled;
//         _is2FAEnabled = profile.is2FAEnabled;
//         _selectedTheme = profile.selectedTheme;
//         _selectedLanguage = profile.selectedLanguage;
//       }
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//     });
//   }

//   Future<void> _pickAndCropImage() async {
//     final XFile? pickedFile = await _imagePicker.pickImage(
//       source: ImageSource.gallery,
//     );
//     if (pickedFile == null) return;
//     final croppedFile = await ImageCropper().cropImage(
//       sourcePath: pickedFile.path,
//       aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
//       uiSettings: [
//         AndroidUiSettings(
//           toolbarTitle: 'Crop Image',
//           toolbarColor: kPrimaryDark,
//           toolbarWidgetColor: Colors.white,
//           lockAspectRatio: true,
//         ),
//         IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
//       ],
//     );
//     if (croppedFile != null) {
//       setState(() {
//         _selectedImageFile = XFile(croppedFile.path);
//       });
//     }
//   }

//   double _calculateProfileCompletion() {
//     int total = 8;
//     int filled = 0;
//     if (_fullNameController.text.trim().isNotEmpty) filled++;
//     if (_phoneController.text.trim().isNotEmpty) filled++;
//     if (_bioController.text.trim().isNotEmpty) filled++;
//     if (_emailController.text.trim().isNotEmpty) filled++;
//     if (_profile?.profilePicUrl?.isNotEmpty == true ||
//         _selectedImageFile != null)
//       filled++;
//     if (_emailNotificationsEnabled) filled++;
//     if (_is2FAEnabled) filled++;
//     if (_selectedTheme.isNotEmpty) filled++;
//     if (_selectedLanguage.isNotEmpty) filled++;
//     return filled / total;
//   }

//   Future<void> _saveProfile() async {
//     if (!_formKey.currentState!.validate()) return;
//     setState(() => _isSaving = true);

//     String? uploadedImageUrl = _profile?.profilePicUrl;

//     if (_selectedImageFile != null) {
//       try {
//         final storageRef = FirebaseStorage.instance
//             .ref()
//             .child('profile_pictures')
//             .child('${_emailController.text}.jpg');
//         await storageRef.putFile(File(_selectedImageFile!.path));
//         uploadedImageUrl = await storageRef.getDownloadURL();
//       } catch (e) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           _styledSnackBar('Image upload failed: $e', kError, Icons.error),
//         );
//         setState(() => _isSaving = false);
//         return;
//       }
//     }

//     final updatedProfile = AdminProfileModel(
//       fullName: _fullNameController.text.trim(),
//       email: _emailController.text.trim(),
//       phoneNumber: _phoneController.text.trim(),
//       bio: _bioController.text.trim(),
//       is2FAEnabled: _is2FAEnabled,
//       emailNotificationsEnabled: _emailNotificationsEnabled,
//       selectedTheme: _selectedTheme,
//       selectedLanguage: _selectedLanguage,
//       profilePicUrl: uploadedImageUrl,
//     );

//     try {
//       await _controller.saveProfile(updatedProfile);
//       setState(() {
//         _profile = updatedProfile;
//         _selectedImageFile = null;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar(
//           'Profile updated successfully!',
//           kSuccess,
//           Icons.check_circle,
//         ),
//       );
//       double completion = _calculateProfileCompletion();
//       _progressAnim = Tween<double>(
//         begin: _progressAnim.value,
//         end: completion,
//       ).animate(
//         CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//       );
//       _progressAnimController.forward(from: 0);
//       log("IMg URL BEFORE POP: $uploadedImageUrl");
//       Navigator.pop(context, uploadedImageUrl); // Return image URL here
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         _styledSnackBar('Error saving profile: $e', kError, Icons.error),
//       );
//     } finally {
//       if (mounted) setState(() => _isSaving = false);
//     }
//   }

//   SnackBar _styledSnackBar(String message, Color color, IconData icon) {
//     return SnackBar(
//       content: Row(
//         children: [
//           Icon(icon, color: Colors.white, size: 22),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Text(
//               message,
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//           ),
//         ],
//       ),
//       backgroundColor: color,
//       behavior: SnackBarBehavior.floating,
//       elevation: 8,
//       margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       duration: const Duration(seconds: 2),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final completion = _calculateProfileCompletion();
//     final completionPercent = (completion * 100).toStringAsFixed(0);
//     _progressAnim = Tween<double>(begin: 0, end: completion).animate(
//       CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
//     );

//     return Scaffold(
//       backgroundColor: kBg,
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: kPrimaryDark,
//         foregroundColor: Colors.white,
//         title: const Text(
//           'Admin Profile',
//           style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
//         ),
//         centerTitle: true,
//       ),
//       body:
//           _isSaving
//               ? const Center(child: CircularProgressIndicator(color: kPrimary))
//               : _profile == null
//               ? Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Form(
//                   key: _formKey,
//                   child: ListView(
//                     shrinkWrap: true,
//                     children: [
//                       Center(
//                         child: Stack(
//                           alignment: Alignment.bottomRight,
//                           children: [
//                             CircleAvatar(
//                               radius: 60,
//                               backgroundColor: Colors.grey.shade200,
//                               backgroundImage:
//                                   _selectedImageFile != null
//                                       ? FileImage(
//                                         File(_selectedImageFile!.path),
//                                       )
//                                       : null,
//                               child:
//                                   _selectedImageFile == null
//                                       ? const Icon(
//                                         Icons.person,
//                                         size: 64,
//                                         color: kInfo,
//                                       )
//                                       : null,
//                             ),
//                             Material(
//                               color: Colors.transparent,
//                               child: IconButton(
//                                 icon: const Icon(
//                                   Icons.edit,
//                                   color: kPrimary,
//                                   size: 26,
//                                 ),
//                                 onPressed: _pickAndCropImage,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         'No profile found. Please enter your details below:',
//                         style: TextStyle(
//                           fontWeight: FontWeight.bold,
//                           color: kPrimaryDark,
//                           fontSize: 18,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 20),
//                       TextFormField(
//                         controller: _fullNameController,
//                         decoration: _inputDecoration('Full Name'),
//                         validator:
//                             (val) =>
//                                 val == null || val.trim().isEmpty
//                                     ? 'Full Name is required'
//                                     : null,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _emailController,
//                         decoration: _inputDecoration('Email'),
//                         readOnly: true,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _phoneController,
//                         decoration: _inputDecoration('Phone Number'),
//                         keyboardType: TextInputType.phone,
//                       ),
//                       const SizedBox(height: 18),
//                       TextFormField(
//                         controller: _bioController,
//                         decoration: _inputDecoration('Bio'),
//                         maxLines: 3,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Two-Factor Authentication'),
//                         value: _is2FAEnabled,
//                         onChanged: (val) => setState(() => _is2FAEnabled = val),
//                         activeColor: kPrimary,
//                       ),
//                       SwitchListTile(
//                         title: const Text('Email Notifications'),
//                         value: _emailNotificationsEnabled,
//                         onChanged:
//                             (val) => setState(
//                               () => _emailNotificationsEnabled = val,
//                             ),
//                         activeColor: kPrimary,
//                       ),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Theme'),
//                         value: _selectedTheme,
//                         items:
//                             _themes
//                                 .map(
//                                   (theme) => DropdownMenuItem(
//                                     value: theme,
//                                     child: Text(theme),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) =>
//                                 setState(() => _selectedTheme = val ?? 'Light'),
//                       ),
//                       const SizedBox(height: 18),
//                       DropdownButtonFormField<String>(
//                         decoration: _inputDecoration('Select Language'),
//                         value: _selectedLanguage,
//                         items:
//                             _languages
//                                 .map(
//                                   (lang) => DropdownMenuItem(
//                                     value: lang,
//                                     child: Text(lang),
//                                   ),
//                                 )
//                                 .toList(),
//                         onChanged:
//                             (val) => setState(
//                               () => _selectedLanguage = val ?? 'English',
//                             ),
//                       ),
//                       const SizedBox(height: 24),
//                       ElevatedButton(
//                         onPressed: _saveProfile,
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: kPrimary,
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           elevation: 6,
//                         ),
//                         child: const Text(
//                           'Save Profile',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 17,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               )
//               : SingleChildScrollView(
//                 padding: const EdgeInsets.symmetric(
//                   vertical: 24,
//                   horizontal: 20,
//                 ),
//                 child: _buildProfileContent(completionPercent),
//               ),
//     );
//   }

//   Widget _buildProfileContent(String completionPercent) {
//     return Form(
//       key: _formKey,
//       child: Column(
//         children: [
//           Hero(
//             tag: 'profilePic',
//             child: Stack(
//               alignment: Alignment.bottomRight,
//               children: [
//                 CircleAvatar(
//                   radius: 60,
//                   backgroundColor: Colors.white,
//                   backgroundImage:
//                       _selectedImageFile != null
//                           ? FileImage(File(_selectedImageFile!.path))
//                           : (_profile?.profilePicUrl != null
//                                   ? NetworkImage(_profile!.profilePicUrl!)
//                                   : null)
//                               as ImageProvider<Object>?,
//                   child:
//                       (_profile?.profilePicUrl == null &&
//                               _selectedImageFile == null)
//                           ? const Icon(Icons.person, size: 64, color: kInfo)
//                           : null,
//                 ),
//                 Material(
//                   color: Colors.transparent,
//                   child: IconButton(
//                     icon: const Icon(Icons.edit, color: kPrimary, size: 26),
//                     onPressed: _pickAndCropImage,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 22),
//           AnimatedBuilder(
//             animation: _progressAnimController,
//             builder:
//                 (context, _) => Column(
//                   children: [
//                     LinearProgressIndicator(
//                       value: _progressAnim.value,
//                       backgroundColor: Colors.grey.shade300,
//                       valueColor: const AlwaysStoppedAnimation(kPrimary),
//                       minHeight: 8,
//                     ),
//                     const SizedBox(height: 6),
//                     Text(
//                       '$completionPercent% Complete',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         color:
//                             double.parse(completionPercent) >= 100
//                                 ? kSuccess
//                                 : kPrimaryDark,
//                       ),
//                     ),
//                   ],
//                 ),
//           ),
//           const SizedBox(height: 22),
//           _styledCard(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 _styledLabel('Full Name'),
//                 TextFormField(
//                   controller: _fullNameController,
//                   decoration: _inputDecoration('Enter your full name'),
//                   validator:
//                       (val) =>
//                           val == null || val.trim().isEmpty
//                               ? 'Name is required'
//                               : null,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Phone Number'),
//                 TextFormField(
//                   controller: _phoneController,
//                   decoration: _inputDecoration('Your phone number'),
//                   keyboardType: TextInputType.phone,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Bio'),
//                 TextFormField(
//                   controller: _bioController,
//                   decoration: _inputDecoration('Short bio for your profile'),
//                   maxLines: 3,
//                 ),
//                 const SizedBox(height: 18),
//                 _styledLabel('Email'),
//                 TextFormField(
//                   initialValue: _profile?.email ?? '',
//                   decoration: _inputDecoration('Email'),
//                   readOnly: true,
//                 ),
//                 const SizedBox(height: 18),
//                 SwitchListTile(
//                   title: const Text('Two-Factor Authentication'),
//                   value: _is2FAEnabled,
//                   onChanged: (val) => setState(() => _is2FAEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 SwitchListTile(
//                   title: const Text('Email Notifications'),
//                   value: _emailNotificationsEnabled,
//                   onChanged:
//                       (val) => setState(() => _emailNotificationsEnabled = val),
//                   activeColor: kPrimary,
//                 ),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Theme'),
//                   value: _selectedTheme,
//                   items:
//                       _themes
//                           .map(
//                             (theme) => DropdownMenuItem(
//                               value: theme,
//                               child: Text(theme),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) => setState(() => _selectedTheme = val ?? 'Light'),
//                 ),
//                 const SizedBox(height: 18),
//                 DropdownButtonFormField<String>(
//                   decoration: _inputDecoration('Select Language'),
//                   value: _selectedLanguage,
//                   items:
//                       _languages
//                           .map(
//                             (lang) => DropdownMenuItem(
//                               value: lang,
//                               child: Text(lang),
//                             ),
//                           )
//                           .toList(),
//                   onChanged:
//                       (val) =>
//                           setState(() => _selectedLanguage = val ?? 'English'),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 24),
//           SizedBox(
//             width: double.infinity,
//             child: ElevatedButton.icon(
//               icon:
//                   _isSaving
//                       ? const SizedBox(
//                         width: 22,
//                         height: 22,
//                         child: CircularProgressIndicator(
//                           color: Colors.white,
//                           strokeWidth: 3,
//                         ),
//                       )
//                       : const Icon(Icons.save_alt, color: Colors.white),
//               label: const Text(
//                 'Save Profile',
//                 style: TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: kPrimary,
//                 padding: const EdgeInsets.symmetric(vertical: 14),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 elevation: 8,
//               ),
//               onPressed: _isSaving ? null : _saveProfile,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _styledLabel(String text) => Padding(
//     padding: const EdgeInsets.only(bottom: 6, left: 2),
//     child: Text(
//       text,
//       style: TextStyle(
//         fontWeight: FontWeight.bold,
//         color: kPrimaryDark,
//         fontSize: 15,
//       ),
//     ),
//   );

//   InputDecoration _inputDecoration(String hint) => InputDecoration(
//     hintText: hint,
//     filled: true,
//     fillColor: Colors.grey.shade50,
//     contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//     enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: const BorderSide(color: Color(0xFFE9ECEF)),
//     ),
//     focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: kPrimary),
//     ),
//   );

//   Widget _styledCard({required Widget child}) => Card(
//     elevation: 6,
//     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//     color: kCard,
//     child: Padding(padding: const EdgeInsets.all(18), child: child),
//   );
// }

// ignore_for_file: sort_child_properties_last

import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';

import 'package:educourse/AdminLogin/controller/admin/admin_profile_controller.dart';
import '../model/admin/admin_profile_model.dart';

// --- COLOR CONSTANTS ---
const Color kPrimary = Color(0xff0066ff); // Main Blue
const Color kPrimaryDark = Color(0xff004d99); // Dark Blue Text
const Color kBg = Color(0xFFF7F9FA); // Light Background
const Color kSuccess = Color(0xFF2ECC71);
const Color kError = Color(0xFFFF5267);
const Color kInfo = Color(0xFF3498DB);
const Color kCard = Colors.white;

// NEW DARK MODE COLORS
const Color kDarkBg = Color(0xFF1F2937); // Dark Gray background
const Color kDarkCard = Color(0xFF374151); // Slightly lighter gray for cards
const Color kDarkText = Color(0xFFF9FAFB); // White/Light text
const Color kDarkHint = Color(0xFFA0AEC0); // Light gray hint text

class AdminProfileScreen extends StatefulWidget {
  final String userEmail;

  const AdminProfileScreen({super.key, required this.userEmail});

  @override
  State<AdminProfileScreen> createState() => _AdminProfileScreenState();
}

class _AdminProfileScreenState extends State<AdminProfileScreen>
    with TickerProviderStateMixin {
  final AdminProfileController _controller = AdminProfileController();
  AdminProfileModel? _profile;

  final _formKey = GlobalKey<FormState>();
  late TextEditingController _fullNameController;
  late TextEditingController _phoneController;
  late TextEditingController _bioController;
  late TextEditingController _emailController;

  late bool _emailNotificationsEnabled;
  late bool _is2FAEnabled;
  late String _selectedTheme;
  late String _selectedLanguage;

  bool _isSaving = false;

  XFile? _selectedImageFile;
  final ImagePicker _imagePicker = ImagePicker();

  late AnimationController _progressAnimController;
  late Animation<double> _progressAnim;

  final List<String> _themes = ["Light", "Dark", "System Default"];
  final List<String> _languages = ["English", "Spanish", "French"];

  @override
  void initState() {
    super.initState();
    _fullNameController = TextEditingController();
    _phoneController = TextEditingController();
    _bioController = TextEditingController();
    _emailController = TextEditingController(text: widget.userEmail);
    _emailNotificationsEnabled = true;
    _is2FAEnabled = false;
    _selectedTheme = "Light";
    _selectedLanguage = "English";

    _progressAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fetchProfile();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _bioController.dispose();
    _emailController.dispose();
    _progressAnimController.dispose();
    super.dispose();
  }

  Future<void> _fetchProfile() async {
    final profile = await _controller.fetchProfileByEmail(widget.userEmail);
    if (!mounted) return;
    setState(() {
      _profile = profile;
      if (profile != null) {
        _fullNameController.text = profile.fullName;
        _phoneController.text = profile.phoneNumber ?? '';
        _bioController.text = profile.bio ?? '';
        _emailNotificationsEnabled = profile.emailNotificationsEnabled;
        _is2FAEnabled = profile.is2FAEnabled;
        _selectedTheme = profile.selectedTheme;
        _selectedLanguage = profile.selectedLanguage;
      }
      double completion = _calculateProfileCompletion();
      _progressAnim = Tween<double>(begin: 0, end: completion).animate(
        CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
      );
      _progressAnimController.forward(from: 0);
    });
  }

  Future<void> _pickAndCropImage() async {
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile == null) return;
    final croppedFile = await ImageCropper().cropImage(
      sourcePath: pickedFile.path,
      aspectRatio: const CropAspectRatio(ratioX: 1, ratioY: 1),
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Crop Image',
          toolbarColor: kPrimaryDark,
          toolbarWidgetColor: Colors.white,
          lockAspectRatio: true,
        ),
        IOSUiSettings(title: 'Crop Image', aspectRatioLockEnabled: true),
      ],
    );
    if (croppedFile != null) {
      setState(() {
        _selectedImageFile = XFile(croppedFile.path);
      });
    }
  }

  double _calculateProfileCompletion() {
    int total = 8;
    int filled = 0;
    if (_fullNameController.text.trim().isNotEmpty) filled++;
    if (_phoneController.text.trim().isNotEmpty) filled++;
    if (_bioController.text.trim().isNotEmpty) filled++;
    if (_emailController.text.trim().isNotEmpty) filled++;
    if (_profile?.profilePicUrl?.isNotEmpty == true ||
        _selectedImageFile != null)
      filled++;
    if (_emailNotificationsEnabled) filled++;
    if (_is2FAEnabled) filled++;
    if (_selectedTheme.isNotEmpty) filled++;
    if (_selectedLanguage.isNotEmpty) filled++;
    return filled / total;
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSaving = true);

    String? uploadedImageUrl = _profile?.profilePicUrl;

    if (_selectedImageFile != null) {
      try {
        final storageRef = FirebaseStorage.instance
            .ref()
            .child('profile_pictures')
            .child('${_emailController.text}.jpg');
        await storageRef.putFile(File(_selectedImageFile!.path));
        uploadedImageUrl = await storageRef.getDownloadURL();
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          _styledSnackBar('Image upload failed: $e', kError, Icons.error),
        );
        setState(() => _isSaving = false);
        return;
      }
    }

    final updatedProfile = AdminProfileModel(
      fullName: _fullNameController.text.trim(),
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      bio: _bioController.text.trim(),
      is2FAEnabled: _is2FAEnabled,
      emailNotificationsEnabled: _emailNotificationsEnabled,
      selectedTheme: _selectedTheme,
      selectedLanguage: _selectedLanguage,
      profilePicUrl: uploadedImageUrl,
    );

    try {
      await _controller.saveProfile(updatedProfile);
      setState(() {
        _profile = updatedProfile;
        _selectedImageFile = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        _styledSnackBar(
          'Profile updated successfully!',
          kSuccess,
          Icons.check_circle,
        ),
      );
      double completion = _calculateProfileCompletion();
      _progressAnim = Tween<double>(
        begin: _progressAnim.value,
        end: completion,
      ).animate(
        CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
      );
      _progressAnimController.forward(from: 0);
      log("IMg URL BEFORE POP: $uploadedImageUrl");
      Navigator.pop(context, uploadedImageUrl); // Return image URL here
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        _styledSnackBar('Error saving profile: $e', kError, Icons.error),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  SnackBar _styledSnackBar(String message, Color color, IconData icon) {
    return SnackBar(
      content: Row(
        children: [
          Icon(icon, color: Colors.white, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      backgroundColor: color,
      behavior: SnackBarBehavior.floating,
      elevation: 8,
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 2),
    );
  }

  // NOTE: Ab yeh function dynamic colors leta hai
  Widget _styledLabel(String text, Color textColor) => Padding(
    padding: const EdgeInsets.only(bottom: 6, left: 2),
    child: Text(
      text,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: textColor,
        fontSize: 15,
      ),
    ),
  );

  // NOTE: Ab yeh function dynamic colors leta hai
  InputDecoration _inputDecoration(
    String hint,
    Color fillColor,
    Color hintColor,
    Color focusColor,
  ) {
    // Check if Dark Mode is active for border colors
    final isDarkMode = _selectedTheme == "Dark";

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: hintColor),
      filled: true,
      fillColor: fillColor,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: isDarkMode ? kDarkCard : const Color(0xFFE9ECEF),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: focusColor, width: 2),
      ),
    );
  }

  // NOTE: Ab yeh function dynamic colors leta hai
  Widget _styledCard({required Widget child, required Color cardColor}) => Card(
    elevation: 6,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    color: cardColor,
    child: Padding(padding: const EdgeInsets.all(18), child: child),
  );

  @override
  Widget build(BuildContext context) {
    // ✅ DYNAMIC COLOR VARIABLES DEFINITION
    final isDarkMode = _selectedTheme == "Dark";
    final Color primary = isDarkMode ? kPrimary : kPrimary;
    final Color primaryDark =
        isDarkMode ? kDarkText : kPrimaryDark; // Label Text Color
    final Color cardColor = isDarkMode ? kDarkCard : kCard;
    final Color bgColor = isDarkMode ? kDarkBg : kBg;
    final Color formFieldBg = isDarkMode ? kDarkCard : Colors.grey.shade50;
    final Color textColor = isDarkMode ? kDarkText : Colors.black;
    final Color hintColor = isDarkMode ? kDarkHint : Colors.grey.shade600;

    // SwitchListTile text color is handled via Theme context below

    final completion = _calculateProfileCompletion();
    final completionPercent = (completion * 100).toStringAsFixed(0);
    _progressAnim = Tween<double>(begin: 0, end: completion).animate(
      CurvedAnimation(parent: _progressAnimController, curve: Curves.easeOut),
    );

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDarkMode ? kPrimaryDark : kPrimaryDark,
        foregroundColor: Colors.white,
        title: const Text(
          'Admin Profile',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
      ),
      body:
          _isSaving
              ? Center(child: CircularProgressIndicator(color: kPrimary))
              : _profile == null
              ? Padding(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      Center(
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey.shade200,
                              backgroundImage:
                                  _selectedImageFile != null
                                      ? FileImage(
                                        File(_selectedImageFile!.path),
                                      )
                                      : null,
                              child:
                                  _selectedImageFile == null
                                      ? const Icon(
                                        Icons.person,
                                        size: 64,
                                        color: kInfo,
                                      )
                                      : null,
                            ),
                            Material(
                              color: Colors.transparent,
                              child: IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: kPrimary,
                                  size: 26,
                                ),
                                onPressed: _pickAndCropImage,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        'No profile found. Please enter your details below:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: kPrimaryDark,
                          fontSize: 18,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      TextFormField(
                        controller: _fullNameController,
                        decoration: _inputDecoration(
                          'Full Name',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        validator:
                            (val) =>
                                val == null || val.trim().isEmpty
                                    ? 'Full Name is required'
                                    : null,
                        style: TextStyle(color: textColor), // Dynamic
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _emailController,
                        decoration: _inputDecoration(
                          'Email',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        readOnly: true,
                        style: TextStyle(color: hintColor), // Dynamic
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _phoneController,
                        decoration: _inputDecoration(
                          'Phone Number',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        keyboardType: TextInputType.phone,
                        style: TextStyle(color: textColor), // Dynamic
                      ),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _bioController,
                        decoration: _inputDecoration(
                          'Bio',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        maxLines: 3,
                        style: TextStyle(color: textColor), // Dynamic
                      ),
                      SwitchListTile(
                        title: const Text('Two-Factor Authentication'),
                        value: _is2FAEnabled,
                        onChanged: (val) => setState(() => _is2FAEnabled = val),
                        activeColor: kPrimary,
                      ),
                      SwitchListTile(
                        title: const Text('Email Notifications'),
                        value: _emailNotificationsEnabled,
                        onChanged:
                            (val) => setState(
                              () => _emailNotificationsEnabled = val,
                            ),
                        activeColor: kPrimary,
                      ),
                      DropdownButtonFormField<String>(
                        decoration: _inputDecoration(
                          'Select Theme',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        value: _selectedTheme,
                        items:
                            _themes
                                .map(
                                  (theme) => DropdownMenuItem(
                                    value: theme,
                                    child: Text(
                                      theme,
                                      style: TextStyle(color: textColor),
                                    ), // Dynamic
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (val) =>
                                setState(() => _selectedTheme = val ?? 'Light'),
                        dropdownColor: formFieldBg, // Dynamic
                        style: TextStyle(color: textColor), // Dynamic
                      ),
                      const SizedBox(height: 18),
                      DropdownButtonFormField<String>(
                        decoration: _inputDecoration(
                          'Select Language',
                          formFieldBg,
                          hintColor,
                          primary,
                        ), // Dynamic
                        value: _selectedLanguage,
                        items:
                            _languages
                                .map(
                                  (lang) => DropdownMenuItem(
                                    value: lang,
                                    child: Text(
                                      lang,
                                      style: TextStyle(color: textColor),
                                    ), // Dynamic
                                  ),
                                )
                                .toList(),
                        onChanged:
                            (val) => setState(
                              () => _selectedLanguage = val ?? 'English',
                            ),
                        dropdownColor: formFieldBg, // Dynamic
                        style: TextStyle(color: textColor), // Dynamic
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: kPrimary,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 6,
                        ),
                        child: const Text(
                          'Create Profile',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              : SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  vertical: 24,
                  horizontal: 20,
                ),
                child: _buildProfileContent(
                  completionPercent,
                  cardColor,
                  textColor,
                  formFieldBg,
                  hintColor,
                ),
              ),
    );
  }

  Widget _buildProfileContent(
    String completionPercent,
    Color cardColor,
    Color textColor,
    Color formFieldBg,
    Color hintColor,
  ) {
    // Determine the color for the primary labels (kPrimaryDark in light mode, kDarkText in dark mode)
    final Color labelColor = textColor == kDarkText ? kDarkText : kPrimaryDark;

    return Form(
      key: _formKey,
      child: Column(
        children: [
          Hero(
            tag: 'profilePic',
            child: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Colors.white,
                  backgroundImage:
                      _selectedImageFile != null
                          ? FileImage(File(_selectedImageFile!.path))
                          : (_profile?.profilePicUrl != null
                                  ? NetworkImage(_profile!.profilePicUrl!)
                                  : null)
                              as ImageProvider<Object>?,
                  child:
                      (_profile?.profilePicUrl == null &&
                              _selectedImageFile == null)
                          ? const Icon(Icons.person, size: 64, color: kInfo)
                          : null,
                ),
                Material(
                  color: Colors.transparent,
                  child: IconButton(
                    icon: const Icon(Icons.edit, color: kPrimary, size: 26),
                    onPressed: _pickAndCropImage,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          AnimatedBuilder(
            animation: _progressAnimController,
            builder:
                (context, _) => Column(
                  children: [
                    LinearProgressIndicator(
                      value: _progressAnim.value,
                      backgroundColor: Colors.grey.shade300,
                      valueColor: const AlwaysStoppedAnimation(kPrimary),
                      minHeight: 8,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '$completionPercent% Complete',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color:
                            double.parse(completionPercent) >= 100
                                ? kSuccess
                                : kPrimaryDark,
                      ),
                    ),
                  ],
                ),
          ),
          const SizedBox(height: 22),
          _styledCard(
            cardColor: cardColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _styledLabel('Full Name', labelColor),
                TextFormField(
                  controller: _fullNameController,
                  decoration: _inputDecoration(
                    'Enter your full name',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  validator:
                      (val) =>
                          val == null || val.trim().isEmpty
                              ? 'Name is required'
                              : null,
                  style: TextStyle(color: textColor),
                ),
                const SizedBox(height: 18),
                _styledLabel('Phone Number', labelColor),
                TextFormField(
                  controller: _phoneController,
                  decoration: _inputDecoration(
                    'Your phone number',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  keyboardType: TextInputType.phone,
                  style: TextStyle(color: textColor),
                ),
                const SizedBox(height: 18),
                _styledLabel('Bio', labelColor),
                TextFormField(
                  controller: _bioController,
                  decoration: _inputDecoration(
                    'Short bio for your profile',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  maxLines: 3,
                  style: TextStyle(color: textColor),
                ),
                const SizedBox(height: 18),
                _styledLabel('Email', labelColor),
                TextFormField(
                  initialValue: _profile?.email ?? '',
                  decoration: _inputDecoration(
                    'Email',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  readOnly: true,
                  style: TextStyle(color: hintColor),
                ),
                const SizedBox(height: 18),
                // Switch Tiles
                Theme(
                  data: Theme.of(context).copyWith(
                    unselectedWidgetColor: hintColor,
                    listTileTheme: ListTileThemeData(textColor: textColor),
                  ),
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: Text(
                          'Two-Factor Authentication',
                          style: TextStyle(color: textColor),
                        ),
                        value: _is2FAEnabled,
                        onChanged: (val) => setState(() => _is2FAEnabled = val),
                        activeColor: kPrimary,
                      ),
                      SwitchListTile(
                        title: Text(
                          'Email Notifications',
                          style: TextStyle(color: textColor),
                        ),
                        value: _emailNotificationsEnabled,
                        onChanged:
                            (val) => setState(
                              () => _emailNotificationsEnabled = val,
                            ),
                        activeColor: kPrimary,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                // Dropdowns
                _styledLabel('Select Theme', labelColor),
                DropdownButtonFormField<String>(
                  decoration: _inputDecoration(
                    'Select Theme',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  value: _selectedTheme,
                  items:
                      _themes
                          .map(
                            (theme) => DropdownMenuItem(
                              value: theme,
                              child: Text(
                                theme,
                                style: TextStyle(color: textColor),
                              ),
                            ),
                          )
                          .toList(),
                  onChanged:
                      (val) => setState(() => _selectedTheme = val ?? 'Light'),
                  dropdownColor: formFieldBg,
                  style: TextStyle(color: textColor),
                ),
                const SizedBox(height: 18),
                _styledLabel('Select Language', labelColor),
                DropdownButtonFormField<String>(
                  decoration: _inputDecoration(
                    'Select Language',
                    formFieldBg,
                    hintColor,
                    kPrimary,
                  ),
                  value: _selectedLanguage,
                  items:
                      _languages
                          .map(
                            (lang) => DropdownMenuItem(
                              value: lang,
                              child: Text(
                                lang,
                                style: TextStyle(color: textColor),
                              ),
                            ),
                          )
                          .toList(),
                  onChanged:
                      (val) =>
                          setState(() => _selectedLanguage = val ?? 'English'),
                  dropdownColor: formFieldBg,
                  style: TextStyle(color: textColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon:
                  _isSaving
                      ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 3,
                        ),
                      )
                      : const Icon(Icons.save_alt, color: Colors.white),
              label: const Text(
                'Save Profile',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimary,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 8,
              ),
              onPressed: _isSaving ? null : _saveProfile,
            ),
          ),
        ],
      ),
    );
  }
}
