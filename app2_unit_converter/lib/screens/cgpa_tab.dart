import 'package:flutter/material.dart';

import '../calc.dart';

class CgpaTab extends StatefulWidget {
  const CgpaTab({super.key});

  @override
  State<CgpaTab> createState() => _CgpaTabState();
}

class _CgpaTabState extends State<CgpaTab> with AutomaticKeepAliveClientMixin {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final units = TextEditingController();
  final courses = <Course>[];
  String grade = 'A';

  @override
  bool get wantKeepAlive => true;

  @override
  void dispose() {
    name.dispose();
    units.dispose();
    super.dispose();
  }

  void addCourse() {
    if (!formKey.currentState!.validate()) return;
    setState(() {
      courses.add(
        Course(name.text.trim(), int.parse(units.text.trim()), grade),
      );
    });
    name.clear();
    units.clear();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text(
              'GPA: ${gpa(courses).toStringAsFixed(2)} / 5.00',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ),
        ),
        const SizedBox(height: 16),
        Form(
          key: formKey,
          child: Column(
            children: [
              TextFormField(
                controller: name,
                decoration: const InputDecoration(labelText: 'Course code'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a course code'
                    : null,
              ),
              TextFormField(
                controller: units,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Credit units'),
                validator: (value) {
                  final number = int.tryParse(value?.trim() ?? '');
                  if (number == null || number < 1 || number > 10) {
                    return 'Enter a whole number from 1 to 10';
                  }
                  return null;
                },
              ),
              DropdownButtonFormField<String>(
                initialValue: grade,
                decoration: const InputDecoration(labelText: 'Grade'),
                items: [
                  for (final letter in gradePoints.keys)
                    DropdownMenuItem(value: letter, child: Text(letter)),
                ],
                onChanged: (value) => setState(() => grade = value!),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: addCourse,
                icon: const Icon(Icons.add),
                label: const Text('Add course'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        for (final course in courses)
          Card(
            child: ListTile(
              title: Text(course.name),
              subtitle: Text('${course.units} units • Grade ${course.grade}'),
              trailing: IconButton(
                tooltip: 'Remove course',
                icon: const Icon(Icons.delete),
                onPressed: () => setState(() => courses.remove(course)),
              ),
            ),
          ),
      ],
    );
  }
}
