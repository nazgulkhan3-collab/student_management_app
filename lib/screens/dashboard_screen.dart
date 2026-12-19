import 'package:flutter/material.dart';

import '../models/student.dart';
import '../services/student_store.dart';
import '../theme/app_theme.dart';
import '../utils/student_actions.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/fade_slide_in.dart';
import '../widgets/page_container.dart';
import '../widgets/pressable_scale.dart';
import '../widgets/statistics_card.dart';
import '../widgets/student_card.dart';

/// The main screen: welcome header, statistics, search and recent students.
class DashboardScreen extends StatefulWidget {
  final VoidCallback onViewAll; // switches to the "All Students" page

  const DashboardScreen({super.key, required this.onViewAll});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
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

    // Fade the whole dashboard in when it opens.
    return FadeSlideIn(
      duration: const Duration(milliseconds: 600),
      offset: Offset.zero,
      // ListenableBuilder rebuilds this part whenever the store changes.
      child: ListenableBuilder(
        listenable: store,
        builder: (context, child) {
          return PageContainer(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 96),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 20),
                  _buildStatistics(store),
                  const SizedBox(height: 28),
                  _buildStudentSection(store),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ---------- Welcome header ----------
  Widget _buildHeader() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppTheme.headerGradient,
          boxShadow: AppTheme.softShadow,
        ),
        child: Stack(
          children: [
            // Decorative circles in the background
            Positioned(
              right: -30,
              top: -40,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.06),
                ),
              ),
            ),
            Positioned(
              right: 80,
              bottom: -60,
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withValues(alpha: 0.05),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final showButton = constraints.maxWidth >= 600;
                  return Row(
                    children: [
                      Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(
                          Icons.school_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Student Management App',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Welcome back!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Add, search and manage your students easily.',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (showButton) ...[
                        const SizedBox(width: 16),
                        PressableScale(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: AppTheme.navy,
                            ),
                            onPressed: () => openAddStudent(context),
                            icon: const Icon(Icons.person_add_alt_1_rounded),
                            label: const Text('Add Student'),
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- Statistics cards ----------
  Widget _buildStatistics(StudentStore store) {
    final total = StatisticsCard(
      title: 'Total Students',
      value: store.totalStudents,
      icon: Icons.groups_rounded,
      isPrimary: true,
      index: 0,
    );
    final departments = StatisticsCard(
      title: 'Departments',
      value: store.departmentCount,
      icon: Icons.account_balance_rounded,
      index: 1,
    );
    final addedToday = StatisticsCard(
      title: 'Added Today',
      value: store.addedTodayCount,
      icon: Icons.person_add_alt_1_rounded,
      index: 2,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        // Wide: all three cards in one row. Narrow: big card, then two small.
        if (constraints.maxWidth >= 640) {
          return Row(
            children: [
              Expanded(child: total),
              const SizedBox(width: 16),
              Expanded(child: departments),
              const SizedBox(width: 16),
              Expanded(child: addedToday),
            ],
          );
        }
        return Column(
          children: [
            total,
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: departments),
                const SizedBox(width: 12),
                Expanded(child: addedToday),
              ],
            ),
          ],
        );
      },
    );
  }

  // ---------- Search + recent students ----------
  Widget _buildStudentSection(StudentStore store) {
    final isSearching = _query.trim().isNotEmpty;
    final List<Student> students =
        isSearching ? store.search(_query) : store.recentStudents;

    Widget content;
    if (students.isEmpty) {
      content = EmptyState(
        key: ValueKey<String>(isSearching ? 'no-results' : 'no-students'),
        icon: isSearching ? Icons.search_off_rounded : Icons.people_outline,
        title: isSearching ? 'No student found' : 'No students yet',
        message: isSearching
            ? 'No student matches "${_query.trim()}". Try a different name.'
            : 'Tap "Add Student" to create your first record.',
      );
    } else {
      content = Column(
        key: ValueKey<String>(
            isSearching ? 'search-${students.length}' : 'recent'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < students.length; i++)
            StudentCard(
              key: ValueKey<String>(students[i].id),
              student: students[i],
              index: i,
              onTap: () => openStudentDetails(context, students[i]),
              onEdit: () => openEditStudent(context, students[i]),
              onDelete: () =>
                  deleteStudentWithConfirmation(context, students[i]),
            ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Student Management',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppTheme.navy,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Search, view and manage student records.',
          style: TextStyle(color: AppTheme.greyText),
        ),
        const SizedBox(height: 14),
        CustomSearchBar(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          onClear: _clearSearch,
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                isSearching
                    ? 'Search Results (${students.length})'
                    : 'Recent Students',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppTheme.navy,
                ),
              ),
            ),
            TextButton(
              onPressed: widget.onViewAll,
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('View All Students'),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 18),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Smoothly switches between the results / empty message.
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: content,
        ),
      ],
    );
  }
}
