// ignore_for_file: invalid_use_of_protected_member
part of 'main.dart';

extension FormDialog on _HomeState {
  Future<void> edit(String kind, [Item? old, Item preset = const {}]) async {
    final v = <String, dynamic>{...preset, ...?old};
    for (final f in forms[kind]!) {
      if (f.type == 'choice') v[f.key] ??= f.options.first;
    }
    String? error;
    final ok = await showDialog<bool>(
      context: context,
      builder: (c) => StatefulBuilder(builder: (c, set) {
        Widget field(F f) {
          final deco = InputDecoration(labelText: f.label);
          if (f.type == 'choice' || f.type == 'subject') {
            final opts = f.type == 'subject'
                ? {for (final s in db['subjects']!) s['id'] as String: s['name'] as String}
                : {for (final o in f.options) o: o};
            return DropdownButtonFormField<String>(
              value: opts.containsKey(v[f.key]) ? v[f.key] : null,
              decoration: deco,
              items: [for (final e in opts.entries) DropdownMenuItem(value: e.key, child: Text(e.value))],
              onChanged: (x) => v[f.key] = x,
            );
          }
          if (['date', 'time', 'datetime'].contains(f.type)) {
            final value = v[f.key] as String?;
            final shown = value == null ? 'Choose' : f.type == 'time' ? value : '${date(value)}${f.type == 'datetime' ? ' ${value.substring(11, 16)}' : ''}';
            return ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(f.label),
              subtitle: Text(shown),
              onTap: () async {
                DateTime? d = DateTime.now();
                if (f.type != 'time') {
                  d = await showDatePicker(context: c, initialDate: d, firstDate: DateTime(2020), lastDate: DateTime(2040));
                  if (d == null || !c.mounted) return;
                }
                if (f.type != 'date') {
                  final t = await showTimePicker(context: c, initialTime: const TimeOfDay(hour: 9, minute: 0));
                  if (t == null || !c.mounted) return;
                  d = DateTime(d.year, d.month, d.day, t.hour, t.minute);
                }
                set(() => v[f.key] = f.type == 'time' ? d!.toIso8601String().substring(11, 16) : d!.toIso8601String());
              },
            );
          }
          return TextFormField(initialValue: v[f.key], decoration: deco, maxLines: f.type == 'multi' ? 3 : 1, onChanged: (x) => v[f.key] = x);
        }

        return AlertDialog(
          title: Text(old == null ? 'Add' : 'Edit'),
          content: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: Column(children: [
                for (final f in forms[kind]!) field(f),
                if (error != null) Text(error!, style: const TextStyle(color: Colors.red)),
              ]),
            ),
          ),
          actions: [
            if (old != null)
              TextButton(
                onPressed: () {
                  db[kind]!.remove(old);
                  save();
                  Navigator.pop(c, false);
                },
                child: const Text('Delete'),
              ),
            TextButton(onPressed: () => Navigator.pop(c), child: const Text('Cancel')),
            FilledButton(
              onPressed: () {
                final missing = forms[kind]!.where((f) => !['multi'].contains(f.type) && !['location', 'topic', 'teacher', 'venue'].contains(f.key) && (v[f.key] ?? '').toString().trim().isEmpty);
                if (missing.isNotEmpty) {
                  set(() => error = 'Fill in: ${missing.first.label}');
                } else if (kind == 'classes' && v['end'].compareTo(v['start']) <= 0) {
                  set(() => error = 'End time must be after start time');
                } else {
                  Navigator.pop(c, true);
                }
              },
              child: const Text('Save'),
            ),
          ],
        );
      }),
    );
    if (ok != true) return;
    if (old != null) {
      old.addAll(v);
    } else {
      db[kind]!.add({...v, 'id': '${DateTime.now().microsecondsSinceEpoch}'});
    }
    save();
  }
}
