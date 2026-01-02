// lib/views/screens/company_profile_edit_screen.dart

import 'package:flutter/material.dart';
import '../widgets/top_app_bar.dart';

class CompanyProfileEditScreen extends StatelessWidget {
  const CompanyProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBar(
        centerTitle: true,
        title: 'Edit Profile',
        onBackPressed: () => Navigator.pop(context), backgroundColor: const Color.fromARGB(255, 21, 58, 105), titleColor: Colors.white, iconColor: Colors.white,
      ),
      body: const Center(child: Text('Company Profile Editor Placeholder')),
    );
  }
}
