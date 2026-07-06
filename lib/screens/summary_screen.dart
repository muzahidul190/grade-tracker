import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/grade_tracker_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tracker = context.watch<GradeTrackerProvider>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _SummaryTile(
          icon: Icons.library_books_outlined,
          title: 'Total subjects',
          value: tracker.totalSubjects.toString(),
        ),
        _SummaryTile(
          icon: Icons.done_all_outlined,
          title: 'Passing subjects',
          value: tracker.passingSubjects.length.toString(),
        ),
        _SummaryTile(
          icon: Icons.query_stats,
          title: 'Average mark',
          value: tracker.averageMark.toStringAsFixed(1),
        ),
        _SummaryTile(
          icon: Icons.school_outlined,
          title: 'Overall grade',
          value: tracker.overallGrade,
        ),
      ],
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: colorScheme.primary),
        title: Text(title),
        trailing: Text(value, style: Theme.of(context).textTheme.headlineSmall),
      ),
    );
  }
}
