// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension TimerScreen on _HomeState {
  void toggleTimer() {
    if (ticker != null) {
      ticker!.cancel();
      setState(() => ticker = null);
      return;
    }
    endsAt = DateTime.now().add(Duration(seconds: left));
    ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      final s = endsAt!.difference(DateTime.now()).inSeconds;
      if (s > 0) {
        setState(() => left = s);
        return;
      }
      ticker!.cancel();
      ticker = null;
      SystemSound.play(SystemSoundType.alert);
      if (!resting) {
        rounds++;
        db['logs']!.add({'id': '${DateTime.now().microsecondsSinceEpoch}', 'subject': timerSubject, 'topic': timerTopic, 'date': DateTime.now().toIso8601String(), 'minutes': 25});
      }
      resting = !resting;
      left = 60 * (!resting ? 25 : rounds % 4 == 0 ? 15 : 5);
      save();
    });
    setState(() {});
  }

  List<Widget> timerScreen() {
    return [
      DropdownButtonFormField<String>(
        value: subject(timerSubject) == null ? null : timerSubject,
        decoration: const InputDecoration(labelText: 'Subject'),
        items: [for (final s in db['subjects']!) DropdownMenuItem(value: s['id'] as String, child: Text(s['name']))],
        onChanged: (x) => timerSubject = x,
      ),
      TextFormField(initialValue: timerTopic, decoration: const InputDecoration(labelText: 'Topic'), onChanged: (x) => timerTopic = x),
      const SizedBox(height: 32),
      Center(child: Text(resting ? 'Break' : 'Focus')),
      Center(child: Text('${left ~/ 60}:${(left % 60).toString().padLeft(2, '0')}', style: Theme.of(context).textTheme.displayLarge)),
      Center(child: FilledButton(onPressed: toggleTimer, child: Text(ticker == null ? 'Start' : 'Pause'))),
      Center(
        child: TextButton(
          onPressed: () {
            ticker?.cancel();
            setState(() {
              ticker = null;
              resting = false;
              left = 25 * 60;
            });
          },
          child: const Text('Reset'),
        ),
      ),
    ];
  }
}
