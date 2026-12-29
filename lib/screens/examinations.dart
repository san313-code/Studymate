// ignore_for_file: invalid_use_of_protected_member
part of '../main.dart';

extension ExaminationsScreen on _HomeState {
  List<Widget> examinationsScreen() {
    return sorted('exams', 'when').map(exam).toList();
  }
}
