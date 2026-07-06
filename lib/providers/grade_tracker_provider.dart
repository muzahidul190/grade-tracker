import 'package:flutter/material.dart';

import '../models/subject.dart';

class GradeTrackerProvider extends ChangeNotifier {
  final List<Subject> _subjects = [];
  int _currentIndex = 0;
  ThemeMode _themeMode = ThemeMode.light;

  List<Subject> get subjects => List.unmodifiable(_subjects);

  int get currentIndex => _currentIndex;

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  int get totalSubjects => _subjects.length;

  List<Subject> get passingSubjects {
    return _subjects.where((subject) => subject.mark >= 50).toList();
  }

  double get averageMark {
    if (_subjects.isEmpty) {
      return 0;
    }

    final total = _subjects
        .map((subject) => subject.mark)
        .reduce((value, element) => value + element);
    return total / _subjects.length;
  }

  String get overallGrade {
    final average = averageMark;
    if (average >= 80) {
      return 'A';
    }
    if (average >= 65) {
      return 'B';
    }
    if (average >= 50) {
      return 'C';
    }
    return 'F';
  }

  void addSubject(String name, int mark) {
    _subjects.add(Subject(name: name, mark: mark));
    notifyListeners();
  }

  void deleteSubject(int index) {
    if (index < 0 || index >= _subjects.length) {
      return;
    }

    _subjects.removeAt(index);
    notifyListeners();
  }

  void changeTab(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void toggleTheme() {
    _themeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}
