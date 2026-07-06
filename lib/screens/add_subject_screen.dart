import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/grade_tracker_provider.dart';

class AddSubjectScreen extends StatelessWidget {
  const AddSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: _AddSubjectForm(),
    );
  }
}

class _AddSubjectForm extends StatefulWidget {
  const _AddSubjectForm();

  @override
  State<_AddSubjectForm> createState() => _AddSubjectFormState();
}

class _AddSubjectFormState extends State<_AddSubjectForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _markController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _markController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Enter a subject and mark', style: textTheme.titleLarge),
          const SizedBox(height: 16),
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Subject name',
              prefixIcon: Icon(Icons.menu_book_outlined),
            ),
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Subject name is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _markController,
            decoration: const InputDecoration(
              labelText: 'Mark',
              prefixIcon: Icon(Icons.percent),
            ),
            keyboardType: TextInputType.number,
            validator: (value) {
              final mark = int.tryParse(value ?? '');
              if (mark == null) {
                return 'Enter a valid mark';
              }
              if (mark < 0 || mark > 100) {
                return 'Mark must be between 0 and 100';
              }
              return null;
            },
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: () => _submit(context),
            icon: const Icon(Icons.save_outlined),
            label: const Text('Save subject'),
          ),
        ],
      ),
    );
  }

  void _submit(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<GradeTrackerProvider>().addSubject(
      _nameController.text.trim(),
      int.parse(_markController.text.trim()),
    );
    _nameController.clear();
    _markController.clear();
    FocusScope.of(context).unfocus();
  }
}
