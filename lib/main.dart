import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/grade_tracker_provider.dart';
import 'screens/add_subject_screen.dart';
import 'screens/subject_list_screen.dart';
import 'screens/summary_screen.dart';
import 'theme/app_themes.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => GradeTrackerProvider(),
      child: const GradeTrackerApp(),
    ),
  );
}

class GradeTrackerApp extends StatelessWidget {
  const GradeTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GradeTrackerProvider>(
      builder: (context, tracker, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Student Grade Tracker',
          theme: AppThemes.light,
          darkTheme: AppThemes.dark,
          themeMode: tracker.themeMode,
          home: const GradeTrackerHome(),
        );
      },
    );
  }
}

class GradeTrackerHome extends StatelessWidget {
  const GradeTrackerHome({super.key});

  static const _screens = [
    AddSubjectScreen(),
    SubjectListScreen(),
    SummaryScreen(),
  ];

  static const _titles = ['Add Subject', 'Subject List', 'Summary'];

  @override
  Widget build(BuildContext context) {
    final tracker = context.watch<GradeTrackerProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[tracker.currentIndex]),
        actions: [
          IconButton(
            tooltip: tracker.isDarkMode ? 'Use light theme' : 'Use dark theme',
            onPressed: tracker.toggleTheme,
            icon: Icon(tracker.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: _screens[tracker.currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: tracker.currentIndex,
        onTap: tracker.changeTab,
        selectedItemColor: colorScheme.primary,
        unselectedItemColor: colorScheme.onSurfaceVariant,
        backgroundColor: colorScheme.surface,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle_outline),
            activeIcon: Icon(Icons.add_circle),
            label: 'Add',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt_outlined),
            activeIcon: Icon(Icons.list_alt),
            label: 'Subjects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.assessment_outlined),
            activeIcon: Icon(Icons.assessment),
            label: 'Summary',
          ),
        ],
      ),
    );
  }
}
