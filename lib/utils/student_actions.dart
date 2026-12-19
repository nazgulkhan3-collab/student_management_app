import 'package:flutter/material.dart';

import '../models/student.dart';
import '../screens/add_edit_student_screen.dart';
import '../screens/student_details_screen.dart';
import '../services/student_store.dart';
import '../widgets/app_message.dart';
import '../widgets/delete_dialog.dart';
import 'page_routes.dart';

// Small helper functions used by many screens, so we do not repeat code.

void openAddStudent(BuildContext context) {
  Navigator.of(context).push(fadeSlideRoute(const AddEditStudentScreen()));
}

void openEditStudent(BuildContext context, Student student) {
  Navigator.of(context)
      .push(fadeSlideRoute(AddEditStudentScreen(student: student)));
}

void openStudentDetails(BuildContext context, Student student) {
  Navigator.of(context)
      .push(fadeSlideRoute(StudentDetailsScreen(studentId: student.id)));
}

/// Shows the confirmation dialog. If the user confirms, the student is deleted.
/// Returns true when the student was really deleted.
Future<bool> deleteStudentWithConfirmation(
  BuildContext context,
  Student student,
) async {
  final confirmed = await showDeleteDialog(context, student);
  if (confirmed != true) return false;

  StudentStore.instance.deleteStudent(student.id);
  if (context.mounted) {
    showAppMessage(context, '${student.name} was deleted');
  }
  return true;
}
