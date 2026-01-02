// // import 'package:educourse/view/admin_dashboard_view.dart';
// import 'package:educourse/view/admin_signUp_screen.dart';
// import 'package:educourse/view/dashboard_view.dart';
// import 'package:flutter/material.dart';

// // --- MOCK DEPENDENCIES START ---
// // In a real project, these would be in separate files.
// // They are included here to make the provided file complete and runnable.

// class AdminModel {
//   final String email;
//   final String password;
//   final bool rememberMe;

//   AdminModel({
//     required this.email,
//     required this.password,
//     required this.rememberMe,
//   });
// }

// class AdminLoginController {
//   /// Handles the admin login logic.
//   void handleLogin(BuildContext context, AdminModel admin) {
//     if (admin.email.isEmpty || admin.password.isEmpty) {
//       _showSnackBar(context, "Please enter both email and password.");
//       return;
//     }

//     // Mocking an asynchronous login attempt
//     Future.delayed(const Duration(milliseconds: 1500), () {
//       if (admin.email == "admin@edu.com" && admin.password == "password123") {
//         _showSnackBar(
//           context,
//           "Login Successful! Welcome, Admin.",
//           isError: false,
//         );
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (context) => const DashboardView()),
//         );
//       } else {
//         _showSnackBar(context, "Invalid credentials or account not found.");
//       }
//     });
//   }

//   void _showSnackBar(
//     BuildContext context,
//     String message, {
//     bool isError = true,
//   }) {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
//         behavior: SnackBarBehavior.floating,
//         duration: const Duration(seconds: 3),
//       ),
//     );
//   }
// }
// // --- MOCK DEPENDENCIES END ---

// class AdminApp extends StatelessWidget {
//   const AdminApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Admin Portal Login',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//         fontFamily: 'Inter',
//         inputDecorationTheme: InputDecorationTheme(
//           filled: true,
//           fillColor: Colors.white,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide.none,
//           ),
//           enabledBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: BorderSide(color: Colors.grey.shade300),
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(12),
//             borderSide: const BorderSide(color: Color(0xff0066ff), width: 2),
//           ),
//         ),
//       ),
//       home: const AdminLoginView(),
//     );
//   }
// }
// // --- WIDGET START ---

// class AdminLoginView extends StatefulWidget {
//   const AdminLoginView({super.key});

//   @override
//   State<AdminLoginView> createState() => _AdminLoginViewState();
// }

// class _AdminLoginViewState extends State<AdminLoginView> {
//   // Use a final variable for the controller instance
//   final _controller = AdminLoginController();

//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _rememberMe = false;

//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Lighter background for the entire page
//       backgroundColor: const Color(0xfff5f7fa),
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           bool isWide = constraints.maxWidth > 800;

//           return Row(
//             children: [
//               // Left Panel (Visible only on wide screens)
//               if (isWide)
//                 Expanded(
//                   flex: 1,
//                   child: Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         // Slightly deeper, more professional gradient
//                         colors: [Color(0xff004d99), Color(0xff0066ff)],
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                       ),
//                     ),
//                     child: Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(50.0),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: const [
//                             Icon(
//                               Icons.admin_panel_settings_outlined,
//                               color: Colors.white,
//                               size: 100,
//                             ),
//                             SizedBox(height: 30),
//                             Text(
//                               "Admin Portal Access",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 32,
//                                 fontWeight: FontWeight.w900,
//                                 letterSpacing: 1.5,
//                               ),
//                             ),
//                             SizedBox(height: 15),
//                             Text(
//                               "Securely manage user accounts, courses, and system activities from this dashboard.",
//                               style: TextStyle(
//                                 color: Colors.white70,
//                                 fontSize: 16,
//                                 height: 1.5,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),

//               // Right Panel (Login Form)
//               Expanded(
//                 flex: 1,
//                 child: Center(
//                   child: SingleChildScrollView(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 30,
//                       vertical: 40,
//                     ),
//                     child: Container(
//                       padding: const EdgeInsets.all(40),
//                       // Responsive width constraint
//                       constraints: BoxConstraints(maxWidth: isWide ? 450 : 380),
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(18),
//                         // Stronger, cleaner shadow for better visual depth
//                         boxShadow: [
//                           BoxShadow(
//                             color: const Color(0xff004d99).withOpacity(0.1),
//                             blurRadius: 30,
//                             offset: const Offset(0, 15),
//                           ),
//                           BoxShadow(
//                             color: Colors.grey.withOpacity(0.05),
//                             blurRadius: 5,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           const Text(
//                             "Welcome Back",
//                             style: TextStyle(
//                               fontSize: 16,
//                               color: Color(0xff0066ff),
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           const Text(
//                             "Admin Login",
//                             style: TextStyle(
//                               fontSize: 32,
//                               fontWeight: FontWeight.bold,
//                               color: Color(0xff0f172a),
//                             ),
//                           ),
//                           const SizedBox(height: 40),

//                           // Email Input
//                           TextFormField(
//                             controller: _emailController,
//                             keyboardType: TextInputType.emailAddress,
//                             decoration: const InputDecoration(
//                               labelText: "Email Address",
//                               prefixIcon: Icon(Icons.email_outlined),
//                             ),
//                           ),
//                           const SizedBox(height: 20),

//                           // Password Input
//                           TextFormField(
//                             controller: _passwordController,
//                             obscureText: true,
//                             decoration: const InputDecoration(
//                               labelText: "Password",
//                               prefixIcon: Icon(Icons.lock_outline),
//                             ),
//                           ),
//                           const SizedBox(height: 15),

//                           // Remember Me & Forgot Password Row (Fixed Structure)
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Row(
//                                 mainAxisSize: MainAxisSize.min,
//                                 children: [
//                                   SizedBox(
//                                     height: 24.0,
//                                     width: 24.0,
//                                     child: Checkbox(
//                                       value: _rememberMe,
//                                       onChanged: (value) {
//                                         setState(() {
//                                           _rememberMe = value ?? false;
//                                         });
//                                       },
//                                       activeColor: const Color(0xff0066ff),
//                                       // Minimal padding around the checkbox
//                                       materialTapTargetSize:
//                                           MaterialTapTargetSize.shrinkWrap,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 4),
//                                   const Text(
//                                     "Remember Me",
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       color: Color(0xff475569),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               TextButton(
//                                 onPressed: () {
//                                   _controller.handleLogin(
//                                     context,
//                                     AdminModel(
//                                       email: 'reset_placeholder',
//                                       password: '',
//                                       rememberMe: false,
//                                     ),
//                                   );
//                                 },
//                                 child: const Text(
//                                   "Forgot Password?",
//                                   style: TextStyle(color: Color(0xff0066ff)),
//                                 ),
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 30),

//                           // Login Button
//                           SizedBox(
//                             width: double.infinity,
//                             height:
//                                 52, // Slightly taller for better touch target
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 _controller.handleLogin(
//                                   context,
//                                   AdminModel(
//                                     email: _emailController.text.trim(),
//                                     password: _passwordController.text.trim(),
//                                     rememberMe: _rememberMe,
//                                   ),
//                                 );
//                                 DashboardView();
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xff0066ff),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 elevation: 5,
//                                 shadowColor: const Color(
//                                   0xff0066ff,
//                                 ).withOpacity(0.3),
//                               ),
//                               child: const Text(
//                                 "Login to Dashboard",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           //                          ElevatedButton(
//                           SizedBox(height: 10),
//                           SizedBox(
//                             width: double.infinity,
//                             height: 52,
//                             child: ElevatedButton(
//                               onPressed: () {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder:
//                                         (context) => AdminSignupScreen(
//                                           onSignupSuccess: (email, password) {
//                                             // Optional: Auto-fill or show message
//                                           },
//                                           onThemeToggle:
//                                               () {}, // Add your theme toggle logic if needed
//                                           onLoginRedirect: () {
//                                             Navigator.pop(
//                                               context,
//                                             ); // Return to login
//                                           },
//                                           isDark:
//                                               false, // Change to true if using dark mode
//                                         ),
//                                   ),
//                                 );
//                               },
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xff0066ff),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 elevation: 5,
//                                 shadowColor: const Color(
//                                   0xff0066ff,
//                                 ).withOpacity(0.3),
//                               ),
//                               child: const Text(
//                                 "Create Account",
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(height: 30),
//                           // OR Divider
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Container(
//                                 width: 40,
//                                 height: 1,
//                                 color: Colors.grey[300],
//                               ),
//                               const SizedBox(width: 10),
//                               const Text(
//                                 "OR",
//                                 style: TextStyle(color: Color(0xff94a3b8)),
//                               ),
//                               const SizedBox(width: 10),
//                               Container(
//                                 width: 40,
//                                 height: 1,
//                                 color: Colors.grey[300],
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 30),

//                           // Google Login Button
//                           SizedBox(
//                             width: double.infinity,
//                             height: 52,
//                             child: OutlinedButton.icon(
//                               onPressed: () {
//                                 _controller.handleLogin(
//                                   context,
//                                   AdminModel(
//                                     email: 'google_placeholder',
//                                     password: '',
//                                     rememberMe: false,
//                                   ),
//                                 );
//                               },
//                               icon: const Icon(
//                                 Icons.g_mobiledata,
//                                 size: 28,
//                                 color: Color(0xff0f172a),
//                               ),
//                               label: const Text(
//                                 "Continue with Google",
//                                 style: TextStyle(fontSize: 16),
//                               ),
//                               style: OutlinedButton.styleFrom(
//                                 foregroundColor: const Color(0xff0f172a),
//                                 backgroundColor: Colors.white,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 side: BorderSide(color: Colors.grey.shade300),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

/**====================================================== */

// import 'package:educourse/view/admin_signUp_screen.dart';
// import 'package:educourse/view/dashboard_view.dart';
// import 'package:flutter/material.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AdminModel {
//   final String email;
//   final String password;
//   final bool rememberMe;

//   AdminModel({
//     required this.email,
//     required this.password,
//     required this.rememberMe,
//   });
// }

// class AdminLoginController {
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   /// Firebase Login Logic Added
//   Future<void> handleLogin(BuildContext context, AdminModel admin) async {
//     if (admin.email.isEmpty || admin.password.isEmpty) {
//       _showSnackBar(context, "Please enter both email and password.");
//       return;
//     }

//     try {
//       // Firebase Login
//       await _auth.signInWithEmailAndPassword(
//         email: admin.email,
//         password: admin.password,
//       );

//       _showSnackBar(
//         context,
//         "Login Successful! Redirecting...",
//         isError: false,
//       );

//       // Redirect to Dashboard
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const DashboardView()),
//       );
//     } on FirebaseAuthException catch (e) {
//       String msg = "Login failed. Please try again.";
//       if (e.code == "user-not-found") msg = "No user found with this email.";
//       if (e.code == "wrong-password") msg = "Wrong password entered.";
//       if (e.code == "invalid-email") msg = "Invalid email format.";
//       _showSnackBar(context, msg);
//     }
//   }

//   void _showSnackBar(
//     BuildContext context,
//     String message, {
//     bool isError = true,
//   }) {
//     ScaffoldMessenger.of(context).hideCurrentSnackBar();
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: isError ? Colors.red.shade600 : Colors.green.shade600,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }
// }

// class AdminLoginView extends StatefulWidget {
//   const AdminLoginView({super.key});

//   @override
//   State<AdminLoginView> createState() => _AdminLoginViewState();
// }

// class _AdminLoginViewState extends State<AdminLoginView> {
//   final _controller = AdminLoginController();
//   final TextEditingController _emailController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   bool _rememberMe = false;
//   bool _isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xfff5f7fa),
//       body: Row(
//         children: [
//           Expanded(
//             child: Center(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(40),
//                 child: Container(
//                   padding: const EdgeInsets.all(40),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(18),
//                     boxShadow: [
//                       BoxShadow(
//                         color: const Color(0xff0066ff).withOpacity(0.2),
//                         blurRadius: 20,
//                         offset: const Offset(0, 8),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text(
//                         "Admin Login",
//                         style: TextStyle(
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       TextField(
//                         controller: _emailController,
//                         decoration: const InputDecoration(labelText: "Email"),
//                       ),
//                       const SizedBox(height: 20),
//                       TextField(
//                         controller: _passwordController,
//                         obscureText: true,
//                         decoration: const InputDecoration(
//                           labelText: "Password",
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       ElevatedButton(
//                         onPressed: () async {
//                           setState(() => _isLoading = true);
//                           await _controller.handleLogin(
//                             context,
//                             AdminModel(
//                               email: _emailController.text.trim(),
//                               password: _passwordController.text.trim(),
//                               rememberMe: _rememberMe,
//                             ),
//                           );
//                           if (mounted) setState(() => _isLoading = false);
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xff0066ff),
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                         ),
//                         child:
//                             _isLoading
//                                 ? const CircularProgressIndicator(
//                                   color: Colors.white,
//                                 )
//                                 : const Text(
//                                   "Login",
//                                   style: TextStyle(color: Colors.white),
//                                 ),
//                       ),
//                       const SizedBox(height: 12),
//                       TextButton(
//                         onPressed: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder:
//                                   (context) => AdminSignupScreen(
//                                     onSignupSuccess: (_, __) {},
//                                     onThemeToggle: () {},
//                                     onLoginRedirect:
//                                         () => Navigator.pop(context),
//                                     isDark: false,
//                                   ),
//                             ),
//                           );
//                         },
//                         child: const Text("Create Account"),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// // }
// import 'package:flutter/material.dart';
// import '../controller/admin_login_controller.dart';
// import 'admin_signup_screen.dart';

// class AdminLoginView extends StatefulWidget {
//   const AdminLoginView({super.key});

//   @override
//   State<AdminLoginView> createState() => _AdminLoginViewState();
// }

// class _AdminLoginViewState extends State<AdminLoginView> {
//   final AdminLoginController _controller = AdminLoginController();
//   bool _isLoading = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF3F6FF),
//       body: Center(
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//           padding: const EdgeInsets.all(25),
//           width: 380,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(18),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.15),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Welcome Admin 👋",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   "Please login to your account",
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 const SizedBox(height: 25),

//                 // Email
//                 TextField(
//                   controller: _controller.emailController,
//                   decoration: InputDecoration(
//                     hintText: "Email Address",
//                     prefixIcon: const Icon(Icons.email_outlined),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 15),

//                 // Password
//                 TextField(
//                   controller: _controller.passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     hintText: "Password",
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),

//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: TextButton(
//                     onPressed: () {},
//                     child: const Text("Forgot Password?"),
//                   ),
//                 ),

//                 // Login
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: _isLoading
//                         ? null
//                         : () async {
//                             setState(() => _isLoading = true);
//                             String result = await _controller.loginAdmin();
//                             setState(() => _isLoading = false);

//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text(result)),
//                             );
//                           },
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child: _isLoading
//                         ? const CircularProgressIndicator(
//                             color: Colors.white,
//                           )
//                         : const Text(
//                             "Login",
//                             style: TextStyle(fontSize: 16),
//                           ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Divider
//                 Row(
//                   children: const [
//                     Expanded(child: Divider()),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: Text("or continue with"),
//                     ),
//                     Expanded(child: Divider()),
//                   ],
//                 ),
//                 const SizedBox(height: 15),

//                 // Social Login Buttons
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _socialButton(Icons.g_mobiledata, "Google"),
//                     _socialButton(Icons.facebook, "Facebook"),
//                     _socialButton(Icons.apple, "Apple"),
//                   ],
//                 ),
//                 const SizedBox(height: 25),

//                 // Signup Link
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           PageRouteBuilder(
//                             transitionDuration:
//                                 const Duration(milliseconds: 500),
//                             pageBuilder: (_, __, ___) => AdminSignupScreen(
//                               isDark: false,
//                               onThemeToggle: () {},
//                               onSignupSuccess: (_, __) {},
//                               onLoginRedirect: () {
//                                 Navigator.pop(context);
//                               },
//                             ),
//                             transitionsBuilder: (_, anim, __, child) {
//                               return ScaleTransition(
//                                 scale: anim,
//                                 child: child,
//                               );
//                             },
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Create Account",
//                         style: TextStyle(
//                           color: Colors.blue,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 10),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _socialButton(IconData icon, String title) {
//     return ElevatedButton.icon(
//       onPressed: () {},
//       icon: Icon(icon),
//       label: Text(title),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black87,
//         elevation: 3,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       ),
//     );
//   }
// }

/**Below code is working  */
// // lib/view/admin_login_view.dart
// import 'package:educourse/view/dashboard_view.dart';
// import 'package:flutter/material.dart';
// import '../controller/admin_login_controller.dart';
// import 'admin_signup_screen.dart';

// class AdminLoginView extends StatefulWidget {
//   const AdminLoginView({super.key});

//   @override
//   State<AdminLoginView> createState() => _AdminLoginViewState();
// }

// class _AdminLoginViewState extends State<AdminLoginView> {
//   final AdminLoginController _controller = AdminLoginController();
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Future<void> _onLoginPressed() async {
//     setState(() => _isLoading = true);

//     final result = await _controller.loginAdmin();

//     if (!mounted) return;
//     setState(() => _isLoading = false);

//     // Show message
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(result)));

//     // If login success, navigate to dashboard
//     if (result.toLowerCase().contains("login successful")) {
//       // small delay so user sees the snackbar (optional)
//       await Future.delayed(const Duration(milliseconds: 300));
//       if (!mounted) return;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const DashboardView()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF3F6FF),
//       body: Center(
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//           padding: const EdgeInsets.all(25),
//           width: 380,
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(18),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.15),
//                 blurRadius: 20,
//                 offset: const Offset(0, 10),
//               ),
//             ],
//           ),
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 const SizedBox(height: 10),
//                 const Text(
//                   "Welcome Admin 👋",
//                   style: TextStyle(
//                     fontSize: 28,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blue,
//                   ),
//                 ),
//                 const SizedBox(height: 6),
//                 const Text(
//                   "Please login to your account",
//                   style: TextStyle(color: Colors.grey),
//                 ),
//                 const SizedBox(height: 25),

//                 // Email
//                 TextField(
//                   controller: _controller.emailController,
//                   keyboardType: TextInputType.emailAddress,
//                   decoration: InputDecoration(
//                     hintText: "Email Address",
//                     prefixIcon: const Icon(Icons.email_outlined),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 15),

//                 // Password
//                 TextField(
//                   controller: _controller.passwordController,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     hintText: "Password",
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                 ),

//                 Align(
//                   alignment: Alignment.centerRight,
//                   child: TextButton(
//                     onPressed: () {
//                       // TODO: add forgot password flow (sendPasswordResetEmail)
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text("Forgot password flow not implemented"),
//                         ),
//                       );
//                     },
//                     child: const Text("Forgot Password?"),
//                   ),
//                 ),

//                 // Login
//                 SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: _isLoading ? null : _onLoginPressed,
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                     ),
//                     child:
//                         _isLoading
//                             ? const SizedBox(
//                               height: 20,
//                               width: 20,
//                               child: CircularProgressIndicator(
//                                 color: Colors.white,
//                                 strokeWidth: 2,
//                               ),
//                             )
//                             : const Text(
//                               "Login",
//                               style: TextStyle(fontSize: 16),
//                             ),
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 // Divider
//                 Row(
//                   children: const [
//                     Expanded(child: Divider()),
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 10),
//                       child: Text("or continue with"),
//                     ),
//                     Expanded(child: Divider()),
//                   ],
//                 ),
//                 const SizedBox(height: 15),

//                 // Social Login Buttons (dummy)
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _socialButton(Icons.g_mobiledata, "Google"),
//                     _socialButton(Icons.facebook, "Facebook"),
//                     _socialButton(Icons.apple, "Apple"),
//                   ],
//                 ),
//                 const SizedBox(height: 25),

//                 // Signup Link
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don't have an account? "),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           PageRouteBuilder(
//                             transitionDuration: const Duration(
//                               milliseconds: 500,
//                             ),
//                             pageBuilder:
//                                 (_, __, ___) => AdminSignupScreen(
//                                   isDark: false,
//                                   onThemeToggle: () {},
//                                   onSignupSuccess: (email, pass) {
//                                     // optional: prefill fields or show message
//                                     _controller.emailController.text = email;
//                                     _controller.passwordController.text = pass;
//                                   },
//                                   onLoginRedirect: () {
//                                     Navigator.pop(context);
//                                   },
//                                 ),
//                             transitionsBuilder: (_, anim, __, child) {
//                               return ScaleTransition(scale: anim, child: child);
//                             },
//                           ),
//                         );
//                       },
//                       child: const Text(
//                         "Create Account",
//                         style: TextStyle(
//                           color: Colors.blue,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 10),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _socialButton(IconData icon, String title) {
//     return ElevatedButton.icon(
//       onPressed: () {
//         // Dummy button — implement real social sign-in later
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('$title login not configured')));
//       },
//       icon: Icon(icon),
//       label: Text(title),
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         foregroundColor: Colors.black87,
//         elevation: 3,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//         padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       ),
//     );
//   }
// }

/***********************belo is final code **************************************** */

// import 'package:educourse/AdminLogin/view/admin_signUp_screen.dart';
// import 'package:educourse/AdminLogin/view/dashboard_view.dart';
// import 'package:flutter/material.dart';
// import 'package:educourse/AdminLogin/controller/admin_login_controller.dart';
// // import '../../view/admin_signup_screen.dart';

// class AdminLoginView extends StatefulWidget {
//   const AdminLoginView({super.key});

//   @override
//   State<AdminLoginView> createState() => _AdminLoginViewState();
// }

// class _AdminLoginViewState extends State<AdminLoginView>
//     with SingleTickerProviderStateMixin {
//   final AdminLoginController _controller = AdminLoginController();
//   bool _isLoading = false;

//   late AnimationController _animController;
//   late Animation<double> _scaleAnim;

//   @override
//   void initState() {
//     super.initState();
//     _animController = AnimationController(
//       duration: const Duration(milliseconds: 700),
//       vsync: this,
//     );
//     _scaleAnim = CurvedAnimation(
//       parent: _animController,
//       curve: Curves.easeOutBack,
//     );
//     _animController.forward();
//   }

//   @override
//   void dispose() {
//     _animController.dispose();
//     _controller.dispose();
//     super.dispose();
//   }

//   // Modern Custom SnackBar with icon and color
//   void showCustomSnackBar(
//     BuildContext context,
//     String message, {
//     Color backgroundColor = Colors.black87,
//     IconData? icon,
//     Duration duration = const Duration(seconds: 2),
//   }) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Row(
//           children: [
//             if (icon != null) ...[
//               Icon(icon, color: Colors.white, size: 22),
//               const SizedBox(width: 12),
//             ],
//             Expanded(
//               child: Text(
//                 message,
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//           ],
//         ),
//         backgroundColor: backgroundColor,
//         behavior: SnackBarBehavior.floating,
//         elevation: 8,
//         margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//         duration: duration,
//       ),
//     );
//   }

//   Future<void> _onLoginPressed() async {
//     setState(() => _isLoading = true);

//     final result = await _controller.loginAdmin();

//     if (!mounted) return;
//     setState(() => _isLoading = false);
//     _controller.emailController.clear();
//     _controller.passwordController.clear();

//     // Strong UIUX SnackBar
//     showCustomSnackBar(
//       context,
//       result,
//       backgroundColor:
//           result.toLowerCase().contains('login successful')
//               ? Colors.green
//               : Colors.red,
//       icon:
//           result.toLowerCase().contains('login successful')
//               ? Icons.check_circle
//               : Icons.error,
//       duration: const Duration(seconds: 3),
//     );

//     if (result.toLowerCase().contains("login successful")) {
//       await Future.delayed(const Duration(milliseconds: 300));
//       if (!mounted) return;
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const DashboardView()),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF3F6FF),
//       body: Center(
//         child: ScaleTransition(
//           scale: _scaleAnim,
//           child: AnimatedOpacity(
//             duration: const Duration(milliseconds: 700),
//             opacity: 1.0,
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 500),
//               curve: Curves.easeInOut,
//               padding: const EdgeInsets.all(25),
//               width: 380,
//               decoration: BoxDecoration(
//                 gradient: const LinearGradient(
//                   colors: [
//                     Color(0xFFD2E5FF),
//                     Color(0xFFB7F3F3),
//                     Color(0xFFF3F6FF),
//                   ],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(18),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.blue.withOpacity(0.16),
//                     blurRadius: 22,
//                     offset: const Offset(0, 10),
//                   ),
//                 ],
//               ),
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     const SizedBox(height: 10),
//                     const Text(
//                       "Welcome Admin 👋",
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.blue,
//                       ),
//                     ),
//                     const SizedBox(height: 6),
//                     const Text(
//                       "Please login to your account",
//                       style: TextStyle(color: Colors.grey, fontSize: 15),
//                     ),
//                     const SizedBox(height: 25),

//                     // Email
//                     TextField(
//                       controller: _controller.emailController,
//                       keyboardType: TextInputType.emailAddress,
//                       decoration: InputDecoration(
//                         hintText: "Email Address",
//                         prefixIcon: const Icon(Icons.email_outlined),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 15),

//                     // Password
//                     TextField(
//                       controller: _controller.passwordController,
//                       obscureText: true,
//                       decoration: InputDecoration(
//                         hintText: "Password",
//                         prefixIcon: const Icon(Icons.lock_outline),
//                         border: OutlineInputBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                     ),

//                     Align(
//                       alignment: Alignment.centerRight,
//                       child: TextButton(
//                         onPressed: () {
//                           showCustomSnackBar(
//                             context,
//                             "Forgot password flow not implemented",
//                             backgroundColor: Colors.orange,
//                             icon: Icons.info_outline,
//                           );
//                         },
//                         child: const Text("Forgot Password?"),
//                       ),
//                     ),

//                     // Login Button
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton(
//                         onPressed: _isLoading ? null : _onLoginPressed,
//                         style: ElevatedButton.styleFrom(
//                           padding: const EdgeInsets.symmetric(vertical: 14),
//                           backgroundColor: Colors.blue,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                         ),
//                         child:
//                             _isLoading
//                                 ? const SizedBox(
//                                   height: 20,
//                                   width: 20,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                                 : const Text(
//                                   "Login",
//                                   style: TextStyle(
//                                     fontSize: 20,
//                                     color: Colors.white,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // Divider with text
//                     Row(
//                       children: const [
//                         Expanded(child: Divider()),
//                         Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 10),
//                           child: Text("or continue with"),
//                         ),
//                         Expanded(child: Divider()),
//                       ],
//                     ),
//                     const SizedBox(height: 15),

//                     // Colorful Social Buttons Column
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         _socialButton(
//                           Colors.white,
//                           const Color(0xFF4285F4),
//                           Icons.g_mobiledata,
//                           "Continue with Google",
//                         ),
//                         const SizedBox(height: 14),
//                         _socialButton(
//                           Colors.white,
//                           const Color(0xFF1877F3),
//                           Icons.facebook,
//                           "Continue with Facebook",
//                         ),
//                         const SizedBox(height: 14),
//                         _socialButton(
//                           Colors.white,
//                           Colors.black,
//                           Icons.apple,
//                           "Continue with Apple",
//                         ),
//                         const SizedBox(height: 14),
//                         _socialButton(
//                           Colors.white,
//                           const Color(0xFF1DA1F2),
//                           Icons.alternate_email,
//                           "Continue with Twitter",
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 25),

//                     // Signup Link
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         const Text("Don't have an account? "),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(
//                               context,
//                               PageRouteBuilder(
//                                 transitionDuration: const Duration(
//                                   milliseconds: 500,
//                                 ),
//                                 pageBuilder:
//                                     (_, __, ___) => AdminSignupScreen(
//                                       isDark: false,
//                                       onThemeToggle: () {},
//                                       onSignupSuccess: (email, pass) {
//                                         _controller.emailController.text =
//                                             email;
//                                         _controller.passwordController.text =
//                                             pass;
//                                       },
//                                       onLoginRedirect: () {
//                                         Navigator.pop(context);
//                                       },
//                                     ),
//                                 transitionsBuilder: (_, anim, __, child) {
//                                   return ScaleTransition(
//                                     scale: anim,
//                                     child: child,
//                                   );
//                                 },
//                               ),
//                             );
//                           },
//                           child: const Text(
//                             "Create Account",
//                             style: TextStyle(
//                               color: Colors.blue,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 10),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _socialButton(
//     Color baseColor,
//     Color accentColor,
//     IconData icon,
//     String title,
//   ) {
//     return Material(
//       color: accentColor,
//       borderRadius: BorderRadius.circular(10),
//       elevation: 4,
//       child: InkWell(
//         borderRadius: BorderRadius.circular(10),
//         onTap: () {
//           showCustomSnackBar(
//             context,
//             '$title login not configured',
//             backgroundColor: Colors.blue,
//             icon: Icons.info_outline,
//           );
//         },
//         child: Container(
//           width: double.infinity,
//           padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(icon, color: baseColor, size: 22),
//               const SizedBox(width: 12),
//               Text(
//                 title,
//                 style: TextStyle(
//                   color: baseColor,
//                   fontWeight: FontWeight.w600,
//                   fontSize: 16,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

/********************************************** */
import 'package:educourse/AdminLogin/view/admin_signUp_screen.dart';
import 'package:educourse/AdminLogin/view/dashboard_view.dart';
import 'package:flutter/material.dart';
import 'package:educourse/AdminLogin/controller/admin_login_controller.dart';

class AdminLoginView extends StatefulWidget {
  const AdminLoginView({super.key});

  @override
  State<AdminLoginView> createState() => _AdminLoginViewState();
}

class _AdminLoginViewState extends State<AdminLoginView>
    with SingleTickerProviderStateMixin {
  final AdminLoginController _controller = AdminLoginController();
  bool _isLoading = false;

  late AnimationController _animController;
  late Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      duration: const Duration(milliseconds: 700),
      vsync: this,
    );
    _scaleAnim = CurvedAnimation(
      parent: _animController,
      curve: Curves.easeOutBack,
    );
    _animController.forward();
  }

  @override
  void dispose() {
    _animController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void showCustomSnackBar(
    BuildContext context,
    String message, {
    Color backgroundColor = Colors.black87,
    IconData? icon,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white, size: 22),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: backgroundColor,
        behavior: SnackBarBehavior.floating,
        elevation: 8,
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        duration: duration,
      ),
    );
  }

  Future<void> _onLoginPressed() async {
    setState(() => _isLoading = true);
    final result = await _controller.loginAdmin();
    if (!mounted) return;
    setState(() => _isLoading = false);
    _controller.emailController.clear();
    _controller.passwordController.clear();

    showCustomSnackBar(
      context,
      result,
      backgroundColor:
          result.toLowerCase().contains('login successful')
              ? Colors.green
              : Colors.red,
      icon:
          result.toLowerCase().contains('login successful')
              ? Icons.check_circle
              : Icons.error,
      duration: const Duration(seconds: 3),
    );

    if (result.toLowerCase().contains("login successful")) {
      await Future.delayed(const Duration(milliseconds: 300));
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardView()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Pure white background as per the image
      body: Center(
        child: ScaleTransition(
          scale: _scaleAnim,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 700),
            opacity: 1.0,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOut,
              padding: const EdgeInsets.all(22),
              width: 380,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.13),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 10),
                    // Top Logo with glow
                    Container(
                      width: 104,
                      height: 104,
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.09),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.blue.withOpacity(0.15),
                            blurRadius: 35,
                            spreadRadius: 13,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Icon(
                          Icons.school_rounded,
                          size: 58,
                          color: Colors.blue[600],
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),

                    // Title/Subtitle
                    const Text(
                      "Admin Login",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      "Enter your credentials to continue",
                      style: TextStyle(color: Colors.black54, fontSize: 15),
                    ),
                    const SizedBox(height: 25),

                    // Email Field
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: TextField(
                        controller: _controller.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                          hintText: "Email address",
                          prefixIcon: const Icon(Icons.email_outlined),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.blue[50], // Ensures bg
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Password Field
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: TextField(
                        controller: _controller.passwordController,
                        obscureText: true,
                        decoration: InputDecoration(
                          hintText: "Password",
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                          filled: true,
                          fillColor: Colors.blue[50], // Ensures bg
                        ),
                      ),
                    ),
                    const SizedBox(height: 13),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () {
                          showCustomSnackBar(
                            context,
                            "Forgot password flow not implemented",
                            backgroundColor: Colors.orange,
                            icon: Icons.info_outline,
                          );
                        },
                        child: const Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Login Button (solid blue, full width, shadow)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _onLoginPressed,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue[600],
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          shadowColor: Colors.blue.withOpacity(0.1),
                        ),
                        child:
                            _isLoading
                                ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                                : const Text(
                                  "Login",
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                      ),
                    ),
                    const SizedBox(height: 11),

                    // Sign Up Button (outlined, blue, rounded)
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder:
                                  (context) => AdminSignupScreen(
                                    isDark: false,
                                    onThemeToggle: () {},
                                    onSignupSuccess: (email, pass) {
                                      _controller.emailController.text = email;
                                      _controller.passwordController.text =
                                          pass;
                                    },
                                    onLoginRedirect: () {
                                      Navigator.pop(context);
                                    },
                                  ),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.blue[600],
                          side: BorderSide(color: Colors.blue[600]!),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Sign Up",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1976D2),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 23),
                    Text(
                      "Or login with",
                      style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 17),

                    // Social Buttons: 2x2 grid layout
                    Row(
                      children: [
                        Expanded(
                          child: _socialButton(
                            Colors.white,
                            const Color(0xFFFEE4E4),
                            Icons.g_mobiledata,
                            "Google",
                            textColor: Colors.red,
                            iconColor: Colors.red,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _socialButton(
                            Colors.white,
                            const Color(0xFFE3F0FF),
                            Icons.facebook,
                            "Facebook",
                            textColor: Colors.blue[700]!,
                            iconColor: Colors.blue[700]!,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Expanded(
                          child: _socialButton(
                            Colors.white,
                            const Color(0xFFE0F7FF),
                            Icons.alternate_email,
                            "Twitter",
                            textColor: Colors.lightBlue,
                            iconColor: Colors.lightBlue,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _socialButton(
                            Colors.white,
                            const Color(0xFFE8EEFF),
                            Icons.business_center_rounded,
                            "LinkedIn",
                            textColor: Colors.indigo,
                            iconColor: Colors.indigo,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Signup Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text("Don't have an account? "),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder:
                                    (context) => AdminSignupScreen(
                                      isDark: false,
                                      onThemeToggle: () {},
                                      onSignupSuccess: (email, pass) {
                                        _controller.emailController.text =
                                            email;
                                        _controller.passwordController.text =
                                            pass;
                                      },
                                      onLoginRedirect: () {
                                        Navigator.pop(context);
                                      },
                                    ),
                              ),
                            );
                          },
                          child: const Text(
                            "Create Account",
                            style: TextStyle(
                              color: Colors.blue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _socialButton(
    Color baseColor,
    Color accentColor,
    IconData icon,
    String title, {
    Color textColor = Colors.black,
    Color iconColor = Colors.black,
  }) {
    return Material(
      color: accentColor,
      borderRadius: BorderRadius.circular(10),
      elevation: 1,
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: () {
          showCustomSnackBar(
            context,
            '$title login not configured',
            backgroundColor: Colors.blue,
            icon: Icons.info_outline,
          );
        },
        child: SizedBox(
          width: double.infinity,
          height: 46,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: iconColor, size: 22),
              const SizedBox(width: 9),
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
