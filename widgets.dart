// ignore_for_file: invalid_use_of_protected_member
part of 'main.dart';

extension Widgets on _HomeState {
  Widget row(String kind, Item x, String title, String detail) => Card(
        child: ListTile(
          leading: Container(width: 6, color: colour(kind == 'subjects' ? x['id'] : x['subject'])),
          title: Text(title),
          subtitle: Text(detail),
          onTap: () => edit(kind, x),
        ),
      );

  Widget task(Item x) => row('tasks', x, x['title'], '${name(x['subject'])}, due ${date(x['due'])}\n${x['priority']} priority, ${x['status']}');

  Widget exam(Item x) {
    final gap = DateTime.parse(x['when']).difference(DateTime.now());
    final countdown = gap.isNegative ? 'Past' : '${gap.inDays}d ${gap.inHours % 24}h to go';
    return row('exams', x, x['title'], '${name(x['subject'])}, ${date(x['when'])} ${x['when'].substring(11, 16)}, ${x['venue'] ?? ''}\n$countdown, ${x['progress']}% prepared');
  }

  Widget lesson(Item x) => row('classes', x, '${x['start']} to ${x['end']}  ${name(x['subject'])}', '${x['topic'] ?? ''}  ${x['location'] ?? ''}');

  List<Item> sorted(String kind, String key) => [...db[kind]!]..sort((a, b) => '${a[key]}'.compareTo('${b[key]}'));

  Widget heading(String s) => Padding(padding: const EdgeInsets.fromLTRB(4, 16, 4, 6), child: Text(s, style: Theme.of(context).textTheme.titleMedium));

  Widget bar(String label, double value, Color c) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label),
          LinearProgressIndicator(value: value.clamp(0.0, 1.0), color: c, minHeight: 10),
        ]),
      );
}
