import 'package:flutter/material.dart';

import '../models/student.dart';

/// Circular avatar showing the student's initials.
class StudentAvatar extends StatelessWidget {
  final Student student;
  final double radius;

  const StudentAvatar({super.key, required this.student, this.radius = 28});

  static const List<Color> _colors = [
    Color(0xFF2563EB),
    Color(0xFF0EA5E9),
    Color(0xFF142B4A),
    Color(0xFF4F46E5),
    Color(0xFF0891B2),
    Color(0xFF3B82F6),
  ];

  @override
  Widget build(BuildContext context) {
    // The same student always gets the same color.
    final color = _colors[student.id.hashCode.abs() % _colors.length];
    return CircleAvatar(
      radius: radius,
      backgroundColor: color,
      child: Text(
        student.initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          fontSize: radius * 0.7,
        ),
      ),
    );
  }
}
