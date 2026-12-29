import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'models.dart';
part 'home.dart';
part 'data.dart';
part 'form_dialog.dart';
part 'widgets.dart';
part 'screens/dashboard.dart';
part 'screens/subjects.dart';
part 'screens/timetable.dart';
part 'screens/assignments.dart';
part 'screens/examinations.dart';
part 'screens/timer.dart';
part 'screens/progress.dart';

void main() => runApp(MaterialApp(
      title: 'StudyMate',
      theme: ThemeData(colorSchemeSeed: const Color(0xFF2F5D62)),
      home: const Home(),
    ));
