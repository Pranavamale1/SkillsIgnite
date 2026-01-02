import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../utils/glass_container.dart'; // Humara custom glass widget
import 'walkthrough_screen.dart'; // WalkthroughScreen ko direct import karein

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  void _navigateToNextScreen() async {
    // Wait for 4.5 seconds
    await Future.delayed(const Duration(milliseconds: 6500));

    if (mounted) {
      // NAYA CODE (Smooth Fade Transition)
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          // Yeh hai nayi screen jo humein dikhani hai
          pageBuilder: (context, animation, secondaryAnimation) {
            return const WalkthroughScreen();
          },

          // 1. DURATION BADHA DI - Ab yeh slow hoga
          transitionDuration: const Duration(
            milliseconds: 2500,
          ), // Pehle 600 tha
          // Yeh hai animation
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            // 2. SMOOTH CURVE ADD KIYA
            var curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeInOut, // Isse fade smooth hoga
            );

            // 1. Nayi screen (Walkthrough) fade IN hogi
            var fadeInTransition = FadeTransition(
              // Ab 'animation' ki jagah 'curvedAnimation' use karenge
              opacity: Tween<double>(
                begin: 0.0,
                end: 1.0,
              ).animate(curvedAnimation),
              child: child, // 'child' matlab WalkthroughScreen
            );

            return fadeInTransition;
          },
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Splash screen ka static gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFF97316), // Orange
              Color(0xFFEF4444), // Red
              Color(0xFFEC4899), // Pink
            ],
          ),
        ),
        child: Stack(
          children: [
            // Background Animated Particles (Dummy)
            Positioned(
              top: 80,
              right: 40,
              child:
                  Container(
                        width: 256,
                        height: 256,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(
                            0xFFFACC15,
                          ).withOpacity(0.3), // Yellow
                        ),
                      )
                      .animate(
                        onPlay: (controller) => controller.loop(reverse: true),
                      )
                      .scale(
                        duration: 4.seconds, // <-- THEEK KIYA
                        begin: const Offset(1, 1),
                        end: const Offset(1.5, 1.5),
                      ),
            ),
            Positioned(
              bottom: 80,
              left: 40,
              child:
                  Container(
                        width: 320,
                        height: 320,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(
                            0xFFFED7AA,
                          ).withOpacity(0.2), // Orange
                        ),
                      )
                      .animate(
                        onPlay: (controller) => controller.loop(reverse: true),
                      )
                      .scale(
                        duration: 5.seconds, // <-- THEEK KIYA
                        begin: const Offset(1.2, 1.2),
                        end: const Offset(1, 1),
                      ),
            ),

            // Main Logo Container
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GlassContainer(
                        borderRadius: 32,
                        blur: 10,
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.3),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                          width: 2,
                        ),
                        child: SizedBox(
                          width: 160,
                          height: 160,
                          child: Center(
                            // Center widget (jo humne add kiya tha)
                            child:
                                const Icon(
                                      LucideIcons.zap, // Flash icon
                                      size: 96,
                                      color: Color(0xFFFEF9C3), // Yellow-white
                                    )
                                    // ANIMATION 1: Loop for floating/rotating
                                    .animate(
                                      onPlay: (controller) =>
                                          controller.loop(reverse: true),
                                    )
                                    .move(
                                      duration: 2.seconds, // <-- THEEK KIYA
                                      begin: const Offset(0, 0),
                                      end: const Offset(0, -8),
                                    )
                                    .rotate(
                                      duration: 2.seconds, // <-- THEEK KIYA
                                      begin: 0,
                                      end: 0.05, // 5 degrees
                                    )
                                    // ANIMATION 2: One-time shine effect (aapki request)
                                    .animate(
                                      delay: 1.7.seconds,
                                    ) // Entry animation ke baad
                                    .shimmer(
                                      duration: 1.5.seconds,
                                      color: Colors.white, // Strong white shine
                                      angle:
                                          20 *
                                          (3.14159 / 180), // Diagonal angle
                                      size: 0.3, // Chhota size (tip ke liye)
                                    ),
                          ),
                        ),
                      )
                      .animate()
                      .scale(
                        duration: 1.2.seconds, // <-- THEEK KIYA
                        curve: Curves.elasticOut,
                        begin: const Offset(0, 0),
                        end: const Offset(1, 1),
                      )
                      .rotate(
                        duration: 1.2.seconds, // <-- THEEK KIYA
                        curve: Curves.elasticOut,
                        begin: -0.5 * 3.14159, // -180 degrees in radians
                        end: 0,
                      ),
                  // <-- SHIMMER EFFECT YAHAN SE HATA DIYA HAI
                  const SizedBox(height: 40),

                  // App Name Text
                  Column(
                    children: [
                      Text(
                            'SkillsIgnite',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.white.withOpacity(0),
                              letterSpacing: 0.5,
                            ),
                          )
                          .animate()
                          .fadeIn(
                            delay: 1.0.seconds,
                            duration: 0.8.seconds,
                          ) // <-- THEEK KIYA
                          .moveY(
                            delay: 0.8.seconds,
                            begin: 20,
                            end: 0,
                          ) // <-- THEEK KIYA
                          .then()
                          .custom(
                            duration: 0.8.seconds, // <-- THEEK KIYA
                            builder: (context, value, child) {
                              return Text(
                                'SkillsIgnite',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing:
                                      (0.5 * (1 - value) + 0.1 * value),
                                ),
                              );
                            },
                          ),
                      Container(
                            width: 128,
                            height: 2,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.white.withOpacity(0),
                                  Colors.white.withOpacity(1),
                                  Colors.white.withOpacity(0),
                                ],
                              ),
                            ),
                          )
                          .animate(delay: 1.3.seconds) // <-- THEEK KIYA
                          .scaleX(
                            duration: 0.6.seconds,
                            begin: 0,
                            end: 1,
                          ), // <-- THEEK KIYA
                      const SizedBox(height: 10),
                      Text(
                            'Ignite Your Potential',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          )
                          .animate(delay: 1.5.seconds)
                          .fadeIn(duration: 0.8.seconds), // <-- THEEK KIYA
                    ],
                  ),
                ],
              ),
            ),

            // Loading Indicator Dots
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 64.0),
                child:
                    Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(3, (index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                              ),
                              child:
                                  Container(
                                        width: 10,
                                        height: 10,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.white.withOpacity(
                                                0.3,
                                              ),
                                              blurRadius: 5,
                                            ),
                                          ],
                                        ),
                                      )
                                      .animate(
                                        delay: (1.8 + index * 0.15)
                                            .seconds, // <-- THEEK KIYA
                                        onPlay: (controller) =>
                                            controller.loop(reverse: true),
                                      )
                                      .scale(
                                        duration: 1.2.seconds,
                                        begin: const Offset(1, 1),
                                        end: const Offset(1.8, 1.8),
                                      ) // <-- THEEK KIYA
                                      .fade(
                                        duration: 1.2.seconds,
                                        begin: 0.4,
                                        end: 1.0,
                                      ), // <-- THEEK KIYA
                            );
                          }),
                        )
                        .animate(delay: 1.8.seconds)
                        .fadeIn(duration: 0.5.seconds), // <-- THEEK KIYA
              ),
            ),
          ],
        ),
      ),
    );
  }
}
