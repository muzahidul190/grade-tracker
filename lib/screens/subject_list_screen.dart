import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/grade_tracker_provider.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tracker = context.watch<GradeTrackerProvider>();
    final colorScheme = Theme.of(context).colorScheme;

    if (tracker.subjects.isEmpty) {
      return Center(
        child: Text(
          'No subjects added yet',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tracker.subjects.length,
      itemBuilder: (context, index) {
        final subject = tracker.subjects[index];

        return Dismissible(
          key: ValueKey('${subject.name}-${subject.mark}-$index'),
          direction: DismissDirection.endToStart,
          background: ColoredBox(
            color: colorScheme.errorContainer,
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.only(right: 20),
                child: Icon(
                  Icons.delete_outline,
                  color: colorScheme.onErrorContainer,
                ),
              ),
            ),
          ),
          onDismissed: (_) =>
              context.read<GradeTrackerProvider>().deleteSubject(index),
          child: Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: colorScheme.primaryContainer,
                foregroundColor: colorScheme.onPrimaryContainer,
                child: Text(subject.grade),
              ),
              title: Text(subject.name),
              subtitle: Text('Mark: ${subject.mark}'),
              trailing: Text(
                'Grade ${subject.grade}',
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
          ),
        );
      },
    );
  }
}
