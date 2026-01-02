import 'package:educourse/AdminLogin/model/admin/total_students_model.dart';
import 'package:flutter/foundation.dart';

class TotalStudentsController extends ChangeNotifier {
  // Department data with sample students (replace/add your own data)
  final Map<String, List<Student>> _studentsByDept = {
    'Computer Science': [
      Student(
        name: 'Alice',
        year: 1,
        id: 'CS101',
        attendance: 93.1,
        cgpa: 8.6,
        active: true,
        enrollmentDate: DateTime(2025, 6, 12),
      ),
      Student(
        name: 'Bob',
        year: 2,
        id: 'CS102',
        attendance: 87.3,
        cgpa: 7.9,
        active: true,
        enrollmentDate: DateTime(2024, 7, 22),
      ),
    ],
    'Information Technology': [
      Student(
        name: 'Charlie',
        year: 1,
        id: 'IT101',
        attendance: 88.4,
        cgpa: 8.1,
        active: true,
        enrollmentDate: DateTime(2025, 6, 15),
      ),
    ],
    'ENTC': [
      Student(
        name: 'Dana',
        year: 3,
        id: 'E301',
        attendance: 85.2,
        cgpa: 7.5,
        active: false,
        enrollmentDate: DateTime(2023, 6, 18),
      ),
    ],
  };

  // For expand/collapse state by department
  final Map<String, bool> expandedDept = {
    'Computer Science': false,
    'Information Technology': false,
    'ENTC': false,
  };

  // Getter: Returns map, sorted by year within each department (lowest to highest)
  Map<String, List<Student>> get studentsByDept {
    final sortedMap = <String, List<Student>>{};
    _studentsByDept.forEach((dept, students) {
      final sortedList = List<Student>.from(students)
        ..sort((a, b) => a.year.compareTo(b.year));
      sortedMap[dept] = sortedList;
    });
    return sortedMap;
  }

  // Toggle expand/collapse for a department panel
  void toggleDepartmentExpansion(String dept) {
    expandedDept[dept] = !(expandedDept[dept] ?? false);
    notifyListeners();
  }

  // --- Dynamic Filtering API for UI ---

  // Get students filtered by selected department/year (null means all)
  List<Student> filterStudents({String? department, int? year}) {
    List<Student> students;
    if (department == null) {
      students = _studentsByDept.values.expand((e) => e).toList();
    } else {
      students = _studentsByDept[department] ?? [];
    }
    if (year != null) {
      students = students.where((s) => s.year == year).toList();
    }
    return students;
  }

  Map<String, double> getPieData({String? department, int? year}) {
    // If all depts, show branch distribution, else only selected
    final Map<String, double> pieData = {};
    if (department == null) {
      _studentsByDept.forEach((dept, list) {
        if (year == null) {
          pieData[dept] = list.length.toDouble();
        } else {
          pieData[dept] = list.where((s) => s.year == year).length.toDouble();
        }
      });
    } else {
      pieData[department] =
          filterStudents(department: department, year: year).length.toDouble();
    }
    return pieData;
  }

  // --- Statistics based on filtered students ---

  int totalStudents({String? department, int? year}) =>
      filterStudents(department: department, year: year).length;

  int activeStudents({String? department, int? year}) =>
      filterStudents(
        department: department,
        year: year,
      ).where((s) => s.active).length;

  int inactiveStudents({String? department, int? year}) =>
      totalStudents(department: department, year: year) -
      activeStudents(department: department, year: year);

  int newEnrollments({String? department, int? year}) {
    DateTime thisMonthStart = DateTime(
      DateTime.now().year,
      DateTime.now().month,
    );
    return filterStudents(
      department: department,
      year: year,
    ).where((s) => s.enrollmentDate.isAfter(thisMonthStart)).length;
  }

  double averageAttendance({String? department, int? year}) {
    final students = filterStudents(department: department, year: year);
    if (students.isEmpty) return 0;
    return students.map((s) => s.attendance).reduce((a, b) => a + b) /
        students.length;
  }

  double averageCgpa({String? department, int? year}) {
    final students = filterStudents(department: department, year: year);
    if (students.isEmpty) return 0;
    return students.map((s) => s.cgpa).reduce((a, b) => a + b) /
        students.length;
  }
}
