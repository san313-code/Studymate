// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension DashboardScreen on _HomeState {
  List<Widget> dashboardScreen() {
    final now = DateTime.now();
    final today = todayDate;
    final tasks = allTasks;
    final open = openTasks;
    final done = doneCount;
    final overall = tasks.isEmpty ? 0.0 : done / tasks.length;
    final exams = upcomingExams;
    final late = open.where((t) => DateTime.parse(t['due']).isBefore(today)).length;
    final soon = open.where((t) => DateTime.parse(t['due']).difference(today).inDays.clamp(0, 2) == DateTime.parse(t['due']).difference(today).inDays).length;
    return [
      if (late > 0 || soon > 0)
        Card(color: Theme.of(context).colorScheme.errorContainer, child: ListTile(title: Text('Overdue: $late. Due within 2 days: $soon.'))),
      Wrap(spacing: 8, children: [
        for (final a in const [['tasks', 'Add assignment'], ['exams', 'Add exam'], ['classes', 'Add session']])
          FilledButton.tonal(onPressed: () => edit(a[0]), child: Text(a[1])),
        FilledButton(onPressed: () => setState(() => page = 5), child: const Text('Study now')),
      ]),
      bar('Assignments completed: $done of ${tasks.length}', overall, Colors.teal),
      heading("Today's sessions"),
      ...sorted('classes', 'start').where((c) => c['day'] == days[now.weekday - 1]).map(lesson),
      heading('Upcoming assignments'),
      ...open.take(5).map(task),
      heading('Upcoming examinations'),
      ...exams.take(3).map(exam),
    ];
  }
}
