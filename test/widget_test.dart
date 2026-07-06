import 'package:flutter_test/flutter_test.dart';

import 'package:bonk_board_for_mobile/main.dart';

void main() {
  testWidgets('shows the Bonk Board NPC list', (WidgetTester tester) async {
    await tester.pumpWidget(const BonkBoardApp());

    expect(find.text('Bonk Board'), findsOneWidget);
    expect(find.text('Mira the Guard'), findsOneWidget);
    expect(find.text('HP: 18 / 18'), findsOneWidget);
    expect(find.text('Status: Alive'), findsOneWidget);
    expect(find.text('Old Bram'), findsOneWidget);
    expect(find.text('Ashfang'), findsOneWidget);
  });
}
