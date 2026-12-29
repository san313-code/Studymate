// ignore_for_file: invalid_use_of_protected_member
part of 'main.dart';

typedef Item = Map<String, dynamic>;

const colours = {
  'Blue': Colors.blue, 'Green': Colors.green, 'Orange': Colors.orange,
  'Purple': Colors.purple, 'Red': Colors.red, 'Teal': Colors.teal,
};
const days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday'];
const pages = ['Dashboard', 'Subjects', 'Timetable', 'Assignments', 'Examinations', 'Study timer', 'Progress'];
const icons = [Icons.home, Icons.book, Icons.calendar_view_week, Icons.task, Icons.school, Icons.timer, Icons.bar_chart];

class F {
  final String key, label, type;
  final List<String> options;
  const F(this.key, this.label, [this.type = 'text', this.options = const []]);
}

const forms = <String, List<F>>{
  'subjects': [F('name', 'Subject name'), F('teacher', 'Teacher'), F('colour', 'Colour', 'choice', ['Blue', 'Green', 'Orange', 'Purple', 'Red', 'Teal']), F('notes', 'Description and notes', 'multi')],
  'classes': [F('subject', 'Subject', 'subject'), F('day', 'Day', 'choice', days), F('start', 'Start time', 'time'), F('end', 'End time', 'time'), F('location', 'Location'), F('topic', 'Topic')],
  'tasks': [F('title', 'Title'), F('subject', 'Subject', 'subject'), F('due', 'Due date', 'date'), F('priority', 'Priority', 'choice', ['Medium', 'High', 'Low']), F('status', 'Status', 'choice', ['Not started', 'In progress', 'Completed']), F('notes', 'Description and notes', 'multi')],
  'exams': [F('title', 'Examination name'), F('subject', 'Subject', 'subject'), F('when', 'Date and time', 'datetime'), F('venue', 'Venue'), F('topics', 'Topics to study', 'multi'), F('progress', 'Preparation %', 'choice', ['0', '10', '20', '30', '40', '50', '60', '70', '80', '90', '100'])],
  'logs': [F('topic', 'Topic studied'), F('subject', 'Subject', 'subject'), F('notes', 'Notes', 'multi')],
};
