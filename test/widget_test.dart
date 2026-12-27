
import 'package:flutter_test/flutter_test.dart';
import 'package:make_farming_easy/main.dart';

void main() {
  testWidgets('Make Farming Easy app launches',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MakeFarmingEasyApp());

    expect(find.text('MAKE FARMING EASY'), findsOneWidget);
  });
}
