// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension ProgressScreen on _HomeState {
  List<Widget> progressScreen() {
    final tasks = allTasks;
    final done = doneCount;
    final week = weekLogs;
    final perDay = [for (var i = 0; i < 7; i++) hours(week.where((l) => DateTime.parse(l['date']).weekday == i + 1))];
    final top = perDay.fold(1.0, (a, b) => a > b ? a : b);
    return [
      heading('This week: ${hours(week).toStringAsFixed(1)} hours in ${week.length} sessions'),
      Text('Days studied: ${perDay.where((h) => h > 0).length} of 7. Assignments completed overall: $done.'),
      for (var i = 0; i < 7; i++) bar('${days[i]}: ${perDay[i].toStringAsFixed(1)} h', perDay[i] / top, Colors.teal),
      heading('Subject progress'),
      for (final s in db['subjects']!)
        () {
          final mine = tasks.where((t) => t['subject'] == s['id']);
          final finished = mine.where((t) => t['status'] == 'Completed').length;
          final h = hours(week.where((l) => l['subject'] == s['id']));
          return bar('${s['name']}: $finished/${mine.length} assignments, ${h.toStringAsFixed(1)} h', mine.isEmpty ? 0 : finished / mine.length, colour(s['id']));
        }(),
      heading('Completed sessions'),
      for (final l in sorted('logs', 'date').reversed)
        row('logs', l, '${name(l['subject'])}, ${l['minutes']} min', '${date(l['date'])}  ${l['topic'] ?? ''}'),
    ];
  }
}
