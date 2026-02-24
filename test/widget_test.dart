import 'package:flutter_test/flutter_test.dart';
import 'package:camp_con/main.dart';

void main() {
  testWidgets('App shows welcome text', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Campus Connect'), findsOneWidget);
  });
}
