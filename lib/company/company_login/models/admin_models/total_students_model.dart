class Student {
  final String name;
  final int year;
  final String id;
  final double attendance; // e.g., 89.5%
  final double cgpa;       // e.g., 8.5
  final bool active;       // true if enrolled
  final DateTime enrollmentDate;

  Student({
    required this.name,
    required this.year,
    required this.id,
    required this.attendance,
    required this.cgpa,
    required this.active,
    required this.enrollmentDate,
  });
}
