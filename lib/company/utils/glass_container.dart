import 'dart:ui';
import 'package:flutter/material.dart';

/// Ek reusable glassmorphism container widget.
/// Yeh BackdropFilter ka istemaal karke piche ke content ko blur karta hai.
class GlassContainer extends StatelessWidget {
  final Widget child;
  final double borderRadius;
  final double blur;
  final LinearGradient gradient;
  final BoxBorder? border;

  const GlassContainer({
    super.key,
    required this.child,
    this.borderRadius = 16.0,
    this.blur = 10.0,
    this.border,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    // ClipRRect zaroori hai taaki blur container se bahar na nikle
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        // Yahi asli blur effect hai
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            // Halka sa gradient taaki sheeshe jaisa look aaye
            gradient: gradient,
            // Optional border
            border: border,
          ),
          child: child,
        ),
      ),
    );
  }
}
