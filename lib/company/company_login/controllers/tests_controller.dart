import 'package:flutter/material.dart';
import '../models/test.dart';

class TestsController extends ChangeNotifier {
  final List<Test> _tests = [
    Test(
      id: '1',
      title: 'DSA Assessment 2025',
      difficulty: 'Medium',
      testType: 'DSA',
      duration: 90,
      questions: 20,
      isProctored: true,
      timeline: TestTimeline(
        regStart: DateTime.parse('2025-02-05'),
        regEnd: DateTime.parse('2025-02-20'),
        testStart: DateTime.parse('2025-02-25'),
        testEnd: DateTime.parse('2025-02-25'),
        results: DateTime.parse('2025-03-01'),
      ),
      environment: 'Online IDE',
      languages: ['C++', 'Java', 'Python'],
      hasRestrictions: true,
      instructions: [
        'No external resources allowed',
        'All questions are mandatory',
      ],
      status: TestStatus.active,
      candidates: 85,
      postedDate: DateTime.parse('2025-01-18'),
    ),
  ];

  List<Test> get tests => _tests;

  Test? getTestById(String id) {
    try {
      return _tests.firstWhere((t) => t.id == id);
    } catch (e) {
      return null;
    }
  }

  void addTest(Test test) {
    _tests.add(test);
    notifyListeners();
  }

  void updateTest(Test test) {
    final index = _tests.indexWhere((t) => t.id == test.id);
    if (index != -1) {
      _tests[index] = test;
      notifyListeners();
    }
  }

  void deleteTest(String id) {
    _tests.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}
