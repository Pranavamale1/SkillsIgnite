import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int? maxLines;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;

  const CustomTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.obscureText = false,
    this.keyboardType,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.focusNode,
  });

  @override
  Widget build(BuildContext context) {
    // CRITICAL FIX: Determine colors dynamically based on Theme brightness
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final dynamicTextColor = isDarkMode
        ? AppTheme.darkForeground
        : Colors.black;
    final dynamicMutedColor = isDarkMode
        ? AppTheme.darkForeground.withOpacity(0.6)
        : AppTheme.mutedForeground;

    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      focusNode: focusNode,
      // FIX 1: Ensure input text color adapts to the dark background
      style: TextStyle(fontSize: 16, color: dynamicTextColor),
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon: prefixIcon != null
            ? IconTheme(
                // FIX 2: Icon color must be dynamic/muted for current theme
                data: IconThemeData(color: dynamicMutedColor),
                child: prefixIcon!,
              )
            : null,
        suffixIcon: suffixIcon,
        filled: true,
        // Fill color is already managed by app_theme's InputDecorationTheme
        fillColor: Theme.of(context).inputDecorationTheme.fillColor,

        // FIX 3: Ensure hint/label text colors use dynamic muted color (the actual visibility fix)
        labelStyle: TextStyle(color: dynamicMutedColor),
        hintStyle: TextStyle(color: dynamicMutedColor.withOpacity(0.7)),

        // --- Remaining Decoration Styles (Pulled from Theme) ---
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          // Primary accent color remains the same in both themes
          borderSide: const BorderSide(color: AppTheme.primaryColor, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppTheme.errorColor, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppTheme.errorColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
    );
  }
}
