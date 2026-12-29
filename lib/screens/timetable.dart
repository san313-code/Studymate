// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension TimetableScreen on _HomeState {
  List<Widget> timetableScreen() {
    return [
      for (final d in days) ...[
        heading(d),
        ...sorted('classes', 'start').where((c) => c['day'] == d).map(lesson),
      ],
    ];
  }
}
