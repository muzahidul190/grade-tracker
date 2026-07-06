import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:student_grade_tracker/main.dart';
import 'package:student_grade_tracker/models/subject.dart';
import 'package:student_grade_tracker/providers/grade_tracker_provider.dart';

void main() {
  test('Subject calculates grade from private mark field', () {
    expect(Subject(name: 'Math', mark: 85).grade, 'A');
    expect(Subject(name: 'English', mark: 70).grade, 'B');
    expect(Subject(name: 'Science', mark: 55).grade, 'C');
    expect(Subject(name: 'History', mark: 40).grade, 'F');
  });

  testWidgets('adds a subject and updates summary live', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GradeTrackerProvider(),
        child: const GradeTrackerApp(),
      ),
    );

    await tester.enterText(find.byType(TextFormField).first, 'Physics');
    await tester.enterText(find.byType(TextFormField).last, '90');
    await tester.tap(find.text('Save subject'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Summary'));
    await tester.pumpAndSettle();

    expect(find.text('Total subjects'), findsOneWidget);
    expect(find.text('Average mark'), findsOneWidget);
    expect(find.text('Overall grade'), findsOneWidget);
    expect(find.text('90.0'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
  });

  testWidgets('validates required name and mark range', (tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GradeTrackerProvider(),
        child: const GradeTrackerApp(),
      ),
    );

    await tester.enterText(find.byType(TextFormField).last, '120');
    await tester.tap(find.text('Save subject'));
    await tester.pumpAndSettle();

    expect(find.text('Subject name is required'), findsOneWidget);
    expect(find.text('Mark must be between 0 and 100'), findsOneWidget);
  });
}
