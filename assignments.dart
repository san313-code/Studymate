// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension AssignmentsScreen on _HomeState {
  List<Widget> assignmentsScreen() {
    final tasks = allTasks;
    return tasks.map(task).toList();
  }
}
