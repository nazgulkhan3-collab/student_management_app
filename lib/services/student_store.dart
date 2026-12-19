import 'package:flutter/foundation.dart';

import '../models/student.dart';

/// Keeps all student records in memory (no database).
///
/// It extends ChangeNotifier. Whenever we add, edit or delete a student we call
/// notifyListeners(), and every screen that listens to the store rebuilds
/// automatically. That is how the dashboard statistics stay up to date.
class StudentStore extends ChangeNotifier {
  StudentStore._(); // private constructor -> only one store exists

  /// The single shared store used by the whole app.
  static final StudentStore instance = StudentStore._();

  // Newest students are kept at the beginning of the list.
  final List<Student> _students = _createSampleStudents();

  static List<Student> _createSampleStudents() {
    final now = DateTime.now();
    Student make(int n, String name, String roll, String dept, String email) {
      return Student(
        id: 'sample_$n',
        name: name,
        rollNumber: roll,
        department: dept,
        email: email,
        createdAt: now.subtract(Duration(days: n + 1)),
      );
    }

    return [
      make(1, 'Ayesha Malik', 'CS-2024-001', 'Computer Science',
          'ayesha.malik@example.com'),
      make(2, 'Hamza Ali', 'SE-2024-014', 'Software Engineering',
          'hamza.ali@example.com'),
      make(3, 'Fatima Noor', 'EE-2023-022', 'Electrical Engineering',
          'fatima.noor@example.com'),
      make(4, 'Usman Tariq', 'BA-2024-007', 'Business Administration',
          'usman.tariq@example.com'),
      make(5, 'Zainab Iqbal', 'MT-2023-031', 'Mathematics',
          'zainab.iqbal@example.com'),
      make(6, 'Bilal Ahmed', 'CS-2024-018', 'Computer Science',
          'bilal.ahmed@example.com'),
      make(7, 'Sana Rashid', 'ED-2023-009', 'Education',
          'sana.rashid@example.com'),
    ];
  }

  // ---------- Reading data ----------

  List<Student> get students => List.unmodifiable(_students);

  int get totalStudents => _students.length;

  /// How many different departments exist.
  int get departmentCount =>
      _students.map((s) => s.department.trim().toLowerCase()).toSet().length;

  /// Students added today (during this session).
  int get addedTodayCount {
    final now = DateTime.now();
    return _students
        .where((s) =>
            s.createdAt.year == now.year &&
            s.createdAt.month == now.month &&
            s.createdAt.day == now.day)
        .length;
  }

  /// The 3 newest students (shown on the dashboard).
  List<Student> get recentStudents => _students.take(3).toList();

  Student? findById(String id) {
    for (final student in _students) {
      if (student.id == id) return student;
    }
    return null;
  }

  /// Search by name while typing. An empty query returns everyone.
  List<Student> search(String query) {
    final text = query.trim().toLowerCase();
    if (text.isEmpty) return students;
    return _students
        .where((s) => s.name.toLowerCase().contains(text))
        .toList();
  }

  /// True if another student already uses this roll number.
  /// [excludeId] lets us ignore the student we are currently editing.
  bool rollNumberExists(String rollNumber, {String? excludeId}) {
    final text = rollNumber.trim().toLowerCase();
    return _students.any(
      (s) => s.rollNumber.trim().toLowerCase() == text && s.id != excludeId,
    );
  }

  // ---------- Changing data ----------

  String generateId() => DateTime.now().microsecondsSinceEpoch.toString();

  void addStudent(Student student) {
    _students.insert(0, student);
    notifyListeners();
  }

  void updateStudent(Student updated) {
    final index = _students.indexWhere((s) => s.id == updated.id);
    if (index == -1) return;
    _students[index] = updated;
    notifyListeners();
  }

  void deleteStudent(String id) {
    _students.removeWhere((s) => s.id == id);
    notifyListeners();
  }
}
