

import 'package:educourse/company/screens/login_selection_screen.dart';
import 'package:educourse/student_login/controller/auth_controller.dart';
import 'package:educourse/student_login/view/student_home_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_animate/flutter_animate.dart';
class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});

  @override
  _StudentLoginScreenState createState() => _StudentLoginScreenState();
}

class _StudentLoginScreenState extends State<StudentLoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();

  void _onLogin() async {
    if (_formKey.currentState!.validate()) {
      final controller = Provider.of<AuthController>(context, listen: false);
      bool success = await controller.login(
        _emailCtrl.text,
        _passwordCtrl.text,
      );
      if (success) {
        _emailCtrl.clear();
        _passwordCtrl.clear();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder:
                (_) => HomePage(
                  onNavigate: (String featureId) {
                    Navigator.pushNamed(context, '/$featureId');
                  },
                ),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(controller.errorMessage ?? 'Login failed')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<AuthController>(context);

    // ✅ IMPROVEMENT 2: PopScope added to override system back button
    // This ensures that after logout, pressing back goes to the selection screen
    // and not out of the app.
    return PopScope(
      canPop: false, // Default OS back navigation ko block kiya
      onPopInvoked: (didPop) {
        if (didPop) return;

        // Manual navigation to the selection screen.
        // 'pushReplacement' ensures that the StudentLoginScreen is removed from stack.
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            // Replace 'LoginSelectionScreen()' with the actual target screen widget
            builder: (_) => const LoginSelectionScreen(),
          ),
        );
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Animate(
              effects: [
                FadeEffect(duration: 600.ms),
                SlideEffect(duration: 600.ms, begin: const Offset(0, 0.14)),
              ],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo with background "glow"
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.blue.shade100.withOpacity(0.42),
                          blurRadius: 22,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(22),
                    child: const Icon(
                      Icons.school_rounded,
                      size: 80,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    "Student Login",
                    style: GoogleFonts.poppins(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade900,
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    'Enter your credentials to continue',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      color: Colors.blueGrey.shade600,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Form
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        // Email
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: TextFormField(
                            controller: _emailCtrl,
                            textInputAction: TextInputAction.next,
                            keyboardType: TextInputType.emailAddress,
                            validator:
                                (val) =>
                                    val != null && val.contains('@')
                                        ? null
                                        : 'Enter a valid email',
                            style: TextStyle(
                              color: Colors.blueGrey.shade900,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Email address',
                              labelStyle: TextStyle(
                                color: Colors.blueGrey.shade600,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.email,
                                color: Colors.blueAccent,
                              ),
                              filled: true,
                              fillColor: Colors.blue.shade50,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 18,
                                horizontal: 15,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 19),

                        // Password
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: TextFormField(
                            controller: _passwordCtrl,
                            obscureText: true,
                            validator:
                                (val) =>
                                    val != null && val.length >= 6
                                        ? null
                                        : 'Password too short',
                            style: TextStyle(
                              color: Colors.blueGrey.shade900,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Password',
                              labelStyle: TextStyle(
                                color: Colors.blueGrey.shade600,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(13),
                                borderSide: BorderSide.none,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock,
                                color: Colors.blueAccent,
                              ),
                              filled: true,
                              fillColor: Colors.blue.shade50,
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 18,
                                horizontal: 15,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),

                        // Login Button
                        ctrl.isLoading
                            ? const CircularProgressIndicator(
                              color: Colors.blueAccent,
                            )
                            : SizedBox(
                              width: double.infinity,
                              height: 50,
                              child: ElevatedButton(
                                onPressed: _onLogin,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  elevation: 7,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                ),
                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                        const SizedBox(height: 15),

                        // Sign Up Button
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () {
                              Navigator.pushNamed(context, '/studentSignup');
                            },
                            style: OutlinedButton.styleFrom(
                              side: BorderSide(color: Colors.blueAccent),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            child: const Text(
                              'Sign Up',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.blueAccent,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 22),
                  // "Or login with" text
                  Text(
                    'Or login with',
                    style: GoogleFonts.poppins(
                      color: Colors.blueGrey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Social Buttons in 2x2 grid as per image
                  Row(
                    children: [
                      Expanded(
                        child: _DummySocialButton(
                          icon: Icons.g_mobiledata,
                          label: 'Google',
                          color: Colors.redAccent,
                          onTap: () => _showComingSoon(context, 'Google Login'),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _DummySocialButton(
                          icon: Icons.facebook,
                          label: 'Facebook',
                          color: Colors.blue[700]!,
                          onTap:
                              () => _showComingSoon(context, 'Facebook Login'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 13),
                  Row(
                    children: [
                      Expanded(
                        child: _DummySocialButton(
                          icon: Icons.alternate_email,
                          label: 'Twitter',
                          color: Colors.lightBlue,
                          onTap:
                              () => _showComingSoon(context, 'Twitter Login'),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _DummySocialButton(
                          icon: Icons.business_center,
                          label: 'LinkedIn',
                          color: Colors.blue[800]!,
                          onTap:
                              () => _showComingSoon(context, 'LinkedIn Login'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String serviceName) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('$serviceName coming soon')));
  }
}

class _DummySocialButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _DummySocialButton({
    required this.icon,
    required this.label,
    required this.onTap,
    required this.color,
    Key? key,
  }) : super(key: key);

  @override
  State<_DummySocialButton> createState() => _DummySocialButtonState();
}

class _DummySocialButtonState extends State<_DummySocialButton>
    with SingleTickerProviderStateMixin {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) => setState(() => _scale = 0.96);
  void _onTapUp(TapUpDetails details) => setState(() => _scale = 1.0);
  void _onTapCancel() => setState(() => _scale = 1.0);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: Transform.scale(
        scale: _scale,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          decoration: BoxDecoration(
            color: widget.color.withOpacity(0.13),
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: widget.color.withOpacity(0.24),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(widget.icon, color: widget.color, size: 24),
              const SizedBox(width: 10),
              Text(
                widget.label,
                style: TextStyle(
                  color: widget.color,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
