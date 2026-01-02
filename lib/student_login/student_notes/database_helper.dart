// lib/database_helper.dart
import 'dart:async';
import 'dart:developer';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'studyhub.db');
    return await openDatabase(
      path,
      version: 3, // Version 3 (notes table mein pdfUrl add kiya)
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // Database create hone par ye function chalega
  Future<void> _onCreate(Database db, int version) async {
    // Purani tables
    await db.execute('''
      CREATE TABLE years (
        id TEXT PRIMARY KEY,
        label TEXT,
        emoji TEXT,
        color INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE branches (
        id TEXT PRIMARY KEY,
        label TEXT,
        short TEXT,
        emoji TEXT,
        color INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE semesters (
        id TEXT PRIMARY KEY,
        label TEXT,
        color INTEGER
      )
    ''');

    // NAYI TABLE: 'notes' ke liye
    await _createNotesTable(db);

    // Initial data daalna
    await _seedData(db);
  }

  // Naya function: Agar app update hota hai to table add karne ke liye
  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await _createNotesTable(db);
    }
    if (oldVersion < 3) {
      // Version 3 update: 'notes' table mein pdfUrl column add karo
      try {
        await db.execute('ALTER TABLE notes ADD COLUMN pdfUrl TEXT');
      } catch (e) {
        print("Error adding pdfUrl column: $e");
      }
    }
  }

  // Helper function taaki code repeat na ho
  Future<void> _createNotesTable(Database db) async {
    await db.execute('''
      CREATE TABLE notes (
        id TEXT PRIMARY KEY,
        title TEXT,
        subject TEXT,
        emoji TEXT,
        color INTEGER,
        pages TEXT,
        size TEXT,
        rating REAL,
        isBookmarked INTEGER,
        pdfUrl TEXT 
      )
    ''');
  }

  // Aapka initial data database mein daalne ke liye
  Future<void> _seedData(Database db) async {
    Batch batch = db.batch();

    const years = [
      {'id': '1', 'label': '1st Year', 'emoji': '🎓', 'color': 0xFF3B82F6},
      {'id': '2', 'label': '2nd Year', 'emoji': '📚', 'color': 0xFF10B981},
      {'id': '3', 'label': '3rd Year', 'emoji': '🎯', 'color': 0xFF8B5CF6},
      {'id': '4', 'label': '4th Year', 'emoji': '🏆', 'color': 0xFFF59E0B},
    ];

    const branches = [
      {
        'id': 'cse',
        'label': 'Computer Science',
        'short': 'CSE',
        'emoji': '💻',
        'color': 0xFF3B82F6,
      },
      {
        'id': 'ece',
        'label': 'Electronics & Comm.',
        'short': 'ECE',
        'emoji': '📡',
        'color': 0xFF8B5CF6,
      },
      {
        'id': 'mech',
        'label': 'Mechanical',
        'short': 'MECH',
        'emoji': '⚙️',
        'color': 0xFF64748B,
      },
      {
        'id': 'civil',
        'label': 'Civil Engineering',
        'short': 'CIVIL',
        'emoji': '🏗️',
        'color': 0xFFF59E0B,
      },
      {
        'id': 'eee',
        'label': 'Electrical',
        'short': 'EEE',
        'emoji': '⚡',
        'color': 0xFFEAB308,
      },
      {
        'id': 'it',
        'label': 'Information Tech',
        'short': 'IT',
        'emoji': '🖥️',
        'color': 0xFF06B6D4,
      },
    ];

    const semesters = [
      {'id': 'sem1', 'label': 'Semester 1', 'color': 0xFF3B82F6},
      {'id': 'sem2', 'label': 'Semester 2', 'color': 0xFF10B981},
    ];

    for (var year in years) {
      batch.insert('years', year, conflictAlgorithm: ConflictAlgorithm.replace);
    }
    for (var branch in branches) {
      batch.insert(
        'branches',
        branch,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    for (var sem in semesters) {
      batch.insert(
        'semesters',
        sem,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  // --- Data Fetch Functions ---
  Future<List<Map<String, dynamic>>> getYears() async {
    Database db = await instance.database;
    return await db.query('years');
  }

  Future<List<Map<String, dynamic>>> getBranches() async {
    Database db = await instance.database;
    return await db.query('branches');
  }

  Future<List<Map<String, dynamic>>> getSemesters() async {
    Database db = await instance.database;
    return await db.query('semesters');
  }

  // --- NAYE FUNCTIONS: Notes ke liye ---
  Future<void> syncNotes(List<QueryDocumentSnapshot> firebaseNotes) async {
    Database db = await instance.database;
    Batch batch = db.batch();

    batch.delete('notes');

    for (var doc in firebaseNotes) {
      Map<String, dynamic> note = doc.data() as Map<String, dynamic>;

      Map<String, dynamic> sqfliteNote = {
        'id': doc.id,
        'title': note['title'],
        'subject': note['subject'],
        'emoji': note['emoji'],
        'color': note['color'],
        'pages': note['pages'],
        'size': note['size'],
        'rating': note['rating'],
        'isBookmarked': note['isBookmarked'] == true ? 1 : 0,
        'pdfUrl': note['pdfUrl'], // <-- NAYA FIELD ADD KAREIN
      };
      batch.insert(
        'notes',
        sqfliteNote,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
    log("Notes Synced to SQFlite!");
  }

  Future<List<Map<String, dynamic>>> getLocalNotes() async {
    Database db = await instance.database;
    return await db.query('notes');
  }
}
