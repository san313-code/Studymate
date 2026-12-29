import 'package:flutter_test/flutter_test.dart';
import 'package:studymate/main.dart';

void main() {
  testWidgets('app entry point builds', (WidgetTester tester) async {
    main();
    await tester.pump();
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
