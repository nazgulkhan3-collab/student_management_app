import 'package:flutter/material.dart';

import '../services/student_store.dart';
import '../theme/app_theme.dart';
import '../utils/student_actions.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/page_container.dart';
import '../widgets/student_card.dart';

/// Shows ALL students with a search bar on top.
class StudentListScreen extends StatefulWidget {
  const StudentListScreen({super.key});

  @override
  State<StudentListScreen> createState() => _StudentListScreenState();
}

class _StudentListScreenState extends State<StudentListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  @override
  Widget build(BuildContext context) {
    final store = StudentStore.instance;
    final isSearching = _query.trim().isNotEmpty;

    return PageContainer(
      maxWidth: 900,
      child: ListenableBuilder(
        listenable: store,
        builder: (context, child) {
          final results = store.search(_query);

          Widget content;
          if (results.isEmpty) {
            content = EmptyState(
              key: const ValueKey<String>('empty'),
              icon: isSearching
                  ? Icons.search_off_rounded
                  : Icons.people_outline,
              title: isSearching ? 'No student found' : 'No students yet',
              message: isSearching
                  ? 'No student matches "${_query.trim()}". Try a different name.'
                  : 'Tap "Add Student" to create your first record.',
            );
          } else {
            content = ListView.builder(
              key: ValueKey<String>(isSearching ? 'search' : 'all'),
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final student = results[index];
                return StudentCard(
                  key: ValueKey<String>(student.id),
                  student: student,
                  index: index,
                  onTap: () => openStudentDetails(context, student),
                  onEdit: () => openEditStudent(context, student),
                  onDelete: () =>
                      deleteStudentWithConfirmation(context, student),
                );
              },
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'All Students',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.navy,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${store.totalStudents} students in total',
                style: const TextStyle(color: AppTheme.greyText),
              ),
              const SizedBox(height: 16),
              CustomSearchBar(
                controller: _searchController,
                onChanged: (value) => setState(() => _query = value),
                onClear: _clearSearch,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  child: content,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
