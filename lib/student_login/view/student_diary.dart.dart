// ignore_for_file: constant_identifier_names

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';

// --- APP COLORS ---
// Centralized color palette based on the provided UI screenshots
class AppColors {
  static const Color primaryBlue = Color(0xFF2563EB);
  static const Color scaffoldBackground = Color(0xFFFFFFFF);
  static const Color lightBlueBackground = Color(0xFFE8F0FE);

  // Card colors from "Queries Management" screenshot
  static const Color cardPurple = Color(0xFF7B3FF2);
  static const Color cardOrange = Color(0xFFF57C00);
  static const Color cardTeal = Color(
    0xFF00897B,
  ); // Example, not used in this app yet
  static const Color cardGreen = Color(0xFF4CAF50);

  // Chip/Tag colors
  static const Color lightGrey = Color(0xFFF1F3F6);
  static const Color darkGrey = Color(0xFF5A6B82);
}

// --- MAIN & APP ---

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   runApp(const StudentDiaryApp());
// }

class StudentDiaryApp extends StatelessWidget {
  const StudentDiaryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Diary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryBlue,
          brightness: Brightness.light,
          background: AppColors.scaffoldBackground,
        ),
        // Updated AppBarTheme to match "Queries Management" screenshot (white bg)
        appBarTheme: const AppBarTheme(
          elevation: 0,
          //centerTitle: true,
          backgroundColor: Color(0xFF163968),
          foregroundColor: Colors.white, // Black icons/title
        ),
        scaffoldBackgroundColor: AppColors.scaffoldBackground,
        cardTheme: CardThemeData(
          elevation: 1, // This is the default, individual cards can override it
          shadowColor: AppColors.primaryBlue.withOpacity(1.0), // <-- ADDED THIS
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          color: AppColors.scaffoldBackground,
        ),
        // Added InputDecoratorTheme to match "Student Login" text fields
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.lightBlueBackground,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryBlue,
              width: 2,
            ),
          ),
        ),
        // Added ChipTheme to match "Queries Management" tags
        chipTheme: ChipThemeData(
          backgroundColor: AppColors.lightGrey,
          labelStyle: const TextStyle(color: AppColors.darkGrey, fontSize: 12),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

// --- DATABASE MODELS ---

enum Priority { Low, Medium, High }

class Task {
  int? id;
  String title;
  bool isDone;
  Priority priority;
  DateTime createdAt;

  Task({
    this.id,
    required this.title,
    this.isDone = false,
    this.priority = Priority.Low,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'isDone': isDone ? 1 : 0,
      'priority': priority.index,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      isDone: map['isDone'] == 1,
      priority: Priority.values[map['priority']],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }
}

class Course {
  int? id;
  String name;
  String code;
  String instructor;
  String schedule;

  Course({
    this.id,
    required this.name,
    required this.code,
    required this.instructor,
    required this.schedule,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'instructor': instructor,
      'schedule': schedule,
    };
  }

  factory Course.fromMap(Map<String, dynamic> map) {
    return Course(
      id: map['id'],
      name: map['name'],
      code: map['code'],
      instructor: map['instructor'],
      schedule: map['schedule'],
    );
  }
}

class Note {
  int? id;
  String title;
  String content;
  String course;
  DateTime createdAt;

  Note({
    this.id,
    required this.title,
    required this.content,
    required this.course,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'course': course,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      content: map['content'],
      course: map['course'],
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt']),
    );
  }
}

class TimetableEntry {
  int? id;
  String day;
  String time;
  String subject;
  String room;
  String type; // Lecture, Lab, Tutorial

  TimetableEntry({
    this.id,
    required this.day,
    required this.time,
    required this.subject,
    required this.room,
    required this.type,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'day': day,
      'time': time,
      'subject': subject,
      'room': room,
      'type': type,
    };
  }

  factory TimetableEntry.fromMap(Map<String, dynamic> map) {
    return TimetableEntry(
      id: map['id'],
      day: map['day'],
      time: map['time'],
      subject: map['subject'],
      room: map['room'],
      type: map['type'],
    );
  }
}

// --- DATABASE HELPER ---

class DatabaseHelper {
  static const _dbName = 'StudentDiary.db';
  static const _dbVersion = 4;

  // Table names
  static const taskTable = 'tasks';
  static const courseTable = 'courses';
  static const noteTable = 'notes';
  static const timetableTable = 'timetable';

  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, _dbName);
    return await openDatabase(
      path,
      version: _dbVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future _onCreate(Database db, int version) async {
    // Tasks table
    await db.execute('''
      CREATE TABLE $taskTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        isDone INTEGER NOT NULL DEFAULT 0,
        priority INTEGER NOT NULL DEFAULT 0,
        createdAt INTEGER NOT NULL
      )
    ''');

    // Courses table
    await db.execute('''
      CREATE TABLE $courseTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        code TEXT NOT NULL,
        instructor TEXT NOT NULL,
        schedule TEXT NOT NULL
      )
    ''');

    // Notes table
    await db.execute('''
      CREATE TABLE $noteTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        course TEXT NOT NULL,
        createdAt INTEGER NOT NULL
      )
    ''');

    // Timetable table
    await db.execute('''
      CREATE TABLE $timetableTable (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        day TEXT NOT NULL,
        time TEXT NOT NULL,
        subject TEXT NOT NULL,
        room TEXT NOT NULL,
        type TEXT NOT NULL
      )
    ''');
  }

  Future _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('''
        ALTER TABLE $taskTable ADD COLUMN createdAt INTEGER NOT NULL DEFAULT 0
      ''');
    }
    if (oldVersion < 3) {
      await db.execute('''
        CREATE TABLE $courseTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          name TEXT NOT NULL,
          code TEXT NOT NULL,
          instructor TEXT NOT NULL,
          schedule TEXT NOT NULL
        )
      ''');
      await db.execute('''
        CREATE TABLE $noteTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          title TEXT NOT NULL,
          content TEXT NOT NULL,
          course TEXT NOT NULL,
          createdAt INTEGER NOT NULL
        )
      ''');
    }
    if (oldVersion < 4) {
      await db.execute('''
        CREATE TABLE $timetableTable (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          day TEXT NOT NULL,
          time TEXT NOT NULL,
          subject TEXT NOT NULL,
          room TEXT NOT NULL,
          type TEXT NOT NULL
        )
      ''');
    }
  }

  // Task methods
  Future<int> insertTask(Task task) async {
    Database db = await instance.database;
    return await db.insert(taskTable, task.toMap());
  }

  Future<List<Task>> getTasks({String? orderBy}) async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      taskTable,
      orderBy: orderBy,
    );
    return List.generate(maps.length, (i) => Task.fromMap(maps[i]));
  }

  Future<int> updateTask(Task task) async {
    Database db = await instance.database;
    return await db.update(
      taskTable,
      task.toMap(),
      where: 'id = ?',
      whereArgs: [task.id],
    );
  }

  Future<int> deleteTask(int id) async {
    Database db = await instance.database;
    return await db.delete(taskTable, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> getTaskCount() async {
    Database db = await instance.database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $taskTable'),
    );
    return count ?? 0;
  }

  Future<int> getCompletedTaskCount() async {
    Database db = await instance.database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM $taskTable WHERE isDone = 1'),
    );
    return count ?? 0;
  }

  // Course methods
  Future<int> insertCourse(Course course) async {
    Database db = await instance.database;
    return await db.insert(courseTable, course.toMap());
  }

  Future<List<Course>> getCourses() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(courseTable);
    return List.generate(maps.length, (i) => Course.fromMap(maps[i]));
  }

  Future<int> deleteCourse(int id) async {
    Database db = await instance.database;
    return await db.delete(courseTable, where: 'id = ?', whereArgs: [id]);
  }

  // Note methods
  Future<int> insertNote(Note note) async {
    Database db = await instance.database;
    return await db.insert(noteTable, note.toMap());
  }

  Future<List<Note>> getNotes() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      noteTable,
      orderBy: 'createdAt DESC',
    );
    return List.generate(maps.length, (i) => Note.fromMap(maps[i]));
  }

  Future<int> updateNote(Note note) async {
    Database db = await instance.database;
    return await db.update(
      noteTable,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  Future<int> deleteNote(int id) async {
    Database db = await instance.database;
    return await db.delete(noteTable, where: 'id = ?', whereArgs: [id]);
  }

  // Timetable methods
  Future<int> insertTimetableEntry(TimetableEntry entry) async {
    Database db = await instance.database;
    return await db.insert(timetableTable, entry.toMap());
  }

  Future<List<TimetableEntry>> getTimetableEntries() async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(timetableTable);
    return List.generate(maps.length, (i) => TimetableEntry.fromMap(maps[i]));
  }

  Future<List<TimetableEntry>> getTimetableByDay(String day) async {
    Database db = await instance.database;
    final List<Map<String, dynamic>> maps = await db.query(
      timetableTable,
      where: 'day = ?',
      whereArgs: [day],
      orderBy: 'time',
    );
    return List.generate(maps.length, (i) => TimetableEntry.fromMap(maps[i]));
  }

  Future<int> deleteTimetableEntry(int id) async {
    Database db = await instance.database;
    return await db.delete(timetableTable, where: 'id = ?', whereArgs: [id]);
  }
}

// --- HOME SCREEN ---

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  // Add a key to refresh the stats card
  final GlobalKey<_StatsCardState> _statsCardKey = GlobalKey<_StatsCardState>();

  Future<(int, int)> _getTaskStats() async {
    final total = await _dbHelper.getTaskCount();
    final completed = await _dbHelper.getCompletedTaskCount();
    return (total, completed);
  }

  // Method to refresh task stats from other screens
  void refreshTaskStats() {
    if (_statsCardKey.currentState != null) {
      _statsCardKey.currentState!.refreshStats();
    }
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 28, color: color),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Diary'),
        // Removed background color to use the white theme's AppBarTheme
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with stats - Now using the key to allow refresh
          FutureBuilder(
            future: _getTaskStats(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return StatsCard(
                  key: _statsCardKey,
                  totalTasks: 0,
                  completedTasks: 0,
                  isLoading: true,
                );
              }
              final stats = snapshot.data ?? (0, 0);
              return StatsCard(
                key: _statsCardKey,
                totalTasks: stats.$1,
                completedTasks: stats.$2,
                onRefresh: refreshTaskStats,
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
            child: Text(
              'Features',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              padding: const EdgeInsets.all(16.0),
              crossAxisSpacing: 16.0,
              mainAxisSpacing: 16.0,
              children: [
                _buildFeatureCard(
                  icon: Icons.task_alt_rounded,
                  title: 'Daily Tasks',
                  subtitle: 'Manage tasks',
                  color: AppColors.cardGreen, // Updated color
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) => DailyTasksScreen(
                              onTaskUpdate: refreshTaskStats,
                            ),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  icon: Icons.school_rounded,
                  title: 'My Courses',
                  subtitle: 'View courses',
                  color: AppColors.primaryBlue, // Updated color
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CoursesScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  icon: Icons.note_alt_rounded,
                  title: 'Class Notes',
                  subtitle: 'Access notes',
                  color: AppColors.cardPurple, // Updated color
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NotesScreen(),
                      ),
                    );
                  },
                ),
                _buildFeatureCard(
                  icon: Icons.schedule_rounded,
                  title: 'Timetable',
                  subtitle: 'View schedule',
                  color: AppColors.cardOrange, // Updated color
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TimetableScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class StatsCard extends StatefulWidget {
  final int totalTasks;
  final int completedTasks;
  final bool isLoading;
  final VoidCallback? onRefresh;

  const StatsCard({
    super.key,
    required this.totalTasks,
    required this.completedTasks,
    this.isLoading = false,
    this.onRefresh,
  });

  @override
  State<StatsCard> createState() => _StatsCardState();
}

class _StatsCardState extends State<StatsCard> {
  late int _totalTasks;
  late int _completedTasks;
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    _totalTasks = widget.totalTasks;
    _completedTasks = widget.completedTasks;
  }

  // Method to refresh stats from parent
  void refreshStats() async {
    if (_isRefreshing) return;

    setState(() {
      _isRefreshing = true;
    });

    // Simulate a small delay to show refresh
    await Future.delayed(const Duration(milliseconds: 300));

    final DatabaseHelper dbHelper = DatabaseHelper.instance;
    final total = await dbHelper.getTaskCount();
    final completed = await dbHelper.getCompletedTaskCount();

    if (mounted) {
      setState(() {
        _totalTasks = total;
        _completedTasks = completed;
        _isRefreshing = false;
      });
    }
  }

  @override
  void didUpdateWidget(covariant StatsCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.totalTasks != widget.totalTasks ||
        oldWidget.completedTasks != widget.completedTasks) {
      setState(() {
        _totalTasks = widget.totalTasks;
        _completedTasks = widget.completedTasks;
      });
    }
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Colors.grey.shade700),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        child:
            widget.isLoading || _isRefreshing
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Task Overview',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          icon: Icon(
                            Icons.refresh_rounded,
                            size: 20,
                            color: Colors.grey.shade600,
                          ),
                          onPressed: refreshStats,
                          tooltip: 'Refresh Stats',
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _buildStatItem(
                          'Total Tasks',
                          _totalTasks.toString(),
                          Icons.assignment_outlined,
                        ),
                        const SizedBox(width: 32),
                        _buildStatItem(
                          'Completed',
                          _completedTasks.toString(),
                          Icons.check_circle_outlined,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    LinearProgressIndicator(
                      value:
                          _totalTasks > 0 ? _completedTasks / _totalTasks : 0,
                      backgroundColor: Colors.grey.shade200,
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_totalTasks > 0 ? ((_completedTasks / _totalTasks) * 100).round() : 0}% Complete',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}

// --- DAILY TASKS SCREEN ---

enum SortBy { date, priority, title, status }

class DailyTasksScreen extends StatefulWidget {
  final VoidCallback? onTaskUpdate;

  const DailyTasksScreen({super.key, this.onTaskUpdate});

  @override
  State<DailyTasksScreen> createState() => _DailyTasksScreenState();
}

class _DailyTasksScreenState extends State<DailyTasksScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  final TextEditingController _searchController = TextEditingController();

  List<Task> _allTasks = [];
  List<Task> _filteredTasks = [];
  SortBy _currentSort = SortBy.date;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadTasks();
    _searchController.addListener(_filterTasks);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _getOrderBy() {
    switch (_currentSort) {
      case SortBy.priority:
        return 'priority DESC, createdAt DESC';
      case SortBy.title:
        return 'title ASC';
      case SortBy.status:
        return 'isDone ASC, createdAt DESC';
      case SortBy.date:
      default:
        return 'createdAt DESC';
    }
  }

  void _loadTasks() async {
    setState(() => _isLoading = true);
    final tasks = await _dbHelper.getTasks(orderBy: _getOrderBy());
    setState(() {
      _allTasks = tasks;
      _isLoading = false;
    });
    _filterTasks();
  }

  void _filterTasks() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredTasks =
          _allTasks
              .where((task) => task.title.toLowerCase().contains(query))
              .toList();
    });
  }

  void _setSort(SortBy sort) {
    setState(() {
      _currentSort = sort;
    });
    _loadTasks();
  }

  void _saveTask(Task task) async {
    if (task.id == null) {
      await _dbHelper.insertTask(task);
    } else {
      await _dbHelper.updateTask(task);
    }
    _loadTasks();

    // Notify home screen to refresh task stats
    if (widget.onTaskUpdate != null) {
      widget.onTaskUpdate!();
    }
  }

  void _toggleTaskStatus(Task task) async {
    task.isDone = !task.isDone;
    await _dbHelper.updateTask(task);
    _loadTasks();

    // Notify home screen to refresh task stats
    if (widget.onTaskUpdate != null) {
      widget.onTaskUpdate!();
    }
  }

  void _deleteTask(BuildContext context, int id) async {
    final shouldDelete = await _showDeleteConfirmation(context);
    if (shouldDelete ?? false) {
      await _dbHelper.deleteTask(id);
      _loadTasks();

      // Notify home screen to refresh task stats
      if (widget.onTaskUpdate != null) {
        widget.onTaskUpdate!();
      }
    }
  }

  Future<bool?> _showDeleteConfirmation(BuildContext context) async {
    return await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Task'),
          content: const Text('Are you sure you want to delete this task?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void _showTaskDialog(BuildContext context, {Task? task}) {
    final titleController = TextEditingController(text: task?.title ?? '');
    Priority priority = task?.priority ?? Priority.Low;
    bool isNewTask = task == null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isNewTask ? 'Add New Task' : 'Edit Task',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: titleController,
                      autofocus: true,
                      decoration: const InputDecoration(
                        labelText: 'Task Title',
                        hintText: ' Add Your Task',
                        // Uses the new inputDecorationTheme
                      ),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<Priority>(
                      value: priority,
                      decoration: const InputDecoration(
                        labelText: 'Priority',
                        // Uses the new inputDecorationTheme
                      ),
                      items:
                          Priority.values.map((p) {
                            return DropdownMenuItem(
                              value: p,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.circle,
                                    size: 12,
                                    color: _getPriorityColor(p),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(_getPriorityText(p)),
                                ],
                              ),
                            );
                          }).toList(),
                      onChanged: (newPriority) {
                        if (newPriority != null) {
                          setDialogState(() {
                            priority = newPriority;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text('Cancel'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final title = titleController.text.trim();
                            if (title.isNotEmpty) {
                              final taskToSave = Task(
                                id: task?.id,
                                title: title,
                                priority: priority,
                                isDone: task?.isDone ?? false,
                              );
                              _saveTask(taskToSave);
                              Navigator.of(context).pop();
                            }
                          },
                          child: const Text('Save Task'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  String _getPriorityText(Priority priority) {
    switch (priority) {
      case Priority.High:
        return 'High Priority';
      case Priority.Medium:
        return 'Medium Priority';
      case Priority.Low:
        return 'Low Priority';
    }
  }

  Color _getPriorityColor(Priority priority) {
    switch (priority) {
      case Priority.High:
        return Colors.red;
      case Priority.Medium:
        return AppColors.cardOrange; // Updated color
      case Priority.Low:
        return AppColors.cardGreen; // Updated color
    }
  }

  IconData _getPriorityIcon(Priority priority) {
    switch (priority) {
      case Priority.High:
        return Icons.keyboard_double_arrow_up_rounded;
      case Priority.Medium:
        return Icons.keyboard_arrow_up_rounded;
      case Priority.Low:
        return Icons.keyboard_double_arrow_down_rounded;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final taskDate = DateTime(date.year, date.month, date.day);

    if (taskDate == today) {
      return 'Today';
    } else if (taskDate == today.subtract(const Duration(days: 1))) {
      return 'Yesterday';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  String _getSortText() {
    switch (_currentSort) {
      case SortBy.date:
        return 'Date';
      case SortBy.priority:
        return 'Priority';
      case SortBy.title:
        return 'Title';
      case SortBy.status:
        return 'Status';
    }
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          Text(
            _allTasks.isEmpty ? 'No tasks yet' : 'No tasks found',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _allTasks.isEmpty
                ? 'Tap the + button to add your first task!'
                : 'Try adjusting your search',
            style: const TextStyle(fontSize: 14, color: Colors.black45),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTaskCard(BuildContext context, Task task) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color:
                task.isDone
                    ? Colors.green.withOpacity(0.1)
                    : _getPriorityColor(task.priority).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(
              task.isDone ? Icons.check_circle_rounded : Icons.circle_outlined,
              color:
                  task.isDone ? Colors.green : _getPriorityColor(task.priority),
              size: 18,
            ),
            onPressed: () => _toggleTaskStatus(task),
          ),
        ),
        title: Text(
          task.title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            decoration:
                task.isDone ? TextDecoration.lineThrough : TextDecoration.none,
            color: task.isDone ? Colors.grey : Colors.black87,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  _getPriorityIcon(task.priority),
                  size: 14,
                  color: _getPriorityColor(task.priority),
                ),
                const SizedBox(width: 4),
                Text(
                  _getPriorityText(task.priority),
                  style: TextStyle(
                    fontSize: 12,
                    color: _getPriorityColor(task.priority),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Text(
                  _formatDate(task.createdAt),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline_rounded, color: Colors.grey.shade500),
          onPressed: () => _deleteTask(context, task.id!),
        ),
        onTap: () => _showTaskDialog(context, task: task),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Tasks'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showTaskDialog(context),
            tooltip: 'Add New Task',
          ),
          PopupMenuButton<SortBy>(
            icon: const Icon(Icons.sort),
            onSelected: _setSort,
            tooltip: 'Sort Tasks',
            itemBuilder:
                (context) => const [
                  PopupMenuItem(
                    value: SortBy.date,
                    child: Row(
                      children: [
                        Icon(Icons.date_range, size: 20),
                        SizedBox(width: 8),
                        Text('Sort by Date'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: SortBy.priority,
                    child: Row(
                      children: [
                        Icon(Icons.priority_high, size: 20),
                        SizedBox(width: 8),
                        Text('Sort by Priority'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: SortBy.title,
                    child: Row(
                      children: [
                        Icon(Icons.sort_by_alpha, size: 20),
                        SizedBox(width: 8),
                        Text('Sort by Title'),
                      ],
                    ),
                  ),
                  PopupMenuItem(
                    value: SortBy.status,
                    child: Row(
                      children: [
                        Icon(Icons.check_circle, size: 20),
                        SizedBox(width: 8),
                        Text('Sort by Status'),
                      ],
                    ),
                  ),
                ],
          ),
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                hintText: 'Search tasks...',
                prefixIcon: Icon(Icons.search_rounded),
                // Uses the new inputDecorationTheme
              ),
            ),
          ),
          // Task Count
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Text(
                  '${_filteredTasks.length} task${_filteredTasks.length != 1 ? 's' : ''}',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black54,
                  ),
                ),
                const Spacer(),
                Text(
                  'Sorted by: ${_getSortText()}',
                  style: const TextStyle(fontSize: 12, color: Colors.black45),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          // Task List
          Expanded(
            child:
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : _filteredTasks.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 80),
                      itemCount: _filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = _filteredTasks[index];
                        return _buildTaskCard(context, task);
                      },
                    ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showTaskDialog(context),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

// --- COURSES SCREEN ---

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Course> _courses = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCourses();
  }

  void _loadCourses() async {
    setState(() => _isLoading = true);
    final courses = await _dbHelper.getCourses();
    setState(() {
      _courses = courses;
      _isLoading = false;
    });
  }

  void _saveCourse(Course course) async {
    if (course.id == null) {
      await _dbHelper.insertCourse(course);
    }
    _loadCourses();
  }

  void _deleteCourse(BuildContext context, int id) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Course'),
          content: const Text('Are you sure you want to delete this course?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete ?? false) {
      await _dbHelper.deleteCourse(id);
      _loadCourses();
    }
  }

  void _showCourseDialog(BuildContext context, {Course? course}) {
    final nameController = TextEditingController(text: course?.name ?? '');
    final codeController = TextEditingController(text: course?.code ?? '');
    final instructorController = TextEditingController(
      text: course?.instructor ?? '',
    );
    final scheduleController = TextEditingController(
      text: course?.schedule ?? '',
    );

    bool isNewCourse = course == null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isNewCourse ? 'Add New Course' : 'Edit Course',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: 'Course Name',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: codeController,
                    decoration: const InputDecoration(
                      labelText: 'Course Code',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: instructorController,
                    decoration: const InputDecoration(
                      labelText: 'Instructor',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: scheduleController,
                    decoration: const InputDecoration(
                      labelText: 'Schedule',
                      hintText: 'e.g., Mon-Wed-Fri 9:00-10:00',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          final name = nameController.text.trim();
                          final code = codeController.text.trim();
                          final instructor = instructorController.text.trim();
                          final schedule = scheduleController.text.trim();

                          if (name.isNotEmpty &&
                              code.isNotEmpty &&
                              instructor.isNotEmpty &&
                              schedule.isNotEmpty) {
                            final courseToSave = Course(
                              id: course?.id,
                              name: name,
                              code: code,
                              instructor: instructor,
                              schedule: schedule,
                            );
                            _saveCourse(courseToSave);
                            Navigator.of(context).pop();
                          }
                        },
                        child: const Text('Save Course'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCourseCard(BuildContext context, Course course) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1), // Updated color
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.school_rounded,
            color: AppColors.primaryBlue, // Updated color
          ),
        ),
        title: Text(
          course.name,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text('Code: ${course.code}'),
            Text('Instructor: ${course.instructor}'),
            Text('Schedule: ${course.schedule}'),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline_rounded, color: Colors.grey.shade500),
          onPressed: () => _deleteCourse(context, course.id!),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.school_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'No courses yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap the + button to add your first course!',
            style: TextStyle(fontSize: 14, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Courses'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showCourseDialog(context),
            tooltip: 'Add New Course',
          ),
        ],
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _courses.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: _courses.length,
                itemBuilder: (context, index) {
                  final course = _courses[index];
                  return _buildCourseCard(context, course);
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showCourseDialog(context),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

// --- NOTES SCREEN ---

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<Note> _notes = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  void _loadNotes() async {
    setState(() => _isLoading = true);
    final notes = await _dbHelper.getNotes();
    setState(() {
      _notes = notes;
      _isLoading = false;
    });
  }

  void _saveNote(Note note) async {
    if (note.id == null) {
      await _dbHelper.insertNote(note);
    } else {
      await _dbHelper.updateNote(note);
    }
    _loadNotes();
  }

  void _deleteNote(BuildContext context, int id) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Note'),
          content: const Text('Are you sure you want to delete this note?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete ?? false) {
      await _dbHelper.deleteNote(id);
      _loadNotes();
    }
  }

  void _showNoteDialog(BuildContext context, {Note? note}) {
    final titleController = TextEditingController(text: note?.title ?? '');
    final contentController = TextEditingController(text: note?.content ?? '');
    final courseController = TextEditingController(text: note?.course ?? '');

    bool isNewNote = note == null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isNewNote ? 'Add New Note' : 'Edit Note',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: titleController,
                    decoration: const InputDecoration(
                      labelText: 'Note Title',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: courseController,
                    decoration: const InputDecoration(
                      labelText: 'Course',
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: contentController,
                    maxLines: 5,
                    decoration: const InputDecoration(
                      labelText: 'Content',
                      alignLabelWithHint: true,
                      // Uses the new inputDecorationTheme
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: () {
                          final title = titleController.text.trim();
                          final content = contentController.text.trim();
                          final course = courseController.text.trim();

                          if (title.isNotEmpty &&
                              content.isNotEmpty &&
                              course.isNotEmpty) {
                            final noteToSave = Note(
                              id: note?.id,
                              title: title,
                              content: content,
                              course: course,
                            );
                            _saveNote(noteToSave);
                            Navigator.of(context).pop();
                          }
                        },
                        child: const Text('Save Note'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _buildNoteCard(BuildContext context, Note note) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.cardPurple.withOpacity(0.1), // Updated color
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.note_alt_rounded,
            color: AppColors.cardPurple, // Updated color
          ),
        ),
        title: Text(
          note.title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              note.content.length > 100
                  ? '${note.content.substring(0, 100)}...'
                  : note.content,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Text(
                  note.course,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
                const Spacer(),
                Text(
                  _formatDate(note.createdAt),
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
          ],
        ),
        trailing: IconButton(
          icon: Icon(Icons.delete_outline_rounded, color: Colors.grey.shade500),
          onPressed: () => _deleteNote(context, note.id!),
        ),
        onTap: () => _showNoteDialog(context, note: note),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.note_alt_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'No notes yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap the + button to add your first note!',
            style: TextStyle(fontSize: 14, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Notes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showNoteDialog(context),
            tooltip: 'Add New Note',
          ),
        ],
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _notes.isEmpty
              ? _buildEmptyState()
              : ListView.builder(
                padding: const EdgeInsets.only(bottom: 80),
                itemCount: _notes.length,
                itemBuilder: (context, index) {
                  final note = _notes[index];
                  return _buildNoteCard(context, note);
                },
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNoteDialog(context),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}

// --- TIMETABLE SCREEN ---

class TimetableScreen extends StatefulWidget {
  const TimetableScreen({super.key});

  @override
  State<TimetableScreen> createState() => _TimetableScreenState();
}

class _TimetableScreenState extends State<TimetableScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;
  List<TimetableEntry> _entries = [];
  bool _isLoading = true;
  final List<String> _days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
  ];

  @override
  void initState() {
    super.initState();
    _loadTimetable();
  }

  void _loadTimetable() async {
    setState(() => _isLoading = true);
    final entries = await _dbHelper.getTimetableEntries();
    setState(() {
      _entries = entries;
      _isLoading = false;
    });
  }

  void _saveEntry(TimetableEntry entry) async {
    if (entry.id == null) {
      await _dbHelper.insertTimetableEntry(entry);
    }
    _loadTimetable();
  }

  void _deleteEntry(BuildContext context, int id) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Entry'),
          content: const Text('Are you sure you want to delete this entry?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (shouldDelete ?? false) {
      await _dbHelper.deleteTimetableEntry(id);
      _loadTimetable();
    }
  }

  void _showEntryDialog(BuildContext context, {TimetableEntry? entry}) {
    final dayController = TextEditingController(text: entry?.day ?? 'Monday');
    final timeController = TextEditingController(text: entry?.time ?? '');
    final subjectController = TextEditingController(text: entry?.subject ?? '');
    final roomController = TextEditingController(text: entry?.room ?? '');
    final typeController = TextEditingController(
      text: entry?.type ?? 'Lecture',
    );

    bool isNewEntry = entry == null;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setDialogState) {
            return Dialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isNewEntry ? 'Add Timetable Entry' : 'Edit Entry',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      DropdownButtonFormField<String>(
                        value: dayController.text,
                        decoration: const InputDecoration(
                          labelText: 'Day',
                          // Uses the new inputDecorationTheme
                        ),
                        items:
                            _days.map((day) {
                              return DropdownMenuItem(
                                value: day,
                                child: Text(day),
                              );
                            }).toList(),
                        onChanged: (newDay) {
                          if (newDay != null) {
                            setDialogState(() {
                              dayController.text = newDay;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: timeController,
                        decoration: const InputDecoration(
                          labelText: 'Time',
                          hintText: 'e.g., 9:00-10:00',
                          // Uses the new inputDecorationTheme
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: subjectController,
                        decoration: const InputDecoration(
                          labelText: 'Subject',
                          // Uses the new inputDecorationTheme
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: roomController,
                        decoration: const InputDecoration(
                          labelText: 'Room',
                          // Uses the new inputDecorationTheme
                        ),
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<String>(
                        value: typeController.text,
                        decoration: const InputDecoration(
                          labelText: 'Type',
                          // Uses the new inputDecorationTheme
                        ),
                        items:
                            ['Lecture', 'Lab', 'Tutorial'].map((type) {
                              return DropdownMenuItem(
                                value: type,
                                child: Text(type),
                              );
                            }).toList(),
                        onChanged: (newType) {
                          if (newType != null) {
                            setDialogState(() {
                              typeController.text = newType;
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: () {
                              final day = dayController.text.trim();
                              final time = timeController.text.trim();
                              final subject = subjectController.text.trim();
                              final room = roomController.text.trim();
                              final type = typeController.text.trim();

                              if (day.isNotEmpty &&
                                  time.isNotEmpty &&
                                  subject.isNotEmpty &&
                                  room.isNotEmpty &&
                                  type.isNotEmpty) {
                                final entryToSave = TimetableEntry(
                                  id: entry?.id,
                                  day: day,
                                  time: time,
                                  subject: subject,
                                  room: room,
                                  type: type,
                                );
                                _saveEntry(entryToSave);
                                Navigator.of(context).pop();
                              }
                            },
                            child: const Text('Save Entry'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Color _getTypeColor(String type) {
    switch (type.toLowerCase()) {
      case 'lecture':
        return AppColors.primaryBlue; // Updated color
      case 'lab':
        return AppColors.cardGreen; // Updated color
      case 'tutorial':
        return AppColors.cardOrange; // Updated color
      default:
        return Colors.grey;
    }
  }

  Widget _buildDaySection(BuildContext context, String day) {
    final dayEntries =
        _entries.where((entry) => entry.day == day).toList()
          ..sort((a, b) => a.time.compareTo(b.time));

    if (dayEntries.isEmpty) {
      return const SizedBox.shrink();
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              day,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...dayEntries.map(
              (entry) => Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: _getTypeColor(entry.type),
                        shape: BoxShape.circle,
                      ),
                    ),
                    title: Text(
                      entry.subject,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      '${entry.time} • ${entry.room} • ${entry.type}',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: Colors.grey.shade500,
                        size: 20,
                      ),
                      onPressed: () => _deleteEntry(context, entry.id!),
                    ),
                  ),
                  if (entry != dayEntries.last)
                    Divider(height: 1, color: Colors.grey.shade200),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.schedule_rounded, size: 64, color: Colors.grey.shade300),
          const SizedBox(height: 16),
          const Text(
            'No timetable entries yet',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Tap the + button to add your first entry!',
            style: TextStyle(fontSize: 14, color: Colors.black45),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Timetable'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => _showEntryDialog(context),
            tooltip: 'Add New Entry',
          ),
        ],
      ),
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _entries.isEmpty
              ? _buildEmptyState()
              : ListView(
                padding: const EdgeInsets.only(bottom: 80),
                children:
                    _days.map((day) => _buildDaySection(context, day)).toList(),
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showEntryDialog(context),
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
