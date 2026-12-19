import 'package:flutter/material.dart';

import '../models/student.dart';
import '../services/student_store.dart';
import '../theme/app_theme.dart';
import '../widgets/app_message.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/pressable_scale.dart';

/// One screen for BOTH adding and editing.
///  - [student] == null  -> "Add" mode (empty form)
///  - [student] != null  -> "Edit" mode (form filled with the student's data)
class AddEditStudentScreen extends StatefulWidget {
  final Student? student;

  const AddEditStudentScreen({super.key, this.student});

  @override
  State<AddEditStudentScreen> createState() => _AddEditStudentScreenState();
}

class _AddEditStudentScreenState extends State<AddEditStudentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _store = StudentStore.instance;

  late final TextEditingController _nameController;
  late final TextEditingController _rollController;
  late final TextEditingController _departmentController;
  late final TextEditingController _emailController;

  bool get _isEditing => widget.student != null;

  @override
  void initState() {
    super.initState();
    final student = widget.student;
    _nameController = TextEditingController(text: student?.name ?? '');
    _rollController = TextEditingController(text: student?.rollNumber ?? '');
    _departmentController =
        TextEditingController(text: student?.department ?? '');
    _emailController = TextEditingController(text: student?.email ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _rollController.dispose();
    _departmentController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // ---------- Validation ----------
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the student name';
    }
    return null;
  }

  String? _validateRoll(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the roll number';
    }
    // Prevent duplicates (ignore the student we are editing).
    if (_store.rollNumberExists(value, excludeId: widget.student?.id)) {
      return 'This roll number already exists';
    }
    return null;
  }

  String? _validateDepartment(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the department';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter the email address';
    }
    final emailPattern = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    if (!emailPattern.hasMatch(value.trim())) {
      return 'Please enter a valid email (e.g. name@example.com)';
    }
    return null;
  }

  // ---------- Save ----------
  void _save() {
    // validate() runs every validator and shows the error messages.
    if (!_formKey.currentState!.validate()) return;

    final name = _nameController.text.trim();
    final roll = _rollController.text.trim();
    final department = _departmentController.text.trim();
    final email = _emailController.text.trim();

    if (_isEditing) {
      _store.updateStudent(widget.student!.copyWith(
        name: name,
        rollNumber: roll,
        department: department,
        email: email,
      ));
      showAppMessage(context, 'Student updated successfully');
    } else {
      _store.addStudent(Student(
        id: _store.generateId(),
        name: name,
        rollNumber: roll,
        department: department,
        email: email,
        createdAt: DateTime.now(),
      ));
      showAppMessage(context, 'Student added successfully');
    }

    Navigator.of(context).pop(); // go back to the previous screen
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? 'Edit Student' : 'Add Student')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              // The form slides up and fades in when the screen opens.
              child: FadeSlideIn(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildHeading(),
                    const SizedBox(height: 20),
                    _buildFormCard(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeading() {
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            gradient: AppTheme.headerGradient,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            _isEditing
                ? Icons.edit_rounded
                : Icons.person_add_alt_1_rounded,
            color: Colors.white,
            size: 28,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _isEditing ? 'Update Student Details' : 'New Student Details',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                _isEditing
                    ? 'Change the information and save.'
                    : 'Fill in the form to add a new student.',
                style: const TextStyle(color: AppTheme.greyText),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: AppTheme.softShadow,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CustomTextField(
              controller: _nameController,
              label: 'Student Name',
              hint: 'e.g. Ayesha Malik',
              icon: Icons.person_outline_rounded,
              validator: _validateName,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _rollController,
              label: 'Roll Number',
              hint: 'e.g. CS-2024-001',
              icon: Icons.badge_outlined,
              validator: _validateRoll,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _departmentController,
              label: 'Department',
              hint: 'e.g. Computer Science',
              icon: Icons.school_outlined,
              validator: _validateDepartment,
            ),
            const SizedBox(height: 16),
            CustomTextField(
              controller: _emailController,
              label: 'Email Address',
              hint: 'e.g. name@example.com',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.done,
              validator: _validateEmail,
              onFieldSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: PressableScale(
                    child: FilledButton.icon(
                      onPressed: _save,
                      icon: const Icon(Icons.check_rounded),
                      label: Text(_isEditing ? 'Update Student' : 'Save Student'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
