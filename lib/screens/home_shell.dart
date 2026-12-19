import 'package:flutter/material.dart';

import '../utils/student_actions.dart';
import '../widgets/app_sidebar.dart';
import 'dashboard_screen.dart';
import 'student_list_screen.dart';

/// The main frame of the app. It decides the layout:
///  - Wide screens (web): a sidebar on the left.
///  - Small screens (phones): top app bar, bottom navigation and a + button.
/// It also switches between the Dashboard and the Student List.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  static const double _wideBreakpoint = 900;

  int _selectedIndex = 0; // 0 = Dashboard, 1 = All Students

  void _selectPage(int index) {
    setState(() => _selectedIndex = index);
  }

  /// The current page, with a smooth fade when it changes.
  Widget _buildPage() {
    final Widget page = _selectedIndex == 0
        ? DashboardScreen(onViewAll: () => _selectPage(1))
        : const StudentListScreen();

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: KeyedSubtree(key: ValueKey<int>(_selectedIndex), child: page),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= _wideBreakpoint;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            AppSidebar(
              selectedIndex: _selectedIndex,
              onSelect: _selectPage,
              onAddStudent: () => openAddStudent(context),
            ),
            Expanded(child: _buildPage()),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.school_rounded, color: Colors.white),
            const SizedBox(width: 10),
            Text(_selectedIndex == 0 ? 'Dashboard' : 'All Students'),
          ],
        ),
      ),
      body: _buildPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectPage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline_rounded),
            selectedIcon: Icon(Icons.people_alt_rounded),
            label: 'Students',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => openAddStudent(context),
        icon: const Icon(Icons.person_add_alt_1_rounded),
        label: const Text('Add Student'),
      ),
    );
  }
}
