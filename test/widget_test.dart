import 'package:flutter_test/flutter_test.dart';
import 'package:horse_feeding_planner/main.dart';

void main() {
  testWidgets('App shows the title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Horse Feeding Planner'), findsOneWidget);
  });
}
