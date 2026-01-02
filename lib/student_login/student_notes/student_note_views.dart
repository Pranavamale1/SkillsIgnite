// lib/student_note_views.dart
// ignore_for_file: unnecessary_to_list_in_spreads

import 'package:educourse/AdminLogin/view/dashboard_overview_content_screen.dart'
    as Apptheme;
import 'package:educourse/student_login/student_notes/services/notes_firebase_service.dart';
import 'package:educourse/student_login/student_notes/video_lecture_screen.dart';
// import 'package:educourse/student_login/services/notes_firebase_service.dart';
// import 'package:educourse/student_login/view/video_lecture_screen.dart';
import 'package:flutter/material.dart';
import 'package:open_file/open_file.dart';
import 'database_helper.dart';

import 'test_screen.dart'; // <-- Aapki Test Screen file
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io'; // <-- Download ke liye
import 'package:dio/dio.dart'; // <-- Download ke liye
import 'package:path_provider/path_provider.dart'; // <-- Download ke liye
import 'package:flutter_pdfview/flutter_pdfview.dart'; // <-- PDF view ke liye

import 'package:youtube_player_flutter/youtube_player_flutter.dart'; // <-- YOUTUBE PLAYER

// Categories View
class CategoriesView extends StatefulWidget {
  final String searchQuery;

  const CategoriesView({Key? key, required this.searchQuery}) : super(key: key);

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  String? selectedYear;
  String? selectedBranch;
  String? selectedSemester;
  bool showNotes = false;
  String selectedCategory = 'all';

  // Service instances
  final FirebaseService _firebaseService = FirebaseService();
  late DatabaseHelper _dbHelper;

  // Futures for loading profile setup from Sqflite
  Future<List<Map<String, dynamic>>>? _yearsFuture;
  Future<List<Map<String, dynamic>>>? _branchesFuture;
  Future<List<Map<String, dynamic>>>? _semestersFuture;

  bool _notesSynced = false; // Log spam rokne ke liye

  @override
  void initState() {
    super.initState();
    _dbHelper = DatabaseHelper.instance;
    _yearsFuture = _dbHelper.getYears();
    _branchesFuture = _dbHelper.getBranches();
    _semestersFuture = _dbHelper.getSemesters();
  }

  @override
  Widget build(BuildContext context) {
    if (showNotes) {
      // Jab showNotes true hai, to _buildNotesView call hoga
      return _buildNotesView();
    }

    // Profile setup progress
    final progress =
        ((selectedYear != null ? 33.33 : 0) +
            (selectedBranch != null ? 33.33 : 0) +
            (selectedSemester != null ? 33.34 : 0)) /
        100;

    // Profile Setup View (using FutureBuilders)
    return SingleChildScrollView(
      child: Column(
        children: [
          // Profile Header
          Container(
            color: Colors.transparent,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: Colors.black.withOpacity(1),
                          width: 2,
                        ),
                      ),
                      child: const Icon(
                        Icons.person,
                        color: Colors.black,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Complete Your Profile',
                          style: TextStyle(color: Colors.black, fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Get personalized materials',
                          style: TextStyle(color: Colors.black, fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),

                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.black.withOpacity(0.2),
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.black,
                    ),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    selectedYear != null &&
                            selectedBranch != null &&
                            selectedSemester != null
                        ? '✓ Profile Complete!'
                        : '${[selectedYear, selectedBranch, selectedSemester].where((e) => e != null).length}/3 completed',
                    style: const TextStyle(color: Colors.white70, fontSize: 10),
                  ),
                ),
              ],
            ),
          ),

          // Select Year (from Sqflite)
          if (_yearsFuture == null)
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _yearsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No years found in database.'),
                  );
                }

                final years = snapshot.data!;

                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color:
                                  selectedYear != null
                                      ? const Color(0xFF10B981)
                                      : const Color(0xFFE2E8F0),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child:
                                  selectedYear != null
                                      ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 14,
                                      )
                                      : const Text(
                                        '1',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF475569),
                                        ),
                                      ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Select Your Year',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF1E293B),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.5,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                            ),
                        itemCount: years.length,
                        itemBuilder: (context, index) {
                          final year = years[index];
                          final isSelected = selectedYear == year['id'];
                          final cardColor = Color(year['color'] as int);

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedYear = year['id'] as String;
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color:
                                      isSelected
                                          ? cardColor
                                          : const Color(0xFFE2E8F0),
                                  width: isSelected ? 2.5 : 2,
                                ),
                                boxShadow: [
                                  if (isSelected)
                                    BoxShadow(
                                      color: cardColor.withOpacity(0.3),
                                      spreadRadius: 2,
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    )
                                  else
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.06),
                                      spreadRadius: 1,
                                      blurRadius: 5,
                                      offset: const Offset(0, 2),
                                    ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.all(12.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        // Icon Container
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                cardColor,
                                                cardColor.withOpacity(0.7),
                                              ],
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              year['emoji'] as String,
                                              style: const TextStyle(
                                                fontSize: 24,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const Spacer(),
                                        // Label Text
                                        Text(
                                          year['label'] as String,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF1E293B),
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                      ],
                                    ),
                                  ),
                                  // Checkmark
                                  if (isSelected)
                                    Positioned(
                                      top: 8,
                                      right: 8,
                                      child: Container(
                                        width: 22,
                                        height: 22,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF10B981),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 14,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                );
              },
            ),

          // Select Branch (from Sqflite)
          if (selectedYear != null)
            if (_branchesFuture == null)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              FutureBuilder<List<Map<String, dynamic>>>(
                future: _branchesFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('No branches found in database.'),
                    );
                  }

                  final branches = snapshot.data!;

                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color:
                                    selectedBranch != null
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFFE2E8F0),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child:
                                    selectedBranch != null
                                        ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 14,
                                        )
                                        : const Text(
                                          '2',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Select Your Branch',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                childAspectRatio: 1.5,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                              ),
                          itemCount: branches.length,
                          itemBuilder: (context, index) {
                            final branch = branches[index];
                            final isSelected = selectedBranch == branch['id'];
                            final cardColor = Color(branch['color'] as int);

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedBranch = branch['id'] as String;
                                });
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color:
                                        isSelected
                                            ? const Color(
                                              0xFF6366F1,
                                            ) // Branch ka selected color
                                            : const Color(0xFFE2E8F0),
                                    width: isSelected ? 2.5 : 2,
                                  ),
                                  boxShadow: [
                                    if (isSelected)
                                      BoxShadow(
                                        color: const Color(
                                          0xFF6366F1,
                                        ).withOpacity(0.3), // Purple-ish shadow
                                        spreadRadius: 2,
                                        blurRadius: 10,
                                        offset: const Offset(0, 4),
                                      )
                                    else
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.06),
                                        spreadRadius: 1,
                                        blurRadius: 5,
                                        offset: const Offset(0, 2),
                                      ),
                                  ],
                                ),
                                child: Stack(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            height: 12,
                                          ), // Checkmark ke liye space
                                          Container(
                                            width: 48,
                                            height: 48,
                                            decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                colors: [
                                                  cardColor,
                                                  cardColor.withOpacity(0.7),
                                                ],
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Center(
                                              child: Text(
                                                branch['emoji'] as String,
                                                style: const TextStyle(
                                                  fontSize: 24,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            branch['short'] as String,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Color(0xFF1E293B),
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                        ],
                                      ),
                                    ),
                                    // Checkmark
                                    if (isSelected)
                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: Container(
                                          width: 22,
                                          height: 22,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF10B981),
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.check,
                                            color: Colors.white,
                                            size: 14,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),

          // Select Semester (from Sqflite)
          if (selectedYear != null && selectedBranch != null)
            if (_semestersFuture == null)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Center(child: CircularProgressIndicator()),
              )
            else
              FutureBuilder<List<Map<String, dynamic>>>(
                future: _semestersFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Text('No semesters found in database.'),
                    );
                  }
                  final semesters = snapshot.data!;
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 28,
                              height: 28,
                              decoration: BoxDecoration(
                                color:
                                    selectedSemester != null
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFFE2E8F0),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child:
                                    selectedSemester != null
                                        ? const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 14,
                                        )
                                        : const Text(
                                          '3',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'Select Semester',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF1E293B),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        ...semesters.map((sem) {
                          final isSelected = selectedSemester == sem['id'];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedSemester = sem['id'] as String;
                                });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color:
                                        isSelected
                                            ? const Color(0xFF6366F1)
                                            : const Color(0xFFE2E8F0),
                                    width: 2,
                                  ),
                                  boxShadow: [
                                    // Shadow yahan bhi
                                    BoxShadow(
                                      color:
                                          isSelected
                                              ? const Color(
                                                0xFF6366F1,
                                              ).withOpacity(0.25)
                                              : Colors.black.withOpacity(0.06),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Container(
                                          width: 36,
                                          height: 36,
                                          decoration: BoxDecoration(
                                            color: Color(sem['color'] as int),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.calendar_today,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Text(
                                          sem['label'] as String,
                                          style: const TextStyle(
                                            fontSize: 14,
                                            color: Color(0xFF1E293B),
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (isSelected)
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF10B981),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          color: Colors.white,
                                          size: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ],
                    ),
                  );
                },
              ),

          // Continue Button
          if (selectedYear != null &&
              selectedBranch != null &&
              selectedSemester != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    showNotes = true;
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 8,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text('Continue to Notes', style: TextStyle(fontSize: 14)),
                    SizedBox(width: 8),
                    Icon(Icons.chevron_right, size: 16),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ### NOTES VIEW (Firebase + Sqflite + iconKey) ###
  Widget _buildNotesView() {
    return Column(
      children: [
        // Notes Header
        Container(
          color: const Color(0xFF001f3f),
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    showNotes = false;
                    _notesSynced = false; // Sync flag ko reset karein
                  });
                },
                child: Row(
                  children: const [
                    Icon(Icons.chevron_left, color: Colors.white, size: 16),
                    SizedBox(width: 8),
                    Text(
                      'Back to Profile',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Notes',
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      Text(
                        '$selectedBranch • ${selectedSemester?.replaceAll('sem', '') ?? ''}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const Text('📚', style: TextStyle(fontSize: 36)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            '0', // Placeholder
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Total Notes',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            '0', // Placeholder
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Bookmarked',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.2),
                        ),
                      ),
                      child: Column(
                        children: const [
                          Text(
                            '0.0', // Placeholder
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Avg Rating',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        // Notes Content (DATABASE DRIVEN)
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _firebaseService.getNotesStream(),
            builder: (context, firebaseSnapshot) {
              if (firebaseSnapshot.hasData) {
                final notes = firebaseSnapshot.data!.docs;

                if (notes.isNotEmpty && !_notesSynced) {
                  _dbHelper.syncNotes(notes);
                  _notesSynced = true;
                }

                if (notes.isEmpty) {
                  return const Center(
                    child: Text('Aapke paas abhi koi notes nahi hain.'),
                  );
                }

                return _buildNotesList(notes);
              }

              if (firebaseSnapshot.hasError) {
                return _buildOfflineNotesList();
              }

              return _buildOfflineNotesList();
            },
          ),
        ),
      ],
    );
  }

  // Helper Widget: Local SQFLite se data load karne ke liye
  Widget _buildOfflineNotesList() {
    return FutureBuilder<List<Map<String, dynamic>>>(
      future: _dbHelper.getLocalNotes(),
      builder: (context, sqfliteSnapshot) {
        if (sqfliteSnapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!sqfliteSnapshot.hasData || sqfliteSnapshot.data!.isEmpty) {
          return const Center(
            child: Text(
              'Offline hain. Local database mein koi notes nahi mile.',
            ),
          );
        }

        final notes = sqfliteSnapshot.data!;
        return _buildNotesListFromMaps(notes);
      },
    );
  }

  // Helper Widget: Firebase data se list banane ke liye
  Widget _buildNotesList(List<QueryDocumentSnapshot> notes) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final noteData = notes[index].data() as Map<String, dynamic>;

        bool isBookmarkedFB = false; // Default
        if (noteData['isBookmarked'] is bool) {
          isBookmarkedFB = noteData['isBookmarked'];
        } else if (noteData['isBookmarked'] is String) {
          isBookmarkedFB = noteData['isBookmarked'].toLowerCase() == 'true';
        }

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: _buildNoteCard(
            noteData['title'] ?? 'No Title',
            noteData['subject'] ?? 'No Subject',
            noteData['iconKey'], // <-- EMOJI KI JAGAH ICONKEY
            noteData['color'] as int? ?? 0xFF3B82F6,
            noteData['pages']?.toString() ?? 'N/A',
            noteData['size'] ?? 'N/A',
            (noteData['rating'] as num?)?.toDouble() ?? 0.0,
            isBookmarkedFB,
            noteData['pdfUrl'],
          ),
        );
      },
    );
  }

  // Helper Widget: SQFlite data se list banane ke liye
  Widget _buildNotesListFromMaps(List<Map<String, dynamic>> notes) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final noteData = notes[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: _buildNoteCard(
            noteData['title'] ?? 'No Title',
            noteData['subject'] ?? 'No Subject',
            noteData['iconKey'], // <-- EMOJI KI JAGAH ICONKEY
            noteData['color'] as int? ?? 0xFF3B82F6,
            noteData['pages']?.toString() ?? 'N/A',
            noteData['size'] ?? 'N/A',
            (noteData['rating'] as num?)?.toDouble() ?? 0.0,
            noteData['isBookmarked'] == 1,
            noteData['pdfUrl'],
          ),
        );
      },
    );
  }

  // _buildNoteCard (Download logic aur ICONKEY ke saath updated)
  Widget _buildNoteCard(
    String title,
    String subject,
    String? iconKey, // <-- EMOJI KI JAGAH ICONKEY
    int color,
    String pages,
    String size,
    double rating,
    bool isBookmarked,
    String? pdfUrl,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(color).withOpacity(0.1), Colors.white],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Color(color).withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                padding: const EdgeInsets.all(8), // Icon ke liye padding
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(color), Color(color).withOpacity(0.7)],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                  // ### YAHAN CHANGE HAI ###
                  child:
                      iconKey != null && iconKey.isNotEmpty
                          ? Image.asset(
                            'assets/logos/$iconKey.png',
                            errorBuilder:
                                (context, error, stackTrace) => const Icon(
                                  Icons.description,
                                  size: 28,
                                  color: Colors.white,
                                ), // Fallback
                          )
                          : const Icon(
                            Icons.description,
                            size: 28,
                            color: Colors.white,
                          ), // Default
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subject,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                isBookmarked ? Icons.star : Icons.star_border,
                color:
                    isBookmarked
                        ? const Color(0xFFF59E0B)
                        : const Color(0xFF94A3B8),
                size: 20,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                pages,
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
              const Text(' • ', style: TextStyle(color: Color(0xFF64748B))),
              Text(
                size,
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
              const Text(' • ', style: TextStyle(color: Color(0xFF64748B))),
              const Icon(Icons.star, color: Color(0xFFF59E0B), size: 12),
              Text(
                ' $rating',
                style: const TextStyle(fontSize: 12, color: Color(0xFF64748B)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              if (pdfUrl != null && pdfUrl.isNotEmpty) {
                _downloadAndOpenFile(pdfUrl, title); // <-- NAYA FUNCTION
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Is note ke liye koi file available nahi hai.',
                    ),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(color),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              minimumSize: const Size(double.infinity, 36),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.download, size: 14),
                SizedBox(width: 6),
                Text('Download', style: TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // NAYA DOWNLOAD FUNCTION (open_file_plus ke saath)
  Future<void> _downloadAndOpenFile(String url, String title) async {
    final dir = await getTemporaryDirectory();
    String fileName = title
        .replaceAll(RegExp(r'[^\w\s]+'), '')
        .replaceAll(' ', '_');
    final savePath = "${dir.path}/$fileName.pdf";

    try {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Downloading "$title"...')));
      }

      await Dio().download(url, savePath);

      final result = await OpenFile.open(savePath);

      if (result.type != ResultType.done) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('PDF viewer nahi mila: ${result.message}')),
          );
        }
      }
    } catch (e) {
      print(e);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Download fail ho gaya.')));
      }
    }
  }
}

// Subjects View (Local assets ke saath updated)
class SubjectsView extends StatefulWidget {
  final String searchQuery;

  const SubjectsView({Key? key, required this.searchQuery}) : super(key: key);

  @override
  State<SubjectsView> createState() => _SubjectsViewState();
}

class _SubjectsViewState extends State<SubjectsView> {
  String? selectedTopic;

  // ### MOCK DATA UPDATE (Aapke naye OS URLs ke saath) ###
  final subjects = const [
    {
      'id': 'java',
      'name': 'Java Programming',
      'iconKey': 'java',
      'totalTopics': 12,
      'completedTopics': 8,
      'timeSpent': '14.5h',
      'nextTopic': 'Object Oriented Programming',
      'color': 0xFF3B82F6,
      'difficulty': 'Medium',
      'videoId': 'TLDcrsT-uZs', // Pehla video
      'lectures': [
        // Poori playlist
        {'id': 'TLDcrsT-uZs', 'title': '1. Java Constructors Explained'},
        {
          'id': 'A_V_y_t_vYg',
          'title': '2. What is Object Oriented Programming?',
        },
        {
          'id': 'SO_b-4-aN-U',
          'title': '3. Java Data Types (Primitive & Non-Primitive)',
        },
        {'id': 'eIrMbAQSU34', 'title': '4. Variables & Keywords in 60 Seconds'},
      ],
    },
    {
      'id': 'dsa',
      'name': 'Data Structures',
      'iconKey': 'dsa',
      'totalTopics': 15,
      'completedTopics': 12,
      'timeSpent': '22.3h',
      'nextTopic': 'Graph Algorithms',
      'color': 0xFF10B981,
      'difficulty': 'Hard',
      'videoId': 'Qmt0QwzHflE', // Dummy ID
      'lectures': [
        {'id': 'Qmt0QwzHflE', 'title': '1. Intro to Data Structures'},
        {'id': 'U-s1b2o1sHw', 'title': '2. Arrays and Lists (Dummy)'},
      ],
    },
    {
      'id': 'dbms',
      'name': 'Database Management',
      'iconKey': 'dbms',
      'totalTopics': 10,
      'completedTopics': 5,
      'timeSpent': '8.7h',
      'nextTopic': 'Normalization',
      'color': 0xFF8B5CF6,
      'difficulty': 'Medium',
      'videoId': null,
      'lectures': [],
    },
    {
      'id': 'os',
      'name': 'Operating Systems',
      'iconKey': 'os',
      'totalTopics': 11,
      'completedTopics': 9,
      'timeSpent': '16.2h',
      'nextTopic': 'Memory Management',
      'color': 0xFFF97316,
      'difficulty': 'Hard',
      'videoId': 'S3Z1jb2Vv7s', // <-- AAPKA NAYA PEHLA VIDEO
      'lectures': [
        {'id': 'S3Z1jb2Vv7s', 'title': '1. What is Operating System?'},
        {'id': '48aYCIQGsXM', 'title': '2. Types of Operating Systems'},
        {'id': '2XMw0a6GTbw', 'title': '3. OS Services'},
      ],
    },
  ];

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return const Color(0xFF10B981);
      case 'Medium':
        return const Color(0xFFF59E0B);
      case 'Hard':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalTopics = subjects.fold<int>(
      0,
      (sum, s) => sum + (s['totalTopics'] as int? ?? 0),
    );
    final totalCompleted = subjects.fold<int>(
      0,
      (sum, s) => sum + (s['completedTopics'] as int? ?? 0),
    );
    final overallProgress =
        (totalTopics > 0 ? ((totalCompleted / totalTopics) * 100).round() : 0);

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          Container(
            color: Colors.transparent,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.book, color: Colors.black, size: 20),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'My Subjects',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              'Track your learning progress',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Text('📚', style: TextStyle(fontSize: 36)),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  // ### YE RAHA AAPKA UPDATED CONTAINER ###
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white, // <-- CHANGED
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFFE2E8F0),
                    ), // <-- CHANGED
                    boxShadow: [
                      // <-- ADDED SHADOW
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                // <-- UPDATED ICON BG
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFEEF2FF,
                                  ), // Light blue bg
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  // <-- UPDATED ICON COLOR
                                  Icons.track_changes,
                                  color: Color(0xFF6366F1), // Darker blue icon
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    // <-- UPDATED TEXT COLOR
                                    'Overall Progress',
                                    style: TextStyle(
                                      color: Color(0xFF64748B), // Dark grey
                                      fontSize: 10,
                                    ),
                                  ),
                                  Text(
                                    // <-- UPDATED TEXT COLOR
                                    '$overallProgress%',
                                    style: const TextStyle(
                                      color: Color(0xFF1E293B), // Dark
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                // <-- UPDATED TEXT COLOR
                                'Completed',
                                style: TextStyle(
                                  color: Color(0xFF64748B), // Dark grey
                                  fontSize: 10,
                                ),
                              ),
                              Text(
                                // <-- UPDATED TEXT COLOR
                                '$totalCompleted/$totalTopics',
                                style: const TextStyle(
                                  color: Color(0xFF1E293B), // Dark
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LinearProgressIndicator(
                          value:
                              totalTopics > 0
                                  ? (totalCompleted / totalTopics)
                                  : 0,
                          backgroundColor: const Color(
                            0xFFE2E8F0,
                          ), // <-- CHANGED
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFF10B981),
                          ),
                          minHeight: 8,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Weekly Stats
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.trending_up, size: 16, color: Color(0xFF1E293B)),
                    SizedBox(width: 8),
                    Text(
                      "This Week's Activity",
                      style: TextStyle(fontSize: 14, color: Color(0xFF1E293B)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFF1F5F9)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.access_time,
                              size: 16,
                              color: Color(0xFF3B82F6),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '12.5h',
                              style: TextStyle(
                                color: Color(0xFF3B82F6),
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Study Hours',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFDCFCE7),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFF1F5F9)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.check_circle,
                              size: 16,
                              color: Color(0xFF10B981),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '8',
                              style: TextStyle(
                                color: Color(0xFF10B981),
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Topics Done',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFED7AA),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFF1F5F9)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Icon(
                              Icons.flash_on,
                              size: 16,
                              color: Color(0xFFF97316),
                            ),
                            SizedBox(height: 8),
                            Text(
                              '7 days',
                              style: TextStyle(
                                color: Color(0xFFF97316),
                                fontSize: 14,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Streak',
                              style: TextStyle(
                                color: Color(0xFF64748B),
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Subjects List
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        Icon(
                          Icons.psychology,
                          size: 16,
                          color: Color(0xFF1E293B),
                        ),
                        SizedBox(width: 8),
                        Text(
                          'Your Subjects',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '${subjects.length} subjects',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ...subjects.map((subject) {
                  final progress =
                      ((subject['completedTopics'] as int? ?? 0) /
                              (subject['totalTopics'] as int? ?? 1) *
                              100)
                          .round();
                  final isCompleted = progress == 100;
                  final isInProgress = progress > 0 && progress < 100;
                  final iconKey = subject['iconKey'] as String? ?? 'default';
                  final color = Color(subject['color'] as int? ?? 0xFF64748B);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedTopic = subject['id'] as String;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color.withOpacity(0.1), Colors.white],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color:
                                selectedTopic == subject['id']
                                    ? const Color(0xFF6366F1)
                                    : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  padding: const EdgeInsets.all(
                                    12,
                                  ), // Padding taaki logo chhota dikhe
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [color, color.withOpacity(0.7)],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Center(
                                    child: Image.asset(
                                      'assets/logos/$iconKey.png',
                                      errorBuilder: (
                                        context,
                                        error,
                                        stackTrace,
                                      ) {
                                        return const Icon(
                                          Icons.book,
                                          color: Colors.white,
                                          size: 28,
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              subject['name'] as String,
                                              style: const TextStyle(
                                                fontSize: 14,
                                                color: Color(0xFF1E293B),
                                              ),
                                            ),
                                          ),
                                          if (isCompleted)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 4,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF10B981),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                              ),
                                              child: Row(
                                                children: const [
                                                  Icon(
                                                    Icons.emoji_events,
                                                    color: Colors.white,
                                                    size: 10,
                                                  ),
                                                  SizedBox(width: 4),
                                                  Text(
                                                    'Complete',
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 9,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _getDifficultyColor(
                                                subject['difficulty'] as String,
                                              ).withOpacity(0.2),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              subject['difficulty'] as String,
                                              style: TextStyle(
                                                fontSize: 9,
                                                color: _getDifficultyColor(
                                                  subject['difficulty']
                                                      as String,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Text(
                                            '${subject['completedTopics']}/${subject['totalTopics']} topics',
                                            style: const TextStyle(
                                              fontSize: 10,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (isInProgress)
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            top: 4,
                                          ),
                                          child: Row(
                                            children: [
                                              const Icon(
                                                Icons.play_arrow,
                                                size: 12,
                                                color: Color(0xFF6366F1),
                                              ),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(
                                                  'Next: ${subject['nextTopic']}',
                                                  style: const TextStyle(
                                                    fontSize: 10,
                                                    color: Color(0xFF6366F1),
                                                  ),
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right,
                                  color: Color(0xFF94A3B8),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Progress',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                      Text(
                                        '$progress%',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: color,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: progress / 100,
                                      backgroundColor: Colors.white,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        color,
                                      ),
                                      minHeight: 8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                const Icon(
                                  Icons.access_time,
                                  size: 12,
                                  color: Color(0xFF64748B),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  subject['timeSpent'] as String,
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Icon(
                                  Icons.book,
                                  size: 12,
                                  color: Color(0xFF64748B),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '${subject['totalTopics']} topics',
                                  style: const TextStyle(
                                    fontSize: 10,
                                    color: Color(0xFF64748B),
                                  ),
                                ),
                                const Spacer(),

                                // ### "CONTINUE" BUTTON LOGIC (UPDATED) ###
                                if (isInProgress)
                                  ElevatedButton(
                                    onPressed: () {
                                      // ### YAHAN CHANGE HAI ###
                                      // 'as' ki jagah List.from() use karein
                                      final lecturesData =
                                          subject['lectures'] as List<dynamic>?;
                                      final lectures =
                                          lecturesData
                                              ?.map(
                                                (e) =>
                                                    e as Map<String, dynamic>,
                                              )
                                              .toList();

                                      final playNowId =
                                          subject['videoId'] as String?;

                                      if (lectures != null &&
                                          lectures.isNotEmpty &&
                                          playNowId != null) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder:
                                                (context) => VideoLectureScreen(
                                                  playNowVideoId: playNowId,
                                                  allLectures: lectures,
                                                ),
                                          ),
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Is subject ke liye video available nahi hai.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: color,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      minimumSize: Size.zero,
                                    ),
                                    child: const Text(
                                      'Continue',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                if (isCompleted)
                                  ElevatedButton(
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFE2E8F0),
                                      foregroundColor: const Color(0xFF475569),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      minimumSize: Size.zero,
                                    ),
                                    child: const Text(
                                      'Review',
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ],
            ),
          ),

          // Achievement Card
          Padding(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFBBF24),
                    Color(0xFFF97316),
                    Color(0xFFEF4444),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.emoji_events,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Achievement Unlocked!',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                          Text(
                            'Learning Streak Master',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "You've maintained a 7-day study streak! Keep up the amazing work. 🎉",
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: const [
                              Text('🔥', style: TextStyle(fontSize: 16)),
                              SizedBox(height: 4),
                              Text(
                                '7 Day Streak',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: const [
                              Text('⭐', style: TextStyle(fontSize: 16)),
                              SizedBox(height: 4),
                              Text(
                                'Top Performer',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.3),
                            ),
                          ),
                          child: Column(
                            children: const [
                              Text('🎯', style: TextStyle(fontSize: 16)),
                              SizedBox(height: 4),
                              Text(
                                'Goal Crusher',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 9,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Study Insights
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF6366F1).withOpacity(0.1),
                    const Color(0xFF8B5CF6).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF6366F1).withOpacity(0.3),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6366F1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.psychology,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Study Insights',
                            style: TextStyle(
                              color: Color(0xFF312E81),
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Based on your activity',
                            style: TextStyle(
                              color: Color(0xFF6366F1),
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildInsightRow(
                    "You're 75% faster at completing DSA topics than average",
                  ),
                  const SizedBox(height: 8),
                  _buildInsightRow('Most active learning time: 8 PM - 10 PM'),
                  const SizedBox(height: 8),
                  _buildInsightRow(
                    'Suggested: Focus on Computer Networks this week',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInsightRow(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 6,
          height: 6,
          margin: const EdgeInsets.only(top: 4),
          decoration: const BoxDecoration(
            color: Color(0xFF6366F1),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: Color(0xFF4338CA), fontSize: 11),
          ),
        ),
      ],
    );
  }
}

// PYQs View (Aapke request ke mutabik ismein koi change nahi kiya gaya hai)
class PYQsView extends StatefulWidget {
  final String searchQuery;

  const PYQsView({Key? key, required this.searchQuery}) : super(key: key);

  @override
  State<PYQsView> createState() => _PYQsViewState();
}

class _PYQsViewState extends State<PYQsView> {
  String selectedYear = 'all';

  // PYQs ka mock data (jaisa pehle tha)
  final pyqs = const [
    {
      'title': 'Data Structures',
      'year': '2024',
      'questions': 45,
      'duration': '3 hours',
      'difficulty': 'Medium',
      'solved': 32,
      'emoji': '🗂️',
      'color': 0xFF3B82F6,
      'questionPaperUrl_30':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024.pdf?alt=media&token=f487c06d-93c4-4d81-8ab3-9b8d69510d5e',
      'solutionPaperUrl_30':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024.pdf?alt=media&token=f487c06d-93c4-4d81-8ab3-9b8d69510d5e',
      'questionPaperUrl_70':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/May_Jun_2024.pdf?alt=media&token=705697c3-ce0c-4428-84ad-746f33a54c39',
      'solutionPaperUrl_70':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/May_Jun_2024.pdf?alt=media&token=705697c3-ce0c-4428-84ad-746f33a54c39',
    },
    {
      'title': 'LDCO',
      'year': '2024',
      'questions': 40,
      'duration': '3 hours',
      'difficulty': 'Hard',
      'solved': 15,
      'emoji': '💡',
      'color': 0xFF8B5CF6,
      'questionPaperUrl_30':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024%20(1).pdf?alt=media&token=c75eff29-340e-4f2e-abca-ec4bb1c95fa2',
      'solutionPaperUrl_30':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024%20(1).pdf?alt=media&token=c75eff29-340e-4f2e-abca-ec4bb1c95fa2',
      'questionPaperUrl_70':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024%20(1).pdf?alt=media&token=c75eff29-340e-4f2e-abca-ec4bb1c95fa2',
      'solutionPaperUrl_70':
          'https://firebasestorage.googleapis.com/v0/b/educourse-becce.firebasestorage.app/o/Sept_2024%20(1).pdf?alt=media&token=c75eff29-340e-4f2e-abca-ec4bb1c95fa2',
    },
    {
      'title': 'Database Management',
      'year': '2023',
      'questions': 38,
      'duration': '2.5 hours',
      'difficulty': 'Medium',
      'solved': 38,
      'emoji': '💾',
      'color': 0xFF10B981,
      'questionPaperUrl_30': null,
      'solutionPaperUrl_30': null,
      'questionPaperUrl_70': null,
      'solutionPaperUrl_70': null,
    },
    {
      'title': 'Operating Systems',
      'year': '2023',
      'questions': 42,
      'duration': '3 hours',
      'difficulty': 'Easy',
      'solved': 28,
      'emoji': '⚙️',
      'color': 0xFFF59E0B,
      'questionPaperUrl_30': null,
      'solutionPaperUrl_30': null,
      'questionPaperUrl_70': null,
      'solutionPaperUrl_70': null,
    },
  ];

  Color _getDifficultyColor(String difficulty) {
    switch (difficulty) {
      case 'Easy':
        return const Color(0xFF10B981);
      case 'Medium':
        return const Color(0xFFF59E0B);
      case 'Hard':
        return const Color(0xFFEF4444);
      default:
        return const Color(0xFF64748B);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredPYQs =
        pyqs.where((pyq) {
          return selectedYear == 'all' || pyq['year'] == selectedYear;
        }).toList();

    final totalSolved = pyqs.fold<int>(
      0,
      (sum, p) => sum + (p['solved'] as int? ?? 0),
    );
    final totalQuestions = pyqs.fold<int>(
      0,
      (sum, p) => sum + (p['questions'] as int? ?? 0),
    );

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          Container(
            color: Colors.transparent,
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.black.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Previous Year Questions',
                            style: TextStyle(color: Colors.black, fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${pyqs.length}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 32,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Papers Available',
                            style: TextStyle(color: Colors.black, fontSize: 14),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Icon(
                          Icons.emoji_events,
                          color: Colors.black,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(height: 1, color: Colors.black.withOpacity(0.2)),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '✅ Solved',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '$totalSolved/$totalQuestions',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '🎯 Success Rate',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 14,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${(totalQuestions > 0 ? ((totalSolved / totalQuestions) * 100).round() : 0)}%',
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Year Filter
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildYearFilter('all', 'All Years'),
                  const SizedBox(width: 8),
                  _buildYearFilter('2024', '2024'),
                  const SizedBox(width: 8),
                  _buildYearFilter('2023', '2023'),
                  const SizedBox(width: 8),
                  _buildYearFilter('2022', '2022'),
                ],
              ),
            ),
          ),

          // PYQs List
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children:
                  filteredPYQs.map((pyq) {
                    final solved = (pyq['solved'] as int? ?? 0);
                    final questions = (pyq['questions'] as int? ?? 1);
                    final progress = ((solved / questions) * 100).round();
                    final isCompleted = solved == questions && questions > 0;
                    final color = Color(
                      pyq['color'] as int? ?? 0xFF64748B,
                    ); // Default color

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [color.withOpacity(0.1), Colors.white],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: color.withOpacity(0.3)),
                        ),
                        child: Column(
                          children: [
                            if (isCompleted)
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(
                                        Icons.star,
                                        color: Colors.white,
                                        size: 12,
                                      ),
                                      SizedBox(width: 4),
                                      Text(
                                        'Completed',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [color, color.withOpacity(0.7)],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Center(
                                    child: Text(
                                      pyq['emoji'] as String? ?? '📄',
                                      style: const TextStyle(fontSize: 28),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${pyq['title']} - ${pyq['year']}',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: color,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.calendar_today,
                                            size: 14,
                                            color: Color(0xFF64748B),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            pyq['year'] as String? ?? '',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                          const SizedBox(width: 16),
                                          const Icon(
                                            Icons.access_time,
                                            size: 14,
                                            color: Color(0xFF64748B),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            pyq['duration'] as String? ?? '',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Text(
                                            '${pyq['questions']} Questions',
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: Color(0xFF64748B),
                                            ),
                                          ),
                                          const Text(
                                            ' • ',
                                            style: TextStyle(
                                              color: Color(0xFFCBD5E1),
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 10,
                                              vertical: 4,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _getDifficultyColor(
                                                pyq['difficulty'] as String? ??
                                                    '',
                                              ).withOpacity(0.2),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              border: Border.all(
                                                color: _getDifficultyColor(
                                                  pyq['difficulty']
                                                          as String? ??
                                                      '',
                                                ).withOpacity(0.3),
                                              ),
                                            ),
                                            child: Text(
                                              pyq['difficulty'] as String? ??
                                                  'N/A',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: _getDifficultyColor(
                                                  pyq['difficulty']
                                                          as String? ??
                                                      '',
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.7),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Your Progress',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Color(0xFF64748B),
                                        ),
                                      ),
                                      Text(
                                        '${pyq['solved']}/${pyq['questions']} ($progress%)',
                                        style: TextStyle(
                                          fontSize: 14,
                                          color: color,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8),
                                    child: LinearProgressIndicator(
                                      value: progress / 100,
                                      backgroundColor: Colors.white,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        color,
                                      ),
                                      minHeight: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      // ### 3. DOWNLOAD BUTTON LOGIC (PYQs) ###
                                      final paperUrl =
                                          pyq['questionPaperUrl_70']
                                              as String? ??
                                          pyq['questionPaperUrl_30'] as String?;
                                      final title = pyq['title'] as String?;

                                      if (paperUrl != null && title != null) {
                                        _downloadAndOpenFile(
                                          paperUrl,
                                          title,
                                        ); // Ye function ab PYQsView mein bhi hai
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Is paper ke liye download link available nahi hai.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.white.withOpacity(
                                        0.7,
                                      ),
                                      foregroundColor: const Color(0xFF475569),
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: const [
                                        Icon(Icons.download, size: 16),
                                        SizedBox(width: 6),
                                        Text(
                                          'Download',
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      final paperUrl30 =
                                          pyq['questionPaperUrl_30'] as String?;
                                      final solutionUrl30 =
                                          pyq['solutionPaperUrl_30'] as String?;
                                      final paperUrl70 =
                                          pyq['questionPaperUrl_70'] as String?;
                                      final solutionUrl70 =
                                          pyq['solutionPaperUrl_70'] as String?;

                                      if (paperUrl30 != null &&
                                          solutionUrl30 != null &&
                                          paperUrl70 != null &&
                                          solutionUrl70 != null) {
                                        _showMarkSelectionDialog(
                                          context,
                                          paperUrl30,
                                          solutionUrl30,
                                          paperUrl70,
                                          solutionUrl70,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Is paper ke liye practice test available nahi hai.',
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: color,
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 10,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          isCompleted
                                              ? 'Review'
                                              : 'Start Practice',
                                          style: const TextStyle(fontSize: 14),
                                        ),
                                        const SizedBox(width: 6),
                                        const Icon(
                                          Icons.chevron_right,
                                          size: 16,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
            ),
          ),

          // Download All Button
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B5CF6),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.download, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Download All PYQ Papers',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),

          // Motivational Banner
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF3B82F6).withOpacity(0.1),
                    const Color(0xFF6366F1).withOpacity(0.1),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF3B82F6).withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  const Text('🎓', style: TextStyle(fontSize: 28)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Keep Going!',
                          style: TextStyle(
                            color: Color(0xFF1E40AF),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          "You've solved $totalSolved questions so far. Practice makes perfect!",
                          style: const TextStyle(
                            color: Color(0xFF1E40AF),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // NAYA FUNCTION: 30/70 marks ka dialog box dikhane ke liye
  void _showMarkSelectionDialog(
    BuildContext context,
    String paperUrl30,
    String solutionUrl30,
    String paperUrl70,
    String solutionUrl70,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Practice Mode'),
          content: const Text(
            'Aap kitne marks ka paper solve karna chahte hain?',
          ),
          actions: [
            TextButton(
              child: const Text('30 Marks (1 Hour)'),
              onPressed: () {
                Navigator.of(context).pop(); // Dialog band karein
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (context) => TestScreen(
                          paperUrl: paperUrl30, // <-- 30 mark paper URL
                          solutionUrl:
                              solutionUrl30, // <-- 30 mark solution URL
                          durationInMinutes: 60, // 1 Hour
                        ),
                  ),
                );
              },
            ),
            TextButton(
              child: const Text('70 Marks (3 Hours)'),
              onPressed: () {
                Navigator.of(context).pop(); // Dialog band karein
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (context) => TestScreen(
                          paperUrl: paperUrl70, // <-- 70 mark paper URL
                          solutionUrl:
                              solutionUrl70, // <-- 70 mark solution URL
                          durationInMinutes: 180, // 3 Hours
                        ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildYearFilter(String year, String label) {
    final isSelected = selectedYear == year;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedYear = year;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF8B5CF6) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: isSelected ? Colors.white : const Color(0xFF475569),
          ),
        ),
      ),
    );
  }

  // ### 3. DOWNLOAD FUNCTION (PYQs VIEW KE LIYE) ###
  Future<void> _downloadAndOpenFile(String url, String title) async {
    // 1. Temporary directory ka path lein
    final dir = await getTemporaryDirectory();
    String fileName = title
        .replaceAll(RegExp(r'[^\w\s]+'), '')
        .replaceAll(' ', '_');
    final savePath = "${dir.path}/$fileName.pdf";

    try {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Downloading "$title"...')));
      }

      // 2. Dio se file download karein
      await Dio().download(url, savePath);

      // 3. File ko OpenFile package se kholein
      final result = await OpenFile.open(savePath);

      if (result.type != ResultType.done) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('PDF viewer nahi mila: ${result.message}')),
          );
        }
      }
    } catch (e) {
      print(e);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Download fail ho gaya.')));
      }
    }
  }
}
