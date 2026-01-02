// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class StudentSignupScreen extends StatefulWidget {
//   const StudentSignupScreen({Key? key}) : super(key: key);

//   @override
//   _StudentSignupScreenState createState() => _StudentSignupScreenState();
// }

// class _StudentSignupScreenState extends State<StudentSignupScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController _emailCtrl = TextEditingController();
//   final TextEditingController _passwordCtrl = TextEditingController();
//   final TextEditingController _confirmPasswordCtrl = TextEditingController();
//   final FirebaseAuth _auth = FirebaseAuth.instance;

//   bool _isLoading = false;
//   String? _errorMessage;

//   // Function to handle user registration
//   void _signUp() async {
//     if (_formKey.currentState!.validate()) {
//       setState(() {
//         _isLoading = true;
//         _errorMessage = null;
//       });

//       try {
//         // Create user with email and password via Firebase
//         UserCredential userCredential = await _auth
//             .createUserWithEmailAndPassword(
//               email: _emailCtrl.text.trim(),
//               password: _passwordCtrl.text.trim(),
//             );
//         // Navigate to dashboard on success
//         Navigator.pushReplacementNamed(context, '/studentDashboard');
//       } on FirebaseAuthException catch (e) {
//         setState(() {
//           _errorMessage = e.message;
//         });
//       } catch (e) {
//         setState(() {
//           _errorMessage = 'An unexpected error occurred.';
//         });
//       } finally {
//         setState(() {
//           _isLoading = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // Make background white for better contrast
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         backgroundColor: Colors.white,
//         elevation: 0,
//         title: Text('Sign Up', style: GoogleFonts.poppins(color: Colors.black)),
//         centerTitle: true,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
//           child: Column(
//             children: [
//               // Icon for visual strength
//               Icon(Icons.school_rounded, size: 88, color: Colors.blueAccent),
//               const SizedBox(height: 16),
//               // Custom header text
//               Text(
//                 "Create an Account",
//                 style: GoogleFonts.poppins(
//                   fontSize: 28,
//                   fontWeight: FontWeight.w600,
//                   color: Colors.black,
//                   letterSpacing: 1.2,
//                 ),
//               ),
//               const SizedBox(height: 8),
//               Text(
//                 'Enter your details to sign up',
//                 style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
//               ),
//               const SizedBox(height: 32),
//               // Form for validation
//               Form(
//                 key: _formKey,
//                 child: Column(
//                   children: [
//                     // Email Input Field
//                     TextFormField(
//                       controller: _emailCtrl,
//                       keyboardType: TextInputType.emailAddress,
//                       style: const TextStyle(color: Colors.black),
//                       decoration: InputDecoration(
//                         labelText: 'Email',
//                         labelStyle: const TextStyle(color: Colors.grey),
//                         enabledBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.grey.shade400),
//                         ),
//                         focusedBorder: const UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blueAccent),
//                         ),
//                       ),
//                       validator: (val) {
//                         if (val == null || !val.contains('@')) {
//                           return 'Enter a valid email';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 20),
//                     // Password Input Field
//                     TextFormField(
//                       controller: _passwordCtrl,
//                       obscureText: true,
//                       style: const TextStyle(color: Colors.black),
//                       decoration: InputDecoration(
//                         labelText: 'Password',
//                         labelStyle: const TextStyle(color: Colors.grey),
//                         enabledBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.grey.shade400),
//                         ),
//                         focusedBorder: const UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blueAccent),
//                         ),
//                       ),
//                       validator: (val) {
//                         if (val == null || val.length < 6) {
//                           return 'Password should be at least 6 characters';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 20),
//                     // Confirm Password Input Field
//                     TextFormField(
//                       controller: _confirmPasswordCtrl,
//                       obscureText: true,
//                       style: const TextStyle(color: Colors.black),
//                       decoration: InputDecoration(
//                         labelText: 'Confirm Password',
//                         labelStyle: const TextStyle(color: Colors.grey),
//                         enabledBorder: UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.grey.shade400),
//                         ),
//                         focusedBorder: const UnderlineInputBorder(
//                           borderSide: BorderSide(color: Colors.blueAccent),
//                         ),
//                       ),
//                       validator: (val) {
//                         if (val != _passwordCtrl.text) {
//                           return 'Passwords do not match';
//                         }
//                         return null;
//                       },
//                     ),
//                     const SizedBox(height: 36),
//                     // Show loader or Sign Up button
//                     _isLoading
//                         ? const CircularProgressIndicator(
//                           color: Colors.blueAccent,
//                         )
//                         : ElevatedButton(
//                           onPressed: _signUp,
//                           style: ElevatedButton.styleFrom(
//                             minimumSize: const Size.fromHeight(48),
//                             backgroundColor: Colors.blueAccent,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             elevation: 8,
//                           ),
//                           child: const Text(
//                             'Sign Up',
//                             style: TextStyle(
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                     // Show error message if any
//                     if (_errorMessage != null) ...[
//                       const SizedBox(height: 20),
//                       Text(
//                         _errorMessage!,
//                         style: const TextStyle(color: Colors.redAccent),
//                       ),
//                     ],
//                     const SizedBox(height: 20),
//                     // Option to go back to login
//                     TextButton(
//                       onPressed: () {
//                         Navigator.pop(context); // Return to login screen
//                       },
//                       child: Text(
//                         'Already have an account? Login',
//                         style: GoogleFonts.poppins(color: Colors.grey),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:educourse/student_login/heaalth/health_setup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentSignupScreen extends StatefulWidget {
  const StudentSignupScreen({Key? key}) : super(key: key);

  @override
  _StudentSignupScreenState createState() => _StudentSignupScreenState();
}

class _StudentSignupScreenState extends State<StudentSignupScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _confirmPasswordCtrl = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;

  bool _isLoading = false;
  String? _errorMessage;
  late AnimationController _logoController;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  // Function to handle user registration and health collection setup
  Future<void> _signUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
        _errorMessage = null;
      });
      try {
        UserCredential userCredential = await _auth
            .createUserWithEmailAndPassword(
              email: _emailCtrl.text.trim(),
              password: _passwordCtrl.text.trim(),
            );
        final userId = userCredential.user!.uid;
        final userEmail = userCredential.user?.email ?? '';

        // Add this line below without changing anything else:
        await HealthSetup.initializeUserData(userId, userEmail);

        // Rest of your code remains unchanged:
        _emailCtrl.clear();
        _passwordCtrl.clear();
        _confirmPasswordCtrl.clear();

        Navigator.pushReplacementNamed(context, '/studentDashboard');
      } on FirebaseAuthException catch (e) {
        setState(() {
          _errorMessage = e.message;
        });
      } catch (e) {
        setState(() {
          _errorMessage = 'An unexpected error occurred.';
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }

      // try {
      //   UserCredential userCredential = await _auth
      //       .createUserWithEmailAndPassword(
      //         email: _emailCtrl.text.trim(),
      //         password: _passwordCtrl.text.trim(),
      //       );
      //   final userId = userCredential.user!.uid;

      //   // Setup health analytics collections for the new user
      //   await setupHealthCollections(userId);

      //   _emailCtrl.clear();
      //   _passwordCtrl.clear();
      //   _confirmPasswordCtrl.clear();

      //   // Navigate to dashboard page on success
      //   Navigator.pushReplacementNamed(context, '/studentDashboard');
      // } on FirebaseAuthException catch (e) {
      //   setState(() {
      //     _errorMessage = e.message;
      //   });
      // } catch (e) {
      //   setState(() {
      //     _errorMessage = 'An unexpected error occurred.';
      //   });
      // } finally {
      //   setState(() {
      //     _isLoading = false;
      //   });
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text('Sign Up', style: GoogleFonts.poppins(color: Colors.black)),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
          child: Column(
            children: [
              ScaleTransition(
                scale: CurvedAnimation(
                  parent: _logoController,
                  curve: Curves.elasticOut,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withOpacity(0.07),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Icon(
                    Icons.school_rounded,
                    size: 88,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Create an Account",
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your details to sign up',
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Email Field
                    TextFormField(
                      controller: _emailCtrl,
                      keyboardType: TextInputType.emailAddress,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: 'Email',
                        labelStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: Colors.blueAccent,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || !val.contains('@')) {
                          return 'Enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    // Password Field
                    TextFormField(
                      controller: _passwordCtrl,
                      obscureText: true,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: 'Password',
                        labelStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: Icon(
                          Icons.lock_outline,
                          color: Colors.blueAccent,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                        ),
                      ),
                      validator: (val) {
                        if (val == null || val.length < 6) {
                          return 'Password should be at least 6 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    // Confirm Password Field
                    TextFormField(
                      controller: _confirmPasswordCtrl,
                      obscureText: true,
                      style: const TextStyle(color: Colors.black),
                      decoration: InputDecoration(
                        labelText: 'Confirm Password',
                        labelStyle: const TextStyle(color: Colors.grey),
                        prefixIcon: Icon(
                          Icons.check_circle_outline,
                          color: Colors.blueAccent,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.grey.shade400),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Colors.blueAccent),
                        ),
                      ),
                      validator: (val) {
                        if (val != _passwordCtrl.text) {
                          return 'Passwords do not match';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 34),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 350),
                      child:
                          _isLoading
                              ? const CircularProgressIndicator(
                                color: Colors.blueAccent,
                              )
                              : ElevatedButton(
                                onPressed: _signUp,
                                style: ElevatedButton.styleFrom(
                                  minimumSize: const Size.fromHeight(50),
                                  backgroundColor: Colors.blueAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  elevation: 10,
                                ),
                                child: Text(
                                  'Sign Up',
                                  style: GoogleFonts.poppins(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: 1.07,
                                  ),
                                ),
                              ),
                    ),
                    if (_errorMessage != null) ...[
                      const SizedBox(height: 20),
                      Text(
                        _errorMessage!,
                        style: const TextStyle(
                          color: Colors.redAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Already have an account? Login',
                        style: GoogleFonts.poppins(
                          color: Colors.grey,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
