/// A simple class that describes ONE student record.
class Student {
  final String id; // unique id used to find the student later
  final String name;
  final String rollNumber;
  final String department;
  final String email;
  final DateTime createdAt; // when the record was added

  const Student({
    required this.id,
    required this.name,
    required this.rollNumber,
    required this.department,
    required this.email,
    required this.createdAt,
  });

  /// Initials shown inside the circular avatar, e.g. "Ali Khan" -> "AK".
  String get initials {
    final parts = name
        .trim()
        .split(RegExp(r'\s+'))
        .where((part) => part.isNotEmpty)
        .toList();
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  /// Makes a copy of this student with some fields changed (used by Edit).
  Student copyWith({
    String? name,
    String? rollNumber,
    String? department,
    String? email,
  }) {
    return Student(
      id: id,
      name: name ?? this.name,
      rollNumber: rollNumber ?? this.rollNumber,
      department: department ?? this.department,
      email: email ?? this.email,
      createdAt: createdAt,
    );
  }
}
