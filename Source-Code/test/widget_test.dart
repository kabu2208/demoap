import 'package:flutter_test/flutter_test.dart';

import 'package:rainwater_calculator/app.dart';

void main() {
  testWidgets('DamageVA app shell renders navigation tabs', (tester) async {
    await tester.pumpWidget(const RainWaterApp());
    await tester.pumpAndSettle();

    expect(find.text('DamageVA'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Damage Log'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);

    await tester.tap(find.text('Damage Log'));
    await tester.pumpAndSettle();
    expect(find.text('Add Record'), findsWidgets);

    await tester.tap(find.text('Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Disaster Safety Guide'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Appearance'), findsOneWidget);
  });
}
