// ignore_for_file: invalid_use_of_protected_member
part of 'main.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  SharedPreferences? prefs;
  Map<String, List<Item>> db = {for (final k in forms.keys) k: <Item>[]};
  int page = 0, rounds = 0, left = 25 * 60;
  bool resting = false;
  Timer? ticker;
  DateTime? endsAt;
  String? timerSubject;
  String timerTopic = '';

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      final raw = p.getString('studymate');
      setState(() {
        prefs = p;
        if (raw != null) {
          (jsonDecode(raw) as Map).forEach((k, v) => db[k as String] = [for (final e in v) Item.from(e)]);
        }
      });
    });
  }

  @override
  void dispose() {
    ticker?.cancel();
    super.dispose();
  }

  List<Widget> body() => [
        dashboardScreen,
        subjectsScreen,
        timetableScreen,
        assignmentsScreen,
        examinationsScreen,
        timerScreen,
        progressScreen,
      ][page]();

  @override
  Widget build(BuildContext context) {
    if (prefs == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final kind = const {1: 'subjects', 2: 'classes', 3: 'tasks', 4: 'exams'}[page];
    final content = body();
    return Scaffold(
      appBar: AppBar(title: Text(pages[page])),
      drawer: Drawer(
        child: ListView(children: [
          const DrawerHeader(child: Text('StudyMate', style: TextStyle(fontSize: 28))),
          for (var i = 0; i < pages.length; i++)
            ListTile(
              leading: Icon(icons[i]),
              title: Text(pages[i]),
              selected: i == page,
              onTap: () {
                setState(() => page = i);
                Navigator.pop(context);
              },
            ),
        ]),
      ),
      body: ListView(
        key: ValueKey(page),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
        children: content.isEmpty ? [const Text('Nothing here yet. Tap + to add your first one.')] : content,
      ),
      floatingActionButton: kind == null ? null : FloatingActionButton(onPressed: () => edit(kind), child: const Icon(Icons.add)),
    );
  }
}
