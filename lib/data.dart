// ignore_for_file: invalid_use_of_protected_member
part of 'main.dart';

extension Data on _HomeState {
  void save() {
    setState(() {});
    prefs?.setString('studymate', jsonEncode(db));
  }

  Item? subject(String? id) {
    for (final s in db['subjects']!) {
      if (s['id'] == id) return s;
    }
    return null;
  }

  String name(String? id) => subject(id)?['name'] ?? 'No subject';
  Color colour(String? id) => colours[subject(id)?['colour']] ?? Colors.grey;
  String date(String iso) => MaterialLocalizations.of(context).formatMediumDate(DateTime.parse(iso));

  DateTime get todayDate {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  List<Item> get weekLogs {
    final n = DateTime.now();
    final monday = DateTime(n.year, n.month, n.day - n.weekday + 1);
    return db['logs']!.where((l) => !DateTime.parse(l['date']).isBefore(monday)).toList();
  }

  double hours(Iterable<Item> l) => l.fold(0, (t, x) => t + (x['minutes'] as int)) / 60;
  List<Item> get allTasks => sorted('tasks', 'due');
  List<Item> get openTasks => allTasks.where((t) => t['status'] != 'Completed').toList();
  int get doneCount => allTasks.length - openTasks.length;
  List<Item> get upcomingExams => sorted('exams', 'when').where((e) => DateTime.parse(e['when']).isAfter(DateTime.now())).toList();
}
