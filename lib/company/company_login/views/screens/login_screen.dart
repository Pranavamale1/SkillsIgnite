// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import '../../controllers/auth_controller.dart';
// import '../../theme/app_theme.dart';
// import '../widgets/gradient_button.dart';
// import '../widgets/custom_text_field.dart';
// import 'signup_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleLogin() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() => _isLoading = true);

//       final authController = Provider.of<AuthController>(
//         context,
//         listen: false,
//       );

//       await authController.login(
//         _emailController.text,
//         _passwordController.text,
//       );

//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Listen to AuthController for the status message and approval state
//     final authController = Provider.of<AuthController>(context);

//     return Scaffold(
//       // ===== YEH ADD KIYA GAYA HAI (START) =====
//       appBar: AppBar(
//         title: const Text('Company Portal'),
//         // Back button
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             // Wapas selection screen par jaane ke liye
//             Navigator.of(context, rootNavigator: true).pop();
//           },
//         ),
//         // Aapke theme ke saath blend karne ke liye
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//       ),

//       // ===== YEH ADD KIYA GAYA HAI (END) =====
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   // Isko SizedBox se 40 se 20 kar diya taaki AppBar ke saath accha dikhe
//                   const SizedBox(height: 20),

//                   // Logo/Icon
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       gradient: AppTheme.purpleTealGradient,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Icon(
//                       LucideIcons.briefcase,
//                       size: 40,
//                       color: Colors.white,
//                     ),
//                   ),

//                   const SizedBox(height: 32),

//                   // Title
//                   const Text(
//                     'Welcome Back',
//                     style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
//                   ),

//                   const SizedBox(height: 8),

//                   Text(
//                     'Sign in to your recruiter account',
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.mutedForeground,
//                     ),
//                   ),

//                   const SizedBox(height: 40),

//                   // Email Field
//                   CustomTextField(
//                     controller: _emailController,
//                     labelText: 'Email',
//                     hintText: 'recruiter@company.com',
//                     keyboardType: TextInputType.emailAddress,
//                     prefixIcon: const Icon(LucideIcons.mail),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter your email';
//                       }
//                       if (!value.contains('@')) {
//                         return 'Please enter a valid email';
//                       }
//                       return null;
//                     },
//                   ),

//                   const SizedBox(height: 16),

//                   // Password Field
//                   CustomTextField(
//                     controller: _passwordController,
//                     labelText: 'Password',
//                     hintText: '••••••••',
//                     obscureText: _obscurePassword,
//                     prefixIcon: const Icon(LucideIcons.lock),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscurePassword ? LucideIcons.eyeOff : LucideIcons.eye,
//                       ),
//                       onPressed: () {
//                         setState(() => _obscurePassword = !_obscurePassword);
//                       },
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter your password';
//                       }
//                       if (value.length < 6) {
//                         return 'Password must be 6+ characters';
//                       }
//                       return null;
//                     },
//                   ),

//                   const SizedBox(height: 12),

//                   // Forgot Password
//                   const Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: null,
//                       child: Text('Forgot Password?'),
//                     ),
//                   ),

//                   const SizedBox(height: 24),

//                   // --- Display Error Message / Status ---
//                   if (authController.loginMessage.isNotEmpty)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 16),
//                       child: Text(
//                         authController.loginMessage,
//                         style: const TextStyle(
//                           color: AppTheme.errorColor,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),

//                   // Login Button
//                   GradientButton(
//                     text: 'Sign In',
//                     onPressed: _handleLogin,
//                     isLoading: _isLoading,
//                   ),

//                   const SizedBox(height: 24),

//                   // Divider
//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: AppTheme.borderColor)),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Text(
//                           'OR',
//                           style: TextStyle(
//                             color: AppTheme.mutedForeground,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: AppTheme.borderColor)),
//                     ],
//                   ),

//                   const SizedBox(height: 24),

//                   // Social Login Buttons (Using Image Assets)
//                   OutlinedButton.icon(
//                     onPressed: () {},
//                     icon: Image.asset(
//                       'assets/company_assets/google_logo.png',
//                       height: 20,
//                       width: 20,
//                     ),
//                     label: const Text('Continue with Google'),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       side: BorderSide(color: AppTheme.borderColor, width: 1.5),
//                       foregroundColor: AppTheme.mutedForeground,
//                     ),
//                   ),

//                   const SizedBox(height: 16),

//                   OutlinedButton.icon(
//                     onPressed: () {},
//                     icon: Image.asset(
//                       'assets/company_assets/github_logo.png',
//                       height: 20,
//                       width: 20,
//                     ),
//                     label: const Text('Continue with GitHub'),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       side: BorderSide(color: AppTheme.borderColor, width: 1.5),
//                       foregroundColor: AppTheme.mutedForeground,
//                     ),
//                   ),

//                   const SizedBox(height: 32),

//                   // Signup Link
//                   TextButton(
//                     onPressed: () {
//                       Navigator.of(context).push(
//                         MaterialPageRoute(builder: (_) => const SignupScreen()),
//                       );
//                     },
//                     child: const Text('Don\'t have an account? Register Here'),
//                   ),

//                   // --- DEBUG/TESTING: MOCK APPROVE BUTTON (ALWAYS VISIBLE) ---
//                   Padding(
//                     padding: const EdgeInsets.only(top: 24),
//                     child: TextButton(
//                       // Removed conditional check
//                       onPressed: authController.approveAccountForTesting,
//                       child: const Text(
//                         'DEBUG: MOCK APPROVE ACCOUNT',
//                         style: TextStyle(color: AppTheme.secondaryColor),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

/***********************below is original code************************** */

// import 'package:flutter/material.dart';
// import 'package:lucide_icons/lucide_icons.dart';
// import 'package:provider/provider.dart';
// import '../../controllers/auth_controller.dart';
// import '../../theme/app_theme.dart';
// import '../widgets/gradient_button.dart';
// import '../widgets/custom_text_field.dart';
// import 'signup_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _obscurePassword = true;
//   // Removed _isLoading, using AuthController's state

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   Future<void> _handleLogin() async {
//     FocusScope.of(context).unfocus(); // Hide keyboard
//     if (_formKey.currentState!.validate()) {
//       // No need to set local isLoading state

//       final authController = Provider.of<AuthController>(
//         context,
//         listen: false, // Use listen:false inside actions
//       );

//       await authController.login(
//         // Call login method
//         _emailController.text.trim(), // Trim email
//         _passwordController.text, // Don't trim password
//       );

//       // No need to set local isLoading state false
//       // UI will react based on AuthController's isLoading and isLoggedIn states
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Listen to AuthController for loading state and error message
//     final authController = Provider.of<AuthController>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Company Portal'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed:
//               authController.isLoading
//                   ? null
//                   : () {
//                     // Disable while loading
//                     Navigator.of(context, rootNavigator: true).pop();
//                   },
//         ),
//         backgroundColor: Colors.transparent,
//         elevation: 0,
//         // Adjust icon/text colors based on theme if needed
//         // foregroundColor: Theme.of(context).colorScheme.onBackground,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Padding(
//             padding: const EdgeInsets.all(24.0),
//             child: Form(
//               key: _formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.stretch,
//                 children: [
//                   const SizedBox(height: 20),
//                   Container(
//                     width: 80,
//                     height: 80,
//                     decoration: BoxDecoration(
//                       gradient: AppTheme.purpleTealGradient,
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: const Icon(
//                       LucideIcons.briefcase,
//                       size: 40,
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//                   const Text(
//                     'Welcome Back',
//                     style: TextStyle(fontSize: 32, fontWeight: FontWeight.w500),
//                     textAlign: TextAlign.center, // Center align text
//                   ),
//                   const SizedBox(height: 8),
//                   Text(
//                     'Sign in to your recruiter account',
//                     textAlign: TextAlign.center, // Center align text
//                     style: TextStyle(
//                       fontSize: 16,
//                       color: AppTheme.mutedForeground,
//                     ),
//                   ),
//                   const SizedBox(height: 40),
//                   CustomTextField(
//                     controller: _emailController,
//                     labelText: 'Email',
//                     hintText: 'recruiter@company.com',
//                     keyboardType: TextInputType.emailAddress,
//                     prefixIcon: const Icon(LucideIcons.mail),
//                     validator: (value) {
//                       if (value == null ||
//                           value.isEmpty ||
//                           !value.contains('@')) {
//                         return 'Please enter a valid email';
//                       }
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 16),
//                   CustomTextField(
//                     controller: _passwordController,
//                     labelText: 'Password',
//                     hintText: '••••••••',
//                     obscureText: _obscurePassword,
//                     prefixIcon: const Icon(LucideIcons.lock),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscurePassword ? LucideIcons.eyeOff : LucideIcons.eye,
//                         color: AppTheme.mutedForeground, // Added color
//                       ),
//                       onPressed: () {
//                         setState(() => _obscurePassword = !_obscurePassword);
//                       },
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter your password';
//                       }
//                       // Removed length check for login, Auth handles verification
//                       return null;
//                     },
//                   ),
//                   const SizedBox(height: 12),
//                   const Align(
//                     alignment: Alignment.centerRight,
//                     child: TextButton(
//                       onPressed: null, // TODO: Implement Forgot Password
//                       child: Text('Forgot Password?'),
//                     ),
//                   ),
//                   const SizedBox(height: 24),

//                   // --- Display Error Message / Status ---
//                   // <<< FIX: Use errorMessage instead of loginMessage >>>
//                   if (authController.errorMessage.isNotEmpty &&
//                       !authController.isLoggedIn)
//                     Padding(
//                       padding: const EdgeInsets.only(bottom: 16),
//                       child: Text(
//                         authController.errorMessage,
//                         style: const TextStyle(
//                           color: AppTheme.errorColor,
//                           fontWeight: FontWeight.w500,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),

//                   // Login Button (Uses isLoading from AuthController)
//                   GradientButton(
//                     text: 'Sign In',
//                     // Disable button when loading
//                     onPressed: _handleLogin,
//                     isLoading: authController.isLoading,
//                   ),
//                   const SizedBox(height: 24),
//                   Row(
//                     children: [
//                       Expanded(child: Divider(color: AppTheme.borderColor)),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 16),
//                         child: Text(
//                           'OR',
//                           style: TextStyle(
//                             color: AppTheme.mutedForeground,
//                             fontSize: 14,
//                           ),
//                         ),
//                       ),
//                       Expanded(child: Divider(color: AppTheme.borderColor)),
//                     ],
//                   ),
//                   const SizedBox(height: 24),
//                   // Social Login Buttons (Placeholder functionality)
//                   OutlinedButton.icon(
//                     onPressed:
//                         authController.isLoading
//                             ? null
//                             : () {}, // Disable when loading
//                     icon: Image.asset(
//                       'assets/company_assets/google_logo.png', // Ensure path is correct
//                       height: 20,
//                       width: 20,
//                     ),
//                     label: const Text('Continue with Google'),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       side: BorderSide(color: AppTheme.borderColor, width: 1.5),
//                       foregroundColor: AppTheme.mutedForeground,
//                     ),
//                   ),
//                   const SizedBox(height: 16),
//                   OutlinedButton.icon(
//                     onPressed:
//                         authController.isLoading
//                             ? null
//                             : () {}, // Disable when loading
//                     icon: Image.asset(
//                       'assets/company_assets/github_logo.png', // Ensure path is correct
//                       height: 20,
//                       width: 20,
//                     ),
//                     label: const Text('Continue with GitHub'),
//                     style: OutlinedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       side: BorderSide(color: AppTheme.borderColor, width: 1.5),
//                       foregroundColor: AppTheme.mutedForeground,
//                     ),
//                   ),
//                   const SizedBox(height: 32),
//                   // Signup Link
//                   TextButton(
//                     onPressed:
//                         authController.isLoading
//                             ? null
//                             : () {
//                               // Disable when loading
//                               Navigator.of(context).push(
//                                 MaterialPageRoute(
//                                   builder: (_) => const SignupScreen(),
//                                 ),
//                               );
//                             },
//                     child: const Text('Don\'t have an account? Register Here'),
//                   ),

//                   // <<< FIX: Removed the Debug Button >>>
//                   // Padding(
//                   //   padding: const EdgeInsets.only(top: 24),
//                   //   child: TextButton(
//                   //     onPressed: authController.approveAccountForTesting, // <-- ERROR HERE
//                   //     child: const Text(
//                   //       'DEBUG: MOCK APPROVE ACCOUNT',
//                   //       style: TextStyle(color: AppTheme.secondaryColor),
//                   //     ),
//                   //   ),
//                   // ),
//                   // <<< ============================== >>>
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

/************************above is original code********************** */



import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../controllers/auth_controller.dart';
import '../../theme/app_theme.dart';
import '../widgets/gradient_button.dart';
import '../widgets/custom_text_field.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      final authController = Provider.of<AuthController>(context, listen: false);
      await authController.login(
        _emailController.text.trim(),
        _passwordController.text,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final authController = Provider.of<AuthController>(context);

    return Scaffold(
      backgroundColor: Colors.white, // White background
      appBar: AppBar(
        title: const Text('Company Portal'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: authController.isLoading
              ? null
              : () {
                  Navigator.of(context, rootNavigator: true).pop();
                },
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
                  // Logo with soft blue circle glow
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.09),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.21),
                            blurRadius: 34,
                            spreadRadius: 8,
                          ),
                        ],
                      ),
                      child: const Icon(
                        LucideIcons.briefcase,
                        size: 48,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign in to your recruiter account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                  const SizedBox(height: 36),

                  // Email with blue background
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: CustomTextField(
                      controller: _emailController,
                      labelText: 'Email',
                      hintText: 'recruiter@company.com',
                      keyboardType: TextInputType.emailAddress,
                      prefixIcon: const Icon(LucideIcons.mail),
                      validator: (value) {
                        if (value == null ||
                            value.isEmpty ||
                            !value.contains('@')) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Password with blue background
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: CustomTextField(
                      controller: _passwordController,
                      labelText: 'Password',
                      hintText: '••••••••',
                      obscureText: _obscurePassword,
                      prefixIcon: const Icon(LucideIcons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? LucideIcons.eyeOff
                              : LucideIcons.eye,
                          color: AppTheme.mutedForeground,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your password';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: null, // TODO: Implement Forgot Password
                      child: Text('Forgot Password?'),
                    ),
                  ),
                  const SizedBox(height: 16),

                  if (authController.errorMessage.isNotEmpty &&
                      !authController.isLoggedIn)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        authController.errorMessage,
                        style: const TextStyle(
                          color: AppTheme.errorColor,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  // Login Button (primary)
                  GradientButton(
                    text: 'Sign In',
                    onPressed: _handleLogin,
                    isLoading: authController.isLoading, colors: [Color(0xFF163968)], textStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 19),

                  // Divider and OR
                  Row(
                    children: [
                      const Expanded(child: Divider()),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Text(
                          'OR',
                          style: TextStyle(
                            color: AppTheme.mutedForeground,
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const Expanded(child: Divider()),
                    ],
                  ),
                  const SizedBox(height: 19),

                  // Social Login Buttons Grid (Google, Github)
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: authController.isLoading ? null : () {},
                          icon: Image.asset(
                            'assets/company_assets/google_logo.png',
                            height: 22,
                            width: 22,
                          ),
                          label: const Text('Google'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(
                                color: Colors.redAccent.withOpacity(0.4)),
                            foregroundColor: Colors.redAccent,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: authController.isLoading ? null : () {},
                          icon: Image.asset(
                            'assets/company_assets/github_logo.png',
                            height: 22,
                            width: 22,
                          ),
                          label: const Text('GitHub'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            side: BorderSide(
                                color: Colors.black.withOpacity(0.24)),
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Signup Link
                  TextButton(
                    onPressed: authController.isLoading
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const SignupScreen(),
                              ),
                            );
                          },
                    child: const Text(
                        'Don\'t have an account? Register Here',
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        )),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
