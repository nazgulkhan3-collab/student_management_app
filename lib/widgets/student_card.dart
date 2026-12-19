import 'package:flutter/material.dart';

import '../models/student.dart';
import '../theme/app_theme.dart';
import 'fade_slide_in.dart';
import 'student_avatar.dart';

/// Displays a student's summary card (name, roll number, department, email)
/// with hover elevation, tap-to-view details, and quick edit/delete actions.
class StudentCard extends StatefulWidget {
  final Student student;
  final int index; // position in the list, used to stagger the animation
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const StudentCard({
    super.key,
    required this.student,
    required this.index,
    required this.onTap,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<StudentCard> createState() => _StudentCardState();
}

class _StudentCardState extends State<StudentCard> {
  bool _hovering = false; // true while the mouse is over the card (web)

  @override
  Widget build(BuildContext context) {
    final student = widget.student;
    final step = widget.index > 6 ? 6 : widget.index;

    return FadeSlideIn(
      duration: Duration(milliseconds: 350 + step * 90),
      offset: const Offset(40, 0),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          onEnter: (_) => setState(() => _hovering = true),
          onExit: (_) => setState(() => _hovering = false),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            // On hover the card lifts up a little and the shadow grows.
            transform: Matrix4.translationValues(0, _hovering ? -3.0 : 0.0, 0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: _hovering ? AppTheme.hoverShadow : AppTheme.softShadow,
              border: Border.all(
                color: _hovering ? AppTheme.lightBlue : Colors.transparent,
                width: 1.5,
              ),
            ),
            child: Material(
              type: MaterialType.transparency,
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: widget.onTap,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      StudentAvatar(student: student, radius: 28),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              student.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppTheme.navy,
                              ),
                            ),
                            const SizedBox(height: 6),
                            _InfoLine(
                              icon: Icons.badge_outlined,
                              text: 'Roll No: ${student.rollNumber}',
                            ),
                            _InfoLine(
                              icon: Icons.school_outlined,
                              text: student.department,
                            ),
                            _InfoLine(
                              icon: Icons.email_outlined,
                              text: student.email,
                            ),
                          ],
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Edit',
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.edit_outlined),
                            color: AppTheme.blue,
                            onPressed: widget.onEdit,
                          ),
                          IconButton(
                            tooltip: 'Delete',
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.delete_outline_rounded),
                            color: AppTheme.danger,
                            onPressed: widget.onDelete,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One small line with an icon and some grey text.
class _InfoLine extends StatelessWidget {
  final IconData icon;
  final String text;

  const _InfoLine({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 3),
      child: Row(
        children: [
          Icon(icon, size: 15, color: AppTheme.greyText),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: AppTheme.greyText),
            ),
          ),
        ],
      ),
    );
  }
}
