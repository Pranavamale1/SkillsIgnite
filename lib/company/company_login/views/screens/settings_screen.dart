// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import 'package:image_picker/image_picker.dart';
// // import 'package:super_x_company_portal/companyLogin/views/screens/help_and%20_support_screen.dart';
// import 'dart:io'; // Required for File type
// import '../../controllers/auth_controller.dart';
// import '../../controllers/theme_controller.dart';
// import '../../theme/app_theme.dart';
// import '../widgets/top_app_bar.dart';
// import '../widgets/custom_text_field.dart';
// import '../widgets/gradient_button.dart';
// import 'help_and _support_screen.dart';
// // Required for navigation

// class SettingsScreen extends StatefulWidget {
//   const SettingsScreen({super.key});

//   @override
//   State<SettingsScreen> createState() => _SettingsScreenState();
// }

// class _SettingsScreenState extends State<SettingsScreen> {
//   final _formKey = GlobalKey<FormState>();

//   // State for image file and picker instance
//   File? _logoFile;
//   final ImagePicker _picker = ImagePicker();
//   final bool _isVerified = true;

//   // CRITICAL FIX: State to control the visibility of the edit form
//   bool _showEditProfileFields = false;

//   // Mock initialization of profile fields (For demonstration/editing)
//   late TextEditingController _companyNameController;
//   late TextEditingController _emailController;
//   late TextEditingController _phoneController;
//   late TextEditingController _addressController;
//   late TextEditingController _websiteController;
//   late TextEditingController _descriptionController;

//   @override
//   void initState() {
//     super.initState();
//     // Initialize controllers with mock data
//     _companyNameController = TextEditingController(text: 'TechCorp Solutions');
//     _emailController = TextEditingController(text: 'contact@techcorp.com');
//     _phoneController = TextEditingController(text: '+91 98765 43210');
//     _addressController = TextEditingController(
//       text: 'Bangalore, Karnataka, India',
//     );
//     _websiteController = TextEditingController(
//       text: 'https://www.techcorp.com',
//     );
//     _descriptionController = TextEditingController(
//       text:
//           'Leading technology solutions provider focused on innovation and excellence.',
//     );
//   }

//   @override
//   void dispose() {
//     _companyNameController.dispose();
//     _emailController.dispose();
//     _phoneController.dispose();
//     _addressController.dispose();
//     _websiteController.dispose();
//     _descriptionController.dispose();
//     super.dispose();
//   }

//   // --- Image Picker Functionality ---
//   Future<void> _pickProfileImage() async {
//     final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//     if (image != null) {
//       setState(() {
//         _logoFile = File(image.path);
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(const SnackBar(content: Text('Profile Photo Updated!')));
//       });
//     }
//   }

//   void _saveProfile() {
//     if (_formKey.currentState!.validate()) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Profile updated successfully')),
//       );
//     }
//   }

//   void _handleLogout() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Logout'),
//         content: const Text('Are you sure you want to logout?'),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () {
//               Provider.of<AuthController>(context, listen: false).logout();
//               Navigator.pop(context); // Close dialog
//               Navigator.pop(context); // Go back to the dashboard/main view
//             },
//             style: TextButton.styleFrom(foregroundColor: AppTheme.errorColor),
//             child: const Text('Logout'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _uploadDocument(String documentName) {
//     // Placeholder for actual FilePicker/ImagePicker implementation
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('Placeholder: Opening file picker for $documentName...'),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final themeController = Provider.of<ThemeController>(context);
//     final cardBackgroundColor = Theme.of(context).cardColor;

//     return Scaffold(
//       appBar: TopAppBar(
//         centerTitle: true,
//         title: 'Settings',
//         onBackPressed: () => Navigator.pop(context),
//       ),
//       body: Form(
//         key: _formKey,
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               // --- PROFILE PHOTO AND CAMERA ---
//               Center(
//                 child: Stack(
//                   children: [
//                     CircleAvatar(
//                       radius: 50,
//                       backgroundColor: AppTheme.mutedColor,
//                       backgroundImage: _logoFile != null
//                           ? FileImage(_logoFile!)
//                           : null,
//                       child: _logoFile == null
//                           ? const Icon(
//                               LucideIcons.building2,
//                               size: 50,
//                               color: AppTheme.primaryColor,
//                             )
//                           : null,
//                     ),
//                     Positioned(
//                       bottom: 0,
//                       right: 0,
//                       child: GestureDetector(
//                         onTap: _pickProfileImage,
//                         child: Container(
//                           width: 32,
//                           height: 32,
//                           decoration: BoxDecoration(
//                             color: AppTheme.primaryColor,
//                             borderRadius: BorderRadius.circular(16),
//                             border: Border.all(color: Colors.white, width: 2),
//                           ),
//                           child: const Icon(
//                             LucideIcons.camera,
//                             size: 16,
//                             color: Colors.white,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),

//               const SizedBox(height: 32),

//               // --- 1. EDIT PROFILE ACTION TILE (The Toggle Button) ---
//               _SettingsTile(
//                 icon: LucideIcons.user,
//                 title: 'Edit Company Profile',
//                 subtitle: _showEditProfileFields
//                     ? 'Hide details'
//                     : 'Update company information and documents.',
//                 trailing: Icon(
//                   _showEditProfileFields
//                       ? LucideIcons.chevronUp
//                       : LucideIcons.chevronDown,
//                   color: AppTheme.mutedForeground,
//                 ),
//                 onTap: () {
//                   setState(() {
//                     _showEditProfileFields =
//                         !_showEditProfileFields; // Toggle visibility
//                   });
//                 },
//               ),

//               // --- 2. ANIMATED PROFILE EDITING PANEL (The core fix for smooth display) ---
//               AnimatedSize(
//                 duration: const Duration(milliseconds: 300),
//                 curve: Curves.easeInOut,
//                 child: Visibility(
//                   visible: _showEditProfileFields,
//                   maintainState: true,
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Divider(height: 30),

//                       // Company Information Header
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           Text(
//                             'Company Details',
//                             style: Theme.of(context).textTheme.titleLarge,
//                           ),
//                           const SizedBox(width: 8),
//                           if (_isVerified)
//                             Tooltip(
//                               message: 'Verified Account',
//                               child: Container(
//                                 padding: const EdgeInsets.all(4),
//                                 decoration: BoxDecoration(
//                                   color: AppTheme.primaryColor,
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: const Icon(
//                                   LucideIcons.check,
//                                   size: 16,
//                                   color: Colors.white,
//                                 ),
//                               ),
//                             ),
//                         ],
//                       ),
//                       const SizedBox(height: 16),

//                       // Editable Fields
//                       CustomTextField(
//                         controller: _companyNameController,
//                         labelText: 'Company Name',
//                         validator: (v) => (v == null || v.isEmpty)
//                             ? 'Please enter company name'
//                             : null,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomTextField(
//                         controller: _emailController,
//                         labelText: 'Email',
//                         keyboardType: TextInputType.emailAddress,
//                         validator: (v) =>
//                             (v == null || v.isEmpty || !v.contains('@'))
//                             ? 'Please enter valid email'
//                             : null,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomTextField(
//                         controller: _phoneController,
//                         labelText: 'Phone',
//                         keyboardType: TextInputType.phone,
//                         validator: (v) => (v == null || v.isEmpty)
//                             ? 'Please enter phone number'
//                             : null,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomTextField(
//                         controller: _addressController,
//                         labelText: 'Address',
//                         maxLines: 2,
//                         validator: (v) => (v == null || v.isEmpty)
//                             ? 'Please enter address'
//                             : null,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomTextField(
//                         controller: _websiteController,
//                         labelText: 'Website',
//                         keyboardType: TextInputType.url,
//                       ),
//                       const SizedBox(height: 16),
//                       CustomTextField(
//                         controller: _descriptionController,
//                         labelText: 'Description',
//                         maxLines: 4,
//                       ),

//                       const SizedBox(height: 32),

//                       // Document Upload Section
//                       Text(
//                         'Documents for Validation',
//                         style: Theme.of(context).textTheme.titleLarge,
//                       ),
//                       const SizedBox(height: 16),
//                       _DocumentUploadTile(
//                         title: 'Company Registration Certificate',
//                         onUpload: () =>
//                             _uploadDocument('Registration Certificate'),
//                         cardColor: cardBackgroundColor,
//                       ),
//                       _DocumentUploadTile(
//                         title: 'Tax/GST Documents',
//                         onUpload: () => _uploadDocument('Tax/GST Documents'),
//                         cardColor: cardBackgroundColor,
//                       ),
//                       _DocumentUploadTile(
//                         title: 'Authorized Signatory Proof',
//                         onUpload: () => _uploadDocument('Signatory Proof'),
//                         cardColor: cardBackgroundColor,
//                       ),
//                       const SizedBox(height: 16),

//                       GradientButton(
//                         text: 'Save Changes',
//                         onPressed: _saveProfile,
//                         width: double.infinity,
//                       ),
//                       const SizedBox(height: 16),
//                     ],
//                   ),
//                 ),
//               ),

//               // --- 3. PREFERENCES & LOGOUT SECTION ---
//               const SizedBox(height: 32),
//               Text(
//                 'Preferences',
//                 style: Theme.of(context).textTheme.titleLarge,
//               ),
//               const SizedBox(height: 16),

//               // Dark Mode Toggle
//               ListTile(
//                 leading: Container(
//                   width: 40,
//                   height: 40,
//                   decoration: BoxDecoration(
//                     color: Theme.of(context).colorScheme.surface,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: Icon(
//                     LucideIcons.moon,
//                     size: 20,
//                     color: AppTheme.primaryColor,
//                   ),
//                 ),
//                 title: const Text('Dark Mode'),
//                 subtitle: const Text('Toggle app theme visibility.'),
//                 trailing: Switch(
//                   value: themeController.isDarkMode,
//                   onChanged: themeController.toggleTheme,
//                   activeColor: AppTheme.secondaryColor,
//                 ),
//                 onTap: () =>
//                     themeController.toggleTheme(!themeController.isDarkMode),
//               ),

//               _SettingsTile(
//                 icon: LucideIcons.bell,
//                 title: 'Notifications',
//                 subtitle: 'Manage notification preferences',
//                 onTap: () {},
//               ),
//               _SettingsTile(
//                 icon: LucideIcons.shield,
//                 title: 'Privacy',
//                 subtitle: 'Privacy and data settings',
//                 onTap: () {},
//               ),

//               _SettingsTile(
//                 icon: LucideIcons.helpCircle,
//                 title: 'Help & Support',
//                 subtitle: 'Get help and contact support',
//                 onTap: () {
//                   Navigator.of(context).push(
//                     MaterialPageRoute(
//                       builder: (_) => const HelpAndSupportScreen(),
//                     ),
//                   );
//                 },
//               ),

//               const SizedBox(height: 32),

//               OutlinedButton.icon(
//                 onPressed: _handleLogout,
//                 icon: const Icon(LucideIcons.logOut),
//                 label: const Text('Logout'),
//                 style: OutlinedButton.styleFrom(
//                   minimumSize: const Size(double.infinity, 56),
//                   foregroundColor: AppTheme.errorColor,
//                   side: const BorderSide(color: AppTheme.errorColor),
//                 ),
//               ),

//               _SettingsTile(
//                 icon: LucideIcons.info,
//                 title: 'About',
//                 subtitle: 'App version and information',
//                 onTap: () {},
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _SettingsTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String subtitle;
//   final VoidCallback onTap;
//   final Widget? trailing;

//   const _SettingsTile({
//     required this.icon,
//     required this.title,
//     required this.subtitle,
//     required this.onTap,
//     this.trailing,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final leadingBackgroundColor = Theme.of(context).colorScheme.surface;
//     final textColor = Theme.of(context).colorScheme.onSurface;

//     return ListTile(
//       leading: Container(
//         width: 40,
//         height: 40,
//         decoration: BoxDecoration(
//           color: leadingBackgroundColor,
//           borderRadius: BorderRadius.circular(10),
//         ),
//         child: Icon(icon, size: 20, color: AppTheme.primaryColor),
//       ),
//       title: Text(title, style: TextStyle(color: textColor)),
//       subtitle: Text(
//         subtitle,
//         style: TextStyle(color: AppTheme.mutedForeground),
//       ),
//       trailing:
//           trailing ??
//           Icon(LucideIcons.chevronRight, color: AppTheme.mutedForeground),
//       onTap: onTap,
//     );
//   }
// }

// class _DocumentUploadTile extends StatelessWidget {
//   final String title;
//   final VoidCallback onUpload;
//   final Color cardColor;

//   const _DocumentUploadTile({
//     required this.title,
//     required this.onUpload,
//     required this.cardColor,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final textColor = Theme.of(context).colorScheme.onSurface;

//     return Card(
//       color: cardColor,
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Expanded(
//               child: Text(
//                 title,
//                 style: TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: textColor,
//                 ),
//               ),
//             ),
//             TextButton.icon(
//               onPressed: onUpload,
//               icon: const Icon(LucideIcons.upload, size: 18),
//               label: const Text('Upload'),
//               style: TextButton.styleFrom(
//                 foregroundColor: AppTheme.secondaryColor,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io'; // Required for File type
import '../../controllers/auth_controller.dart';
import '../../controllers/theme_controller.dart';
import '../../theme/app_theme.dart';
import '../widgets/top_app_bar.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gradient_button.dart';
import 'help_and _support_screen.dart'; // Ensure filename is correct if space exists

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  File? _logoFile;
  final ImagePicker _picker = ImagePicker();
  final bool _isVerified = true; // Placeholder
  bool _showEditProfileFields = false;

  // Use late initialization for controllers if they depend on initial data
  late TextEditingController _companyNameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _websiteController;
  late TextEditingController _descriptionController;

  @override
  void initState() {
    super.initState();
    // Initialize controllers with data from AuthController if available, else use placeholders
    // Use addPostFrameCallback to access provider safely in initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final authController = Provider.of<AuthController>(
        context,
        listen: false,
      );
      if (mounted) {
        // Check if widget is still in the tree
        setState(() {
          _companyNameController = TextEditingController(
            text: authController.companyName ?? 'Your Company Name',
          );
          _emailController = TextEditingController(
            text: authController.companyEmail ?? 'your.email@company.com',
          );
          // TODO: Add phone, address, website, description fields to AuthController and Firestore model
          _phoneController = TextEditingController(
            text: '+91 98765 43210',
          ); // Placeholder
          _addressController = TextEditingController(
            text: 'Your Company Address',
          ); // Placeholder
          _websiteController = TextEditingController(
            text: 'https://yourwebsite.com',
          ); // Placeholder
          _descriptionController = TextEditingController(
            text: 'Your company description.',
          ); // Placeholder

          // Load existing logo if URL is available
          // Note: This only loads the URL, doesn't allow editing the displayed network image directly
          // If you want editing, you'll need to handle the File vs URL state more carefully.
          // String? logoUrl = authController.companyLogoUrl;
          // if (logoUrl != null && logoUrl.isNotEmpty) {
          //    // You might store the URL to display, but _logoFile handles the picked image
          // }
        });
      }
    });

    // Initialize with empty controllers initially before provider data is ready
    _companyNameController = TextEditingController();
    _emailController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
    _websiteController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _companyNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _websiteController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickProfileImage() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (image != null && mounted) {
      setState(() {
        _logoFile = File(image.path);
        // TODO: Add logic to upload the new _logoFile to Firebase Storage
        // and update the logoUrl in Firestore via AuthController
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Logo selected. Save changes to upload.'),
          ), // Changed message
        );
      });
    }
  }

  void _saveProfile() {
    if (_formKey.currentState!.validate()) {
      // TODO: Implement profile saving logic
      // 1. Get values from controllers (_companyNameController.text, etc.)
      // 2. Call a method in AuthController (e.g., updateCompanyProfile)
      // 3. Pass the new data and potentially the _logoFile if it changed.
      // 4. AuthController handles uploading new logo (if any) and updating Firestore.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile saved successfully! (Placeholder)'),
        ),
      );
      // Optionally hide fields after saving
      // setState(() => _showEditProfileFields = false);
    }
  }

  // --- CORRECTED LOGOUT LOGIC ---
  // --- START OF UPDATED _handleLogout BLOCK ---
  void _handleLogout() {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Confirm Logout'),
            content: const Text('Are you sure you want to log out?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext), // Close dialog
                child: const Text('Cancel'),
              ),
              TextButton(
                // Make onPressed async to await logout if needed
                onPressed: () async {
                  // 1. Close the dialog FIRST
                  Navigator.pop(dialogContext);

                  // 2. Call logout from AuthController (DO NOT listen)
                  // Use context from the main build method (captured before dialog)
                  final authController = Provider.of<AuthController>(
                    context,
                    listen: false,
                  );
                  await authController
                      .logout(); // Wait for logout to complete (optional but safer)

                  // 3. ===>>> EXPLICIT NAVIGATION ADDED <<<===
                  // Navigate back to the Login Selector screen and remove all previous screens
                  // Use rootNavigator: true to ensure we use the main app's navigator
                  // Also check if the widget is still mounted before navigating
                  if (mounted) {
                    print("Navigating to /login-selector after logout.");
                    Navigator.of(
                      context,
                      rootNavigator: true,
                    ).pushNamedAndRemoveUntil(
                      '/login-selector', // Your route name for LoginSelectionScreen in main.dart
                      (Route<dynamic> route) =>
                          false, // Remove all routes below it
                    );
                  } else {
                    print(
                      "Warning: SettingsScreen not mounted after logout dialog. Cannot navigate.",
                    );
                  }
                  // ===========================================
                },
                style: TextButton.styleFrom(
                  foregroundColor: AppTheme.errorColor,
                ), // Use your theme's error color
                child: const Text('Logout'),
              ),
            ],
          ),
    );
  }
  // --- END OF UPDATED _handleLogout BLOCK ---

  // Ensure AppTheme.errorColor is defined or replace with, for example, Colors.red
  // -----------------------------

  void _uploadDocument(String documentName) {
    // TODO: Implement actual document upload using file_picker and AuthController
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Placeholder: Uploading $documentName...')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeController = Provider.of<ThemeController>(context);
    // Get AuthController to display data, use watch if needed for reactive updates
    final authController = context.watch<AuthController>();

    // Get logo URL for display
    final String? logoUrl = authController.companyLogoUrl;
    final String companyName = authController.companyName ?? 'Company';
    final String initials =
        companyName.isNotEmpty
            ? companyName.substring(0, 1).toUpperCase()
            : '?';

    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Settings & Profile', // Updated title
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- PROFILE PHOTO AND CAMERA ---
              Center(
                child: Stack(
                  children: [
                    // --- START OF CORRECTED CODE ---
                    CircleAvatar(
                      radius: 55, // Slightly larger
                      backgroundColor: AppTheme.mutedColor.withOpacity(0.5),
                      // Display picked file first, then network URL, then placeholder
                      backgroundImage:
                          _logoFile != null
                              ? FileImage(_logoFile!) as ImageProvider
                              : (logoUrl != null && logoUrl.isNotEmpty)
                              ? NetworkImage(logoUrl)
                              : null, // Use null for Asset or default icon
                      // <<<--- onBackgroundImageError REMOVED --->>>
                      child:
                          (_logoFile == null &&
                                  (logoUrl == null || logoUrl.isEmpty))
                              ? Text(
                                // Use initials as placeholder
                                initials,
                                style: TextStyle(
                                  fontSize: 40,
                                  color: AppTheme.primaryColor.withOpacity(0.8),
                                  fontWeight: FontWeight.bold,
                                ),
                              )
                              : null, // Show image if available
                    ),
                    // --- END OF CORRECTED CODE ---
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: GestureDetector(
                        onTap: _pickProfileImage,
                        child: Container(
                          padding: const EdgeInsets.all(6), // Icon padding
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                            boxShadow: const [
                              BoxShadow(blurRadius: 3, color: Colors.black26),
                            ],
                          ),
                          child: const Icon(
                            LucideIcons.camera,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Display Company Name below avatar
              Center(
                child: Text(
                  companyName, // Display dynamic name
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: 4),
              // Display Verification Status
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isVerified
                          ? Icons.verified_rounded
                          : Icons.pending_rounded,
                      color:
                          _isVerified
                              ? Colors.green.shade600
                              : Colors.orange.shade700,
                      size: 16,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      _isVerified ? 'Verified' : 'Pending Verification',
                      style: TextStyle(
                        fontSize: 13,
                        color:
                            _isVerified
                                ? Colors.green.shade700
                                : Colors.orange.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // --- Edit Profile Toggle ---
              _SettingsTile(
                icon: LucideIcons.edit3, // Changed Icon
                title: 'Edit Company Profile',
                subtitle:
                    _showEditProfileFields
                        ? 'Hide details'
                        : 'Update information & documents', // Changed subtitle
                trailing: Icon(
                  _showEditProfileFields
                      ? LucideIcons.chevronUp
                      : LucideIcons.chevronDown,
                  color: AppTheme.mutedForeground,
                ),
                onTap: () {
                  setState(
                    () => _showEditProfileFields = !_showEditProfileFields,
                  );
                },
              ),

              // --- Animated Profile Editing Panel ---
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: Visibility(
                  visible: _showEditProfileFields,
                  maintainState: true, // Keep state when hidden
                  child: Container(
                    // Wrap column in container for padding/margin
                    margin: const EdgeInsets.only(top: 8, bottom: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface.withOpacity(
                        0.5,
                      ), // Subtle background
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Company Information Header (Removed, fields are self-explanatory)
                        const SizedBox(height: 8),

                        // Editable Fields
                        CustomTextField(
                          controller: _companyNameController,
                          labelText: 'Company Name',
                          validator:
                              (v) =>
                                  (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: _emailController,
                          labelText: 'Contact Email',
                          keyboardType: TextInputType.emailAddress,
                          validator:
                              (v) =>
                                  (v == null || !v.contains('@'))
                                      ? 'Valid email required'
                                      : null,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: _phoneController,
                          labelText: 'Phone Number',
                          keyboardType: TextInputType.phone,
                          validator:
                              (v) =>
                                  (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: _addressController,
                          labelText: 'Address',
                          maxLines: 2,
                          validator:
                              (v) =>
                                  (v == null || v.isEmpty) ? 'Required' : null,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: _websiteController,
                          labelText: 'Website (Optional)',
                          keyboardType: TextInputType.url,
                        ),
                        const SizedBox(height: 16),
                        CustomTextField(
                          controller: _descriptionController,
                          labelText: 'Company Description (Optional)',
                          maxLines: 4,
                        ),
                        const SizedBox(height: 32),

                        // Document Upload Section
                        Text(
                          'Verification Documents',
                          style: Theme.of(context).textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ), // Adjusted style
                        const SizedBox(height: 16),
                        _DocumentUploadTile(
                          title: 'Company Registration',
                          onUpload: () => _uploadDocument('Registration'),
                          cardColor: Theme.of(context).cardColor,
                        ),
                        _DocumentUploadTile(
                          title: 'Tax/GST Document',
                          onUpload: () => _uploadDocument('Tax/GST'),
                          cardColor: Theme.of(context).cardColor,
                        ),
                        _DocumentUploadTile(
                          title: 'Signatory Proof',
                          onUpload: () => _uploadDocument('Signatory'),
                          cardColor: Theme.of(context).cardColor,
                        ),
                        const SizedBox(height: 24),

                        // Save Button
                        GradientButton(
                          text: 'Save Profile Changes',
                          onPressed: _saveProfile,
                          isLoading:
                              authController
                                  .isLoading, // Use AuthController's loading state maybe? Or a specific one for profile saving
                          width: double.infinity, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
              ),

              // --- Preferences & Other Settings ---
              const Divider(height: 30),
              Text(
                'Preferences & Account',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),

              // Dark Mode Toggle
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                leading: _buildIconContainer(context, LucideIcons.moon),
                title: const Text('Dark Mode'),
                subtitle: const Text('Toggle app theme'),
                trailing: Switch(
                  value: themeController.isDarkMode,
                  onChanged: themeController.toggleTheme,
                  activeColor: AppTheme.secondaryColor,
                  // inactiveThumbColor: AppTheme.mutedColor,
                  // inactiveTrackColor: AppTheme.mutedColor.withOpacity(0.5),
                ),
                onTap:
                    () => themeController.toggleTheme(
                      !themeController.isDarkMode,
                    ),
              ),
              _SettingsTile(
                icon: LucideIcons.bell,
                title: 'Notifications',
                subtitle: 'Manage alerts',
                onTap: () {},
              ),
              _SettingsTile(
                icon: LucideIcons.shield,
                title: 'Privacy Settings',
                subtitle: 'Data and security',
                onTap: () {},
              ),
              _SettingsTile(
                icon: LucideIcons.helpCircle,
                title: 'Help & Support',
                subtitle: 'Contact us or FAQs',
                onTap:
                    () => Navigator.of(
                      context,
                    ).push(_createRoute(const HelpAndSupportScreen())),
              ),
              _SettingsTile(
                icon: LucideIcons.info,
                title: 'About App',
                subtitle: 'Version and details',
                onTap: () {},
              ),

              const SizedBox(height: 32),

              // --- Logout Button ---
              OutlinedButton.icon(
                onPressed:
                    authController.isLoading
                        ? null
                        : _handleLogout, // Disable while loading
                icon: const Icon(LucideIcons.logOut, size: 20),
                label: const Text('Logout'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50), // Adjusted size
                  foregroundColor: AppTheme.errorColor,
                  side: BorderSide(
                    color: AppTheme.errorColor.withOpacity(0.5),
                  ), // Softer border
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20), // Bottom padding
            ],
          ),
        ),
      ),
    );
  }

  // Helper to create consistent icon containers
  Widget _buildIconContainer(BuildContext context, IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface.withOpacity(
          0.8,
        ), // Slightly transparent background
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 20, color: AppTheme.primaryColor),
    );
  }

  // Helper for creating route (copied from _HomeTab)
  Route _createRoute(Widget screen) {
    return MaterialPageRoute(builder: (_) => screen);
  }
}

// --- Reusable Settings Tile Widget --- (Keep as is)
class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final leadingBackgroundColor = Theme.of(
      context,
    ).colorScheme.surface.withOpacity(0.8);
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;
    final subTextColor = Theme.of(
      context,
    ).textTheme.bodyMedium?.color?.withOpacity(0.7);

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: leadingBackgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20, color: AppTheme.primaryColor),
      ),
      title: Text(
        title,
        style: TextStyle(color: textColor, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: subTextColor, fontSize: 13),
      ),
      trailing:
          trailing ??
          Icon(
            LucideIcons.chevronRight,
            color: AppTheme.mutedForeground.withOpacity(0.6),
            size: 20,
          ),
      onTap: onTap,
    );
  }
}

// --- Reusable Document Upload Tile Widget --- (Keep as is)
class _DocumentUploadTile extends StatelessWidget {
  final String title;
  final VoidCallback onUpload;
  final Color cardColor;
  const _DocumentUploadTile({
    required this.title,
    required this.onUpload,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyLarge?.color;

    return Card(
      elevation: 0, // Flat design
      color: cardColor.withOpacity(0.7), // Slightly transparent card
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: textColor,
                ),
              ),
            ),
            TextButton.icon(
              onPressed: onUpload,
              icon: const Icon(
                LucideIcons.uploadCloud,
                size: 18,
              ), // Changed icon
              label: const Text('Upload'),
              style: TextButton.styleFrom(
                foregroundColor: AppTheme.secondaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}