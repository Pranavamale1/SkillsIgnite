import 'package:educourse/AdminLogin/main.dart';
import 'package:educourse/company/company_login/main.dart';
import 'package:educourse/student_login/view/student_login_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/glass_container.dart';

class LoginSelectionScreen extends StatelessWidget {
  const LoginSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Global Background Gradient (Indigo -> Purple -> Pink)
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF4F46E5), Color(0xFF9333EA), Color(0xFFEC4899)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 40),

                // 3.3: Header Section
                GlassContainer(
                      borderRadius: 16,
                      gradient: LinearGradient(
                        colors: [
                          Colors.white.withOpacity(0.2),
                          Colors.white.withOpacity(0.05),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: Colors.white.withOpacity(0.2),
                        width: 1,
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(12.0),
                        child: Icon(
                          LucideIcons.graduationCap,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    )
                    .animate() // Entry animation
                    .fadeIn(delay: 300.ms, duration: 500.ms)
                    .scale(
                      begin: const Offset(0.5, 0.5),
                      duration: 600.ms,
                      curve: Curves.elasticOut,
                    ),

                const SizedBox(height: 16),

                const Text(
                  "Welcome Back",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.5),

                const SizedBox(height: 8),

                Text(
                  "Select your role to get started",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 16,
                  ),
                ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.5),

                const SizedBox(height: 40),

                // 3.4: Role Cards
                RoleCard(
                      title: "Student",
                      description: "Access courses and learn new skills",
                      icon: LucideIcons.graduationCap,
                      stats: "10K+ Learners",
                      gradient: const [
                        Color(0xFF3B82F6),
                        Color(0xFF2563EB),
                        Color(0xFF06B6D4),
                      ],
                      onTap: () {
                        // TODO: Student flow implement karein (agar hai)

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>  StudentLoginScreen(),
                          ),
                        );
                      },
                    )
                    .animate() // Staggered animation (0.4s delay)
                    .fadeIn(delay: 400.ms, duration: 500.ms)
                    .slideX(
                      begin: -0.5,
                      duration: 600.ms,
                      curve: Curves.easeOut,
                    ),

                const SizedBox(height: 20),

                RoleCard(
                      title: "Company",
                      description: "Find talented professionals",
                      icon: LucideIcons.building2, // Briefcase/Building
                      stats: "500+ Companies",
                      gradient: const [
                        Color(0xFFA855F7),
                        Color(0xFF9333EA),
                        Color(0xFFEC4899),
                      ],
                      onTap: () {
                        // Company Login
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CompanyApp()),
                        );
                      },
                    )
                    .animate() // Staggered animation (0.5s delay)
                    .fadeIn(delay: 500.ms, duration: 500.ms)
                    .slideX(
                      begin: -0.5,
                      duration: 600.ms,
                      curve: Curves.easeOut,
                    ),

                const SizedBox(height: 20),

                RoleCard(
                      title: "Admin",
                      description: "Manage platform and users",
                      icon: LucideIcons.shieldCheck,
                      stats: "Full Access",
                      gradient: const [
                        Color(0xFFF97316),
                        Color(0xFFEF4444),
                        Color(0xFFDC2626),
                      ],
                      onTap: () {
                        // Admin Login
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const AdminApp()),
                        );
                      },
                    )
                    .animate() // Staggered animation (0.6s delay)
                    .fadeIn(delay: 600.ms, duration: 500.ms)
                    .slideX(
                      begin: -0.5,
                      duration: 600.ms,
                      curve: Curves.easeOut,
                    ),

                // 3.9: Bottom Section (Signup)
                const SizedBox(height: 32),
                const Text(
                  "New here?",
                  style: TextStyle(color: Colors.white38, fontSize: 12),
                ).animate().fadeIn(delay: 900.ms),
                TextButton(
                  onPressed: () {
                    // TODO: Signup flow
                  },
                  child: const Text(
                    "Ignite Your Skillset",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ).animate().fadeIn(delay: 900.ms),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Har card ke UI ke liye ek alag widget
class RoleCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final String stats;
  final List<Color> gradient;
  final VoidCallback onTap;

  const RoleCard({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.stats,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradient,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 2),
          ),
          child: Row(
            children: [
              // 3.6: Icon Container
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.95),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: gradient[1],
                  size: 28,
                ), // Icon color gradient se match karta hai
              ),
              const SizedBox(width: 16),
              // 3.7: Text Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 8),
                    // 3.7: Stats Badge
                    Row(
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: const BoxDecoration(
                            color: Color(0xFF4ADE80), // Green dot
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          stats,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.7),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // 3.8: Arrow Icon
              const Icon(
                LucideIcons.chevronRight,
                color: Colors.white,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
