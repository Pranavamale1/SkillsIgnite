import 'package:educourse/student_login/view/job_preperation/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:shimmer/shimmer.dart';
// import 'package:shimmer/shimmer.dart';

// -------------------------------------------------------------------
// 1. Core Card (A reusable base card widget)
// -------------------------------------------------------------------
class CustomCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final double elevation;
  final BorderRadius borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;

  const CustomCard({
    super.key,
    required this.child,
    this.padding = kContentPadding, // Using kContentPadding from constants.dart
    this.elevation = kCardElevation, // Using kCardElevation from constants.dart
    this.borderRadius = kBorderRadius, // Using kBorderRadius from constants.dart
    this.backgroundColor,
    this.border,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: backgroundColor ?? kPrimaryColor, // Default to kPrimaryColor (usually white)
      elevation: elevation,
      shape: RoundedRectangleBorder(
        borderRadius: borderRadius,
        //side: border ?? BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias, // Ensures content respects border radius
      child: Padding(
        padding: padding,
        child: child,
      ),
    );
  }
}

// -------------------------------------------------------------------
// 2. Feature Card (Used on the main PlacementPrepHubPage)
// -------------------------------------------------------------------
class CustomFeatureCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final String buttonText;
  final VoidCallback? onTap;
  final bool loading;

  const CustomFeatureCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.iconColor = kAccentColor, // Default to kAccentColor
    required this.buttonText,
    this.onTap,
    this.loading = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: kCardElevation,
      shape: RoundedRectangleBorder(
        borderRadius: kBorderRadius,
        side: BorderSide(color: iconColor.withOpacity(0.2), width: 1.5), // Subtle accent border
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell( // Added InkWell for tap effect
        onTap: loading ? null : onTap,
        borderRadius: kBorderRadius,
        child: Padding(
          padding: kContentPadding,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // Icon with a light background glow and animation
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, size: 36, color: iconColor)
                       .animate(onPlay: (controller) => controller.repeat(reverse: true))
                       .scale(duration: 1200.ms, begin: const Offset(1.0, 1.0), end: const Offset(1.1, 1.1))
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title, style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(subtitle, style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: kMutedTextColor)),
                      ],
                    ),
                  ),
                ],
              ),
              const Divider(height: 30),
              // Gradient Button
              SizedBox(
                width: double.infinity,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: kPrimaryGradient, // Assumed from constants.dart
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [ // Added a subtle shadow to the button
                      BoxShadow(
                        color: kAccentColor.withOpacity(0.3), // Assumed kAccentColor from constants.dart
                        blurRadius: 8,
                        offset: const Offset(0, 4)
                      )
                    ]
                  ),
                  child: ElevatedButton.icon(
                    onPressed: loading ? null : onTap,
                    // Make background transparent for gradient to show
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      foregroundColor: kPrimaryColor, // Text/icon color on the gradient
                      elevation: 0, // No shadow from the button itself, only from DecoratedBox
                      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: loading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: kPrimaryColor))
                        : const Icon(Icons.arrow_forward_ios_rounded, color: kPrimaryColor, size: 18),
                    label: Text(buttonText),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------
// 3. Shimmer Loading Card (For loading states)
// -------------------------------------------------------------------
class ShimmerLoadingCard extends StatelessWidget {
  const ShimmerLoadingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: kPrimaryColor, // Use kPrimaryColor (white) as base
      highlightColor: kCardBackground, // Use kCardBackground (light gray) as highlight
      period: const Duration(milliseconds: 1500), // Slower shimmer for a better effect
      child: CustomCard(
        // The shimmer applies to the child's color property
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 20, width: double.infinity, color: Colors.white), // Shimmer effect targets color
            const SizedBox(height: 10),
            Container(height: 12, width: 200, color: Colors.white),
            const Divider(height: 30),
            Container(height: 50, width: double.infinity, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12))),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------
// 4. Tip Card (For displaying AI improvement tips) - ADDED
// -------------------------------------------------------------------
class TipCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  const TipCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      // Use CustomCard for consistency, with specific styling
      child: CustomCard(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        backgroundColor: kCardBackground, // Lighter background for tips
        border: Border.all(color: kMutedTextColor.withOpacity(0.1)), // Subtle border
        elevation: 0, // No elevation for tips, flatter look
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 15),
            Expanded(child: Text(title, style: Theme.of(context).textTheme.bodyMedium)),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------
// 5. Circular Progress Indicator Widget (For readiness score) - ADDED
// -------------------------------------------------------------------
class CircularProgressIndicatorWidget extends StatelessWidget {
  final double readiness;
  final String label;
  const CircularProgressIndicatorWidget({
    super.key,
    required this.readiness,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 140,
          width: 140,
          child: CircularProgressIndicator(
            value: readiness,
            strokeWidth: 12,
            backgroundColor: kMutedTextColor.withOpacity(0.1), // Assumed from constants.dart
            valueColor: const AlwaysStoppedAnimation<Color>(kAccentColor), // Assumed kAccentColor from constants.dart
            strokeCap: StrokeCap.round, // Makes the ends rounded, a nice visual touch
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}