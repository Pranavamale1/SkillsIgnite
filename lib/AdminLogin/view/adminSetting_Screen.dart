import 'dart:developer';

// import 'package:educourse/view/login_screen.dart';
import 'package:educourse/AdminLogin/view/admin_login_view.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

// Note: AppTheme is defined here for context, assuming the global AppTheme file.
class AppTheme {
  static const primaryColor = Color(0xFF152A4A);
  static const primaryGradient = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
  ]; // Blue/Purple
  static const successGradient = [
    Color(0xFF10B981),
    Color(0xFF06D6A0),
  ]; // Green
  static const warningGradient = [
    Color(0xFFF59E0B),
    Color(0xFFF97316),
  ]; // Orange
  static const infoGradient = [
    Color(0xFF3B82F6),
    Color(0xFF06B6D4),
  ]; // Cyan/Blue
  static const errorGradient = [Color(0xFFEF4444), Color(0xFFF97316)]; // Red
}

class AdminSettingsScreen extends StatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  State<AdminSettingsScreen> createState() => _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends State<AdminSettingsScreen> {
  // Mock settings values
  bool _isMfaEnabled = true;
  double _sessionTimeoutMinutes = 30;
  bool _isAccessibilityMode = false;
  bool _isMaintenanceMode = false;

  // --- Core UI Components (Matching existing app style) ---

  Widget _buildSettingsHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      child: Row(
        children: [
          Icon(icon, color: AppTheme.primaryColor.withOpacity(0.8), size: 28),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingTile({
    required String title,
    required String subtitle,
    required Widget trailingWidget,
    // ignore: unused_element_parameter
    Color color = Colors.white,
    bool isDanger = false,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side:
            isDanger
                ? BorderSide(color: AppTheme.errorGradient.first, width: 1)
                : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color:
                          isDanger
                              ? AppTheme.errorGradient.first
                              : AppTheme.primaryColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            trailingWidget,
          ],
        ),
      ),
    );
  }

  // --- Section Builders based on Requirements ---

  // Security and Integrity Requirements
  Widget _buildSecuritySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSettingsHeader('Security & Access', Icons.security),
        // Robust Authentication and Authorization
        _buildSettingTile(
          title: 'Multi-Factor Authentication (MFA)',
          subtitle:
              'Enforce strong sign-in security for administrative accounts.',
          trailingWidget: Switch(
            value: _isMfaEnabled,
            onChanged: (val) => setState(() => _isMfaEnabled = val),
            activeTrackColor: AppTheme.successGradient.first,
          ),
        ),
        // Session Management Controls (Slider for richer UI experience)
        _buildSettingTile(
          title: 'Session Timeout',
          subtitle:
              'Auto-logout after $_sessionTimeoutMinutes minutes of inactivity.',
          trailingWidget: SizedBox(
            width: 120,
            child: Slider(
              value: _sessionTimeoutMinutes,
              min: 5,
              max: 120,
              divisions: 23,
              label: _sessionTimeoutMinutes.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _sessionTimeoutMinutes = value;
                });
              },
              activeColor: AppTheme.infoGradient.first,
            ),
          ),
        ),
        // Comprehensive Audit Logging (Access Point)
        _buildSettingTile(
          title: 'View Audit Logs',
          subtitle:
              'Review all admin actions, timestamps, and IP addresses (Accountability).',
          trailingWidget: IconButton(
            icon: const Icon(Icons.list_alt, color: AppTheme.primaryColor),
            onPressed:
                () => _showSnackbar('Opening searchable audit log viewer...'),
          ),
        ),
      ],
    );
  }

  // Functional and Usability Requirements
  Widget _buildUsabilitySection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSettingsHeader('Usability & UI/UX', Icons.tune),
        // Accessibility Adherence
        _buildSettingTile(
          title: 'High Contrast Mode',
          subtitle: 'Toggles accessibility mode for compliance awareness.',
          trailingWidget: Switch(
            value: _isAccessibilityMode,
            onChanged: (val) => setState(() => _isAccessibilityMode = val),
            activeTrackColor: AppTheme.primaryGradient.first,
          ),
        ),
        // Mastery of Advanced UI Features (Training/Documentation link)
        _buildSettingTile(
          title: 'Advanced Feature Training',
          subtitle:
              'Link to documentation for complex dashboards and multi-level filtering.',
          trailingWidget: IconButton(
            icon: const Icon(Icons.school, color: AppTheme.primaryColor),
            onPressed:
                () => _showSnackbar('Redirecting to Advanced UI guide...'),
          ),
        ),
        // Responsive Design Management / WYSIWYG Accuracy
        _buildSettingTile(
          title: 'Content Preview & Validation',
          subtitle:
              'Verify content accuracy across desktop, tablet, and mobile (Responsive Design).',
          trailingWidget: ElevatedButton.icon(
            onPressed: () => _showSnackbar('Launching content preview tool...'),
            icon: const Icon(Icons.devices, size: 18),
            label: const Text('Preview'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.infoGradient.first,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  // Technical and Maintenance Requirements
  Widget _buildMaintenanceSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSettingsHeader(
          'System & Maintenance',
          Icons.settings_input_svideo,
        ),
        // System Health Monitoring Access
        _buildSettingTile(
          title: 'Real-time System Health',
          subtitle:
              'Monitor server load, API response times, and performance awareness metrics.',
          trailingWidget: IconButton(
            icon: Icon(
              Icons.monitor_heart,
              color: AppTheme.successGradient.first,
            ),
            onPressed: () => _showSnackbar('Opening rich UI system monitor...'),
          ),
        ),
        // Non-Disruptive Updates/Maintenance
        _buildSettingTile(
          title: 'Production Maintenance Mode',
          subtitle:
              'Isolates the production environment for critical non-disruptive updates.',
          trailingWidget: Switch(
            value: _isMaintenanceMode,
            onChanged: (val) => setState(() => _isMaintenanceMode = val),
            activeTrackColor: AppTheme.errorGradient.first,
          ),
          isDanger: true,
        ),
        // Data Backup and Recovery
        _buildSettingTile(
          title: 'Data Backup & Restore',
          subtitle:
              'Trigger manual backup or initiate a clear data recovery process.',
          trailingWidget: ElevatedButton.icon(
            onPressed:
                () => _showSnackbar('Initiating guided backup process...'),
            icon: const Icon(Icons.backup, size: 18),
            label: const Text('Backup'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.warningGradient.first,
              foregroundColor: Colors.white,
            ),
          ),
        ),
      ],
    );
  }

  void _showSnackbar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Settings'),
        backgroundColor: AppTheme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          children: [
            _buildSecuritySection(),
            const Divider(height: 30, thickness: 8, color: Colors.black12),
            _buildUsabilitySection(),
            const Divider(height: 30, thickness: 8, color: Colors.black12),
            _buildMaintenanceSection(),
            const SizedBox(height: 40),

            // Critical Logout/Sign-out button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ElevatedButton.icon(
                onPressed: () {
                  _showSnackbar('Admin Logged Out Successfully');
                  log("Logout button pressed inside the  setting swction");
                  onLogoutButtonPressed(context);
                },
                icon: const Icon(Icons.logout, color: Colors.white),
                label: const Text(
                  'Secure Log Out',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.errorGradient.first,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void onLogoutButtonPressed(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => AdminLoginView(),
      ), // no parameters
    );
  }
}
