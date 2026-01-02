import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../theme/app_theme.dart';
import '../screens/settings_screen.dart';
import 'dart:math' as math; // Required for sine wave math

// Custom Curve for Shaking Animation
class ShakeCurve extends Curve {
  const ShakeCurve();
  @override
  double transform(double t) {
    if (t == 0 || t == 1) return 0.0;
    // Standard Flutter practice is usually a bounce or elastic effect here
    return math.sin(t * math.pi * 2) * 0.5;
  }
}

class TopAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final bool showSettings;
  final VoidCallback? onSettingsPressed;
  final VoidCallback? onNotificationsPressed;
  final bool showNotificationShake;
  final bool centerTitle;
  // CRITICAL FIX: Add the bottom parameter definition
  final PreferredSizeWidget? bottom;

  const TopAppBar({
    super.key,
    required this.title,
    this.onBackPressed,
    this.actions,
    this.showSettings = false,
    this.onSettingsPressed,
    this.onNotificationsPressed,
    this.showNotificationShake = true,
    this.centerTitle = true,
    this.bottom, required Color backgroundColor, required Color titleColor, required Color iconColor, // CRITICAL FIX: Initialize it here
  });

  @override
  State<TopAppBar> createState() => _TopAppBarState();

  @override
  // FIX: Adjust preferredSize to include the bottom widget's height
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0.0) + 1,
  );
}

class _TopAppBarState extends State<TopAppBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _notificationController;

  @override
  void initState() {
    super.initState();
    _notificationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    if (widget.showNotificationShake) {
      _notificationController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _notificationController.dispose();
    super.dispose();
  }

  void _onProfileTap(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SettingsScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final iconColor = isDarkMode ? AppTheme.darkForeground : Colors.white;
    const Color fixedTitleColor = Colors.white;

    return Container(
      decoration: BoxDecoration(
        gradient: AppTheme.purpleTealGradient.scale(0.8),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 247, 246, 248).withOpacity(0.2),
            blurRadius: 4,
          ),
        ],
      ),
      child: AppBar(
        backgroundColor: Color(0xFF163968),
        elevation: 0,
        centerTitle: widget.centerTitle,

        leading: widget.onBackPressed != null
            ? IconButton(
                icon: Icon(LucideIcons.arrowLeft, color: iconColor),
                onPressed: widget.onBackPressed,
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => _onProfileTap(context),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppTheme.secondaryColor,
                          width: 1.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'TC',
                          style: TextStyle(
                            color: AppTheme.primaryColor,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

        title: Text(
          widget.title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: fixedTitleColor,
          ),
        ),

        actions:
            widget.actions ??
            (widget.showSettings
                ? [
                    // Notification Icon with Safe Animation (Sine wave approximation)
                    AnimatedBuilder(
                      animation: _notificationController,
                      builder: (context, child) {
                        final double shakeAngle =
                            math.sin(
                              _notificationController.value * math.pi * 2,
                            ) *
                            0.08;
                        return Transform.rotate(
                          angle: shakeAngle,
                          child: IconButton(
                            icon: Icon(LucideIcons.bell, color: iconColor),
                            onPressed: widget.onNotificationsPressed,
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: Icon(LucideIcons.settings, color: iconColor),
                      onPressed: widget.onSettingsPressed,
                    ),
                    const SizedBox(width: 8),
                  ]
                : null),

        // FIX: Now uses the parameter passed from the HackathonDetailScreen
        bottom: widget.bottom,
      ),
    );
  }
}
