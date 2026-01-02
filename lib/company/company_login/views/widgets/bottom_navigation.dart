// lib/views/widgets/bottom_navigation.dart (UPDATED - Gradient)

import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_controller.dart';
import '../../theme/app_theme.dart';

class BottomNavigation extends StatelessWidget {
  const BottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Provider.of<AppController>(context);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white , // Apply the same gradient as AppBar
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: BottomNavigationBar(
          currentIndex: appController.currentIndex,
          onTap: (index) => appController.setCurrentIndex(index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: const Color.fromARGB(0, 240, 236, 236), // Important: make transparent
          selectedItemColor: const Color.fromARGB(255, 21, 21, 21), // White text/icon on dark gradient
          unselectedItemColor: const Color.fromARGB(255, 98, 97, 97).withOpacity(0.7),
          selectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.briefcase),
              label: 'Jobs',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.trophy),
              label: 'Hackathons',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.users),
              label: 'Applicants',
            ),
            BottomNavigationBarItem(
              icon: Icon(LucideIcons.dollarSign),
              label: 'Freelancing',
            ),
          ],
        ),
      ),
    );
  }
}
