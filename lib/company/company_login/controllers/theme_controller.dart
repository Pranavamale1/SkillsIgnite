// lib/controllers/theme_controller.dart

import 'package:flutter/material.dart';

class ThemeController extends ChangeNotifier {
  // False means Light Mode (Default), true means Dark Mode
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  void toggleTheme(bool value) {
    _isDarkMode = value;
    notifyListeners();
  }
}
