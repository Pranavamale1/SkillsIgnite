// // lib/views/screens/signup_screen.dart

// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:image_picker/image_picker.dart';
// import 'dart:io';
// import '../../theme/app_theme.dart';
// import '../widgets/top_app_bar.dart';
// import '../widgets/gradient_button.dart';
// import '../widgets/custom_text_field.dart';
// import 'login_screen.dart'; // To navigate back

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});

//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final ImagePicker _picker = ImagePicker();
//   bool _isLoading = false;
//   File? _logoFile;
//   final List<String> _requiredDocs = [
//     'Registration Certificate',
//     'Tax/GST Documents',
//     'Authorized Signatory Proof',
//   ];
//   final Map<String, bool> _documentsUploaded = {};

//   @override
//   void initState() {
//     super.initState();
//     for (var doc in _requiredDocs) {
//       _documentsUploaded[doc] = false;
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _pickImage(ImageSource source) async {
//     final XFile? image = await _picker.pickImage(source: source);
//     if (image != null) {
//       setState(() {
//         _logoFile = File(image.path);
//       });
//     }
//   }

//   void _markDocumentUploaded(String docName) {
//     setState(() {
//       _documentsUploaded[docName] = true;
//       // Placeholder: In a real app, this would trigger the actual file upload.
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('$docName marked for submission.')),
//       );
//     });
//   }

//   void _handleSignup() {
//     if (!_formKey.currentState!.validate()) return;

//     // Validate if all compulsory documents are marked as uploaded
//     if (_documentsUploaded.containsValue(false)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please upload all compulsory documents.'),
//           backgroundColor: AppTheme.errorColor,
//         ),
//       );
//       return;
//     }

//     setState(() => _isLoading = true);

//     // Placeholder: Send registration request to Admin
//     Future.delayed(const Duration(seconds: 2), () {
//       setState(() => _isLoading = false);

//       // Successfully sent request for approval
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => AlertDialog(
//           title: const Text('Registration Pending Admin Approval'),
//           content: const Text(
//             'Your account request has been submitted with your documents. You will receive access once an administrator verifies your company profile.',
//           ),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pushAndRemoveUntil(
//                   MaterialPageRoute(builder: (_) => const LoginScreen()),
//                   (Route<dynamic> route) => false,
//                 );
//               },
//               child: const Text('Return to Login'),
//             ),
//           ],
//         ),
//       );
//     });
//   }

//   Widget _buildLogoUploader() {
//     return Center(
//       child: Stack(
//         children: [
//           CircleAvatar(
//             radius: 50,
//             backgroundColor: AppTheme.mutedColor,
//             backgroundImage: _logoFile != null ? FileImage(_logoFile!) : null,
//             child: _logoFile == null
//                 ? const Icon(
//                     LucideIcons.building2,
//                     size: 50,
//                     color: AppTheme.mutedForeground,
//                   )
//                 : null,
//           ),
//           Positioned(
//             bottom: 0,
//             right: 0,
//             child: GestureDetector(
//               onTap: () =>
//                   _pickImage(ImageSource.gallery), // Open media selection
//               child: Container(
//                 width: 32,
//                 height: 32,
//                 decoration: BoxDecoration(
//                   color: AppTheme.primaryColor,
//                   borderRadius: BorderRadius.circular(16),
//                   border: Border.all(color: Colors.white, width: 2),
//                 ),
//                 child: const Icon(
//                   LucideIcons.camera,
//                   size: 16,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildDocumentTile(String docName) {
//     bool isUploaded = _documentsUploaded[docName] ?? false;
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: ListTile(
//         contentPadding: EdgeInsets.zero,
//         leading: Icon(LucideIcons.fileText, color: AppTheme.primaryColor),
//         title: Text(
//           docName,
//           style: const TextStyle(fontWeight: FontWeight.w500),
//         ),
//         trailing: isUploaded
//             ? Icon(
//                 LucideIcons.checkCircle2,
//                 color: const Color(0xFF4CAF50),
//                 size: 24,
//               )
//             : TextButton.icon(
//                 onPressed: () => _markDocumentUploaded(docName),
//                 icon: const Icon(LucideIcons.upload, size: 18),
//                 label: const Text('Upload'),
//               ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: TopAppBar(
//         centerTitle: true,
//         title: 'Company Signup',
//         onBackPressed: () => Navigator.pop(context),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Text(
//                   'Create Recruiter Account',
//                   style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 32),

//                 // Company Logo Uploader
//                 _buildLogoUploader(),
//                 const SizedBox(height: 32),

//                 // Account Details
//                 CustomTextField(
//                   controller: _nameController,
//                   labelText: 'Company Name',
//                   prefixIcon: const Icon(LucideIcons.building2),
//                   validator: (value) => (value == null || value.isEmpty)
//                       ? 'Company name is required'
//                       : null,
//                 ),
//                 const SizedBox(height: 16),
//                 CustomTextField(
//                   controller: _emailController,
//                   labelText: 'Email',
//                   keyboardType: TextInputType.emailAddress,
//                   prefixIcon: const Icon(LucideIcons.mail),
//                   validator: (value) => (value == null || !value.contains('@'))
//                       ? 'Enter a valid email'
//                       : null,
//                 ),
//                 const SizedBox(height: 16),
//                 CustomTextField(
//                   controller: _passwordController,
//                   labelText: 'Password',
//                   obscureText: true,
//                   prefixIcon: const Icon(LucideIcons.lock),
//                   validator: (value) => (value == null || value.length < 6)
//                       ? 'Password must be 6+ characters'
//                       : null,
//                 ),
//                 const SizedBox(height: 40),

//                 // Document Uploads Section
//                 const Text(
//                   'Verification Documents (Compulsory)',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 16),
//                 ..._requiredDocs.map(_buildDocumentTile),
//                 const SizedBox(height: 32),

//                 // Signup Button
//                 GradientButton(
//                   text: _isLoading ? 'Submitting...' : 'Request Access',
//                   onPressed: _handleSignup,
//                   isLoading: _isLoading,
//                 ),
//                 const SizedBox(height: 16),
//                 TextButton(
//                   onPressed: () => Navigator.pop(context),
//                   child: const Text('Already have an account? Sign In'),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

/************************below is original code*************************** */

// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:image_picker/image_picker.dart'; // For logo
// import 'package:file_picker/file_picker.dart'; // For documents
// import 'dart:io';
// import 'package:provider/provider.dart'; // Import Provider
// import '../../controllers/auth_controller.dart'; // Import AuthController
// import '../../theme/app_theme.dart';
// import '../widgets/top_app_bar.dart';
// import '../widgets/gradient_button.dart';
// import '../widgets/custom_text_field.dart';
// import 'login_screen.dart'; // To navigate back

// class SignupScreen extends StatefulWidget {
//   const SignupScreen({super.key});

//   @override
//   State<SignupScreen> createState() => _SignupScreenState();
// }

// class _SignupScreenState extends State<SignupScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final ImagePicker _logoPicker = ImagePicker(); // Specific picker for logo

//   // --- State Variables for Files ---
//   File? _logoFile;
//   final List<String> _requiredDocs = [
//     'Registration Certificate',
//     'Tax/GST Documents',
//     'Authorized Signatory Proof',
//   ];
//   // Map to store picked files for each document type
//   final Map<String, File?> _documentFiles = {};
//   // Map to store display names or status for UI
//   final Map<String, String> _documentUploadStatus = {};
//   // ---------------------------------

//   @override
//   void initState() {
//     super.initState();
//     for (var doc in _requiredDocs) {
//       _documentFiles[doc] = null; // Initialize map with null files
//       _documentUploadStatus[doc] = 'Tap to Upload'; // Initial status text
//     }
//   }

//   @override
//   void dispose() {
//     _nameController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   // --- File Picking Logic ---

//   // Pick Logo Image
//   Future<void> _pickLogo() async {
//     try {
//       final XFile? image = await _logoPicker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 80,
//       ); // Added quality setting
//       if (image != null) {
//         setState(() {
//           _logoFile = File(image.path);
//         });
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('Logo selection cancelled.')),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error picking logo: $e");
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Error selecting logo: $e')));
//       }
//     }
//   }

//   // Pick Document File
//   Future<void> _pickDocument(String docName) async {
//     try {
//       FilePickerResult? result = await FilePicker.platform.pickFiles(
//         type: FileType.custom,
//         // Allow common document types
//         allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
//       );

//       if (result != null && result.files.single.path != null) {
//         File pickedFile = File(result.files.single.path!);
//         setState(() {
//           _documentFiles[docName] = pickedFile;
//           _documentUploadStatus[docName] =
//               result.files.single.name; // Show filename
//         });
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text('${result.files.single.name} selected.')),
//           );
//         }
//       } else {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(content: Text('File selection cancelled.')),
//           );
//         }
//       }
//     } catch (e) {
//       print("Error picking document $docName: $e");
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Error selecting file: $e')));
//       }
//     }
//   }
//   // -------------------------

//   // --- Handle Signup Logic ---
//   Future<void> _handleSignup() async {
//     FocusScope.of(context).unfocus();

//     if (!_formKey.currentState!.validate()) return;

//     if (_logoFile == null) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please select a company logo.'),
//           backgroundColor: AppTheme.errorColor,
//         ),
//       );
//       return;
//     }

//     if (_documentFiles.containsValue(null)) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text('Please upload all required documents.'),
//           backgroundColor: AppTheme.errorColor,
//         ),
//       );
//       return;
//     }

//     final authController = Provider.of<AuthController>(context, listen: false);

//     bool success = await authController.signUpCompany(
//       name: _nameController.text.trim(),
//       email: _emailController.text.trim(),
//       password: _passwordController.text,
//       logoFile: _logoFile,
//       documentFiles: _documentFiles,
//     );

//     if (success && mounted) {
//       showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder:
//             (context) => AlertDialog(
//               title: const Text('Registration Pending'),
//               content: const Text(
//                 'Your request has been submitted. You will be notified once an administrator approves your profile.',
//               ),
//               // Inside AlertDialog actions:
//               // Inside AlertDialog actions:
//               actions: [
//                 TextButton(
//                   onPressed: () {
//                     log(
//                       "Signup Success Dialog: Navigating back to Login Screen...",
//                     );
//                     // Pop the AlertDialog
//                     Navigator.of(context).pop(); // Pop dialog
//                     // Pop the SignupScreen to return to the screen that pushed it (LoginScreen)
//                     if (Navigator.canPop(context)) {
//                       // Check if we can pop
//                       Navigator.of(context).pop(); // Pop SignupScreen
//                       log("Signup Success Dialog: Popped SignupScreen.");
//                     } else {
//                       log(
//                         "Signup Success Dialog: Cannot pop SignupScreen, maybe stack is wrong?",
//                       );
//                       // Fallback if popping doesn't work as expected (though it should)
//                       // Consider Navigator.pushReplacement if absolutely needed, but pop should work.
//                     }
//                   },
//                   child: const Text('Return to Login'),
//                 ),
//               ],
//             ),
//       );
//     } else if (mounted && authController.errorMessage.isNotEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(authController.errorMessage),
//           backgroundColor: AppTheme.errorColor,
//         ),
//       );
//     } else if (mounted) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             'Signup request failed. Please check details and try again.',
//           ),
//           backgroundColor: AppTheme.errorColor,
//         ),
//       );
//     }
//   }
//   // --------------------------

//   // --- Build UI Widgets ---

//   Widget _buildLogoUploader() {
//     return Center(
//       child: InkWell(
//         onTap: _pickLogo,
//         customBorder: const CircleBorder(),
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             CircleAvatar(
//               radius: 55,
//               backgroundColor: AppTheme.mutedColor.withOpacity(0.5),
//               backgroundImage: _logoFile != null ? FileImage(_logoFile!) : null,
//               child:
//                   _logoFile == null
//                       ? Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(
//                             LucideIcons.building2,
//                             size: 45,
//                             color: AppTheme.mutedForeground.withOpacity(0.7),
//                           ),
//                           const SizedBox(height: 4),
//                           Text(
//                             'Upload Logo',
//                             style: TextStyle(
//                               fontSize: 10,
//                               color: AppTheme.mutedForeground.withOpacity(0.7),
//                             ),
//                           ),
//                         ],
//                       )
//                       : null,
//             ),
//             Positioned(
//               bottom: 4,
//               right: 4,
//               child: Container(
//                 padding: const EdgeInsets.all(6),
//                 decoration: BoxDecoration(
//                   color: AppTheme.primaryColor,
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.white, width: 2),
//                   boxShadow: const [
//                     BoxShadow(blurRadius: 3, color: Colors.black26),
//                   ],
//                 ),
//                 child: const Icon(
//                   LucideIcons.camera,
//                   size: 16,
//                   color: Colors.white,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildDocumentTile(String docName) {
//     File? pickedFile = _documentFiles[docName];
//     String statusText = _documentUploadStatus[docName] ?? 'Tap to Upload';
//     bool isUploaded = pickedFile != null;

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 12),
//       child: Material(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(12),
//         child: InkWell(
//           onTap: () => _pickDocument(docName),
//           borderRadius: BorderRadius.circular(12),
//           child: Padding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 12.0,
//               vertical: 8.0,
//             ),
//             child: Row(
//               children: [
//                 Icon(
//                   LucideIcons.fileText,
//                   color:
//                       isUploaded
//                           ? AppTheme.primaryColor
//                           : AppTheme.mutedForeground.withOpacity(0.6),
//                   size: 28,
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         docName,
//                         style: TextStyle(
//                           fontWeight: FontWeight.w500,
//                           fontSize: 15,
//                           // Use Theme color or fallback
//                           color:
//                               isUploaded
//                                   ? (Theme.of(
//                                         context,
//                                       ).textTheme.bodyLarge?.color ??
//                                       Colors.black87)
//                                   : AppTheme.mutedForeground,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       Text(
//                         statusText,
//                         style: TextStyle(
//                           fontSize: 12,
//                           color:
//                               isUploaded
//                                   ? Colors.green.shade700
//                                   : AppTheme.mutedForeground,
//                           overflow: TextOverflow.ellipsis,
//                           fontStyle:
//                               isUploaded ? FontStyle.italic : FontStyle.normal,
//                         ),
//                         maxLines: 1,
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Icon(
//                   isUploaded
//                       ? LucideIcons.checkCircle2
//                       : LucideIcons.uploadCloud,
//                   size: 22,
//                   color:
//                       isUploaded
//                           ? Colors.green.shade600
//                           : AppTheme.primaryColor.withOpacity(0.7),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final authController = Provider.of<AuthController>(context);

//     return Scaffold(
//       appBar: TopAppBar(
//         centerTitle: true,
//         title: 'Company Signup',
//         onBackPressed:
//             authController.isLoading ? null : () => Navigator.pop(context),
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(24.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.stretch,
//               children: [
//                 const Text(
//                   'Create Recruiter Account',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
//                 ),
//                 const SizedBox(height: 32),

//                 _buildLogoUploader(),
//                 const SizedBox(height: 32),

//                 CustomTextField(
//                   controller: _nameController,
//                   labelText: 'Company Name',
//                   prefixIcon: const Icon(LucideIcons.building2),
//                   validator:
//                       (value) =>
//                           (value == null || value.isEmpty)
//                               ? 'Company name is required'
//                               : null,
//                 ),
//                 const SizedBox(height: 16),
//                 CustomTextField(
//                   controller: _emailController,
//                   labelText: 'Email',
//                   keyboardType: TextInputType.emailAddress,
//                   prefixIcon: const Icon(LucideIcons.mail),
//                   validator:
//                       (value) =>
//                           (value == null || !value.contains('@'))
//                               ? 'Enter a valid email'
//                               : null,
//                 ),
//                 const SizedBox(height: 16),
//                 CustomTextField(
//                   controller: _passwordController,
//                   labelText: 'Password',
//                   obscureText: true,
//                   prefixIcon: const Icon(LucideIcons.lock),
//                   validator:
//                       (value) =>
//                           (value == null || value.length < 6)
//                               ? 'Password must be 6+ characters'
//                               : null,
//                 ),
//                 const SizedBox(height: 40),

//                 const Text(
//                   'Verification Documents',
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
//                 ),
//                 Text(
//                   '(Required for approval)',
//                   style: TextStyle(
//                     fontSize: 13,
//                     color: AppTheme.mutedForeground,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 ..._requiredDocs.map(_buildDocumentTile),
//                 const SizedBox(height: 32),

//                 GradientButton(
//                   text:
//                       authController.isLoading
//                           ? 'Submitting...'
//                           : 'Request Access',
//                   // <<< FIX: Wrap async call in a non-async function >>>
//                   onPressed: () => _handleSignup(), // Pass the actual function
//                   isLoading: authController.isLoading,
//                 ),
//                 const SizedBox(height: 16),
//                 TextButton(
//                   onPressed:
//                       authController.isLoading
//                           ? null
//                           : () => Navigator.pop(context),
//                   child: const Text('Already have an account? Sign In'),
//                 ),
//                 // ===> Check for _primaryTextColor error in TopAppBar, GradientButton, CustomTextField <===
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }


/***************************above is original code**************************** */

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../theme/app_theme.dart';
import '../widgets/top_app_bar.dart';
import '../widgets/gradient_button.dart';
import '../widgets/custom_text_field.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final ImagePicker _logoPicker = ImagePicker();

  File? _logoFile;
  final List<String> _requiredDocs = [
    'Registration Certificate',
    'Tax/GST Documents',
    'Authorized Signatory Proof',
  ];
  final Map<String, File?> _documentFiles = {};
  final Map<String, String> _documentUploadStatus = {};

  @override
  void initState() {
    super.initState();
    for (var doc in _requiredDocs) {
      _documentFiles[doc] = null;
      _documentUploadStatus[doc] = 'Tap to Upload';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _pickLogo() async {
    try {
      final XFile? image = await _logoPicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      if (image != null) {
        setState(() {
          _logoFile = File(image.path);
        });
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Logo selection cancelled.')),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _pickDocument(String docName) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        File pickedFile = File(result.files.single.path!);
        setState(() {
          _documentFiles[docName] = pickedFile;
          _documentUploadStatus[docName] = result.files.single.name;
        });
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text('${result.files.single.name} selected.')));
        }
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('File selection cancelled.')));
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _handleSignup() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    if (_logoFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select a company logo.'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }
    if (_documentFiles.containsValue(null)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please upload all required documents.'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
      return;
    }
    final authController = Provider.of<AuthController>(context, listen: false);
    bool success = await authController.signUpCompany(
      name: _nameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      logoFile: _logoFile,
      documentFiles: _documentFiles,
    );
    if (success && mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text('Registration Pending'),
          content: const Text('Your request has been submitted. You will be notified once an administrator approves your profile.'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                if (Navigator.canPop(context)) {
                  Navigator.of(context).pop();
                }
              },
              child: const Text('Return to Login'),
            ),
          ],
        ),
      );
    } else if (mounted && authController.errorMessage.isNotEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(authController.errorMessage),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Signup request failed. Please check details and try again.'),
          backgroundColor: AppTheme.errorColor,
        ),
      );
    }
  }

  // Logo uploader with blue "glow"
  Widget _buildLogoUploader() {
    return Center(
      child: InkWell(
        onTap: _pickLogo,
        customBorder: const CircleBorder(),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.17),
                    blurRadius: 34,
                    spreadRadius: 13,
                  ),
                ],
              ),
              child: _logoFile == null
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            LucideIcons.building2,
                            size: 46,
                            color: AppTheme.mutedForeground.withOpacity(0.7),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Upload Logo',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.mutedForeground.withOpacity(0.7),
                            ),
                          ),
                        ],
                      ),
                    )
                  : CircleAvatar(
                      radius: 50,
                      backgroundImage: FileImage(_logoFile!),
                      backgroundColor: Colors.transparent,
                    ),
            ),
            Positioned(
              bottom: 12,
              right: 10,
              child: Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: const [BoxShadow(blurRadius: 4, color: Colors.black26)],
                ),
                child: const Icon(
                  LucideIcons.camera,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentTile(String docName) {
    File? pickedFile = _documentFiles[docName];
    String statusText = _documentUploadStatus[docName] ?? 'Tap to Upload';
    bool isUploaded = pickedFile != null;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(14),
        elevation: isUploaded ? 1 : 0,
        shadowColor: Colors.blue.withOpacity(0.10),
        child: InkWell(
          onTap: () => _pickDocument(docName),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
            child: Row(
              children: [
                Icon(
                  LucideIcons.fileText,
                  color: isUploaded
                      ? AppTheme.primaryColor
                      : AppTheme.mutedForeground.withOpacity(0.6),
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        docName,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: Colors.blueGrey.shade800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 12,
                          color: isUploaded
                              ? Colors.green.shade700
                              : AppTheme.mutedForeground,
                          overflow: TextOverflow.ellipsis,
                          fontStyle: isUploaded ? FontStyle.italic : FontStyle.normal,
                        ),
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  isUploaded
                      ? LucideIcons.checkCircle2
                      : LucideIcons.uploadCloud,
                  size: 22,
                  color: isUploaded
                      ? Colors.green.shade600
                      : AppTheme.primaryColor.withOpacity(0.7),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);
    return Scaffold(
      backgroundColor: Colors.white, // <-- Updated for pure white background
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Company Signup',
        onBackPressed: authController.isLoading ? null : () => Navigator.pop(context),backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Create Recruiter Account',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 28),

                _buildLogoUploader(),
                const SizedBox(height: 28),

                // Name, email, password with blue bg
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    controller: _nameController,
                    labelText: 'Company Name',
                    prefixIcon: const Icon(LucideIcons.building2),
                    validator: (value) =>
                        (value == null || value.isEmpty)
                            ? 'Company name is required'
                            : null,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    controller: _emailController,
                    labelText: 'Email',
                    keyboardType: TextInputType.emailAddress,
                    prefixIcon: const Icon(LucideIcons.mail),
                    validator: (value) =>
                        (value == null || !value.contains('@'))
                            ? 'Enter a valid email'
                            : null,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: CustomTextField(
                    controller: _passwordController,
                    labelText: 'Password',
                    obscureText: true,
                    prefixIcon: const Icon(LucideIcons.lock),
                    validator: (value) =>
                        (value == null || value.length < 6)
                            ? 'Password must be 6+ characters'
                            : null,
                  ),
                ),
                const SizedBox(height: 33),

                const Text(
                  'Verification Documents',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
                ),
                Text(
                  '(Required for approval)',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.mutedForeground,
                  ),
                ),
                const SizedBox(height: 15),
                ..._requiredDocs.map(_buildDocumentTile),
                const SizedBox(height: 28),

                GradientButton(
                  text: authController.isLoading ? 'Submitting...' : 'Request Access',
                  onPressed: () => _handleSignup(),
                  isLoading: authController.isLoading, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),
                TextButton(
                  onPressed:
                      authController.isLoading ? null : () => Navigator.pop(context),
                  child: const Text(
                    'Already have an account? Sign In',
                    style: TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
