// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension SubjectsScreen on _HomeState {
  List<Widget> subjectsScreen() {
    final tasks = allTasks;
    return [
      for (final s in db['subjects']!) ...[
        row('subjects', s, s['name'], '${s['teacher'] ?? ''}\n${s['notes'] ?? ''}'),
        ExpansionTile(title: Text('${s['name']} assignments'), children: [...tasks.where((t) => t['subject'] == s['id']).map(task)]),
      ],
    ];
  }
}
