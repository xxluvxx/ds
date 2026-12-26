import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:goloden_app/main.dart';

void main() {
  testWidgets('Opens My Reports from Profile and adds a new report',
      (WidgetTester tester) async {
    await tester.pumpWidget(const GolodenApp());
    await tester.pumpAndSettle();

    expect(find.text('Алёна Водонаева'), findsOneWidget);
    expect(find.text('12 отчётов'), findsOneWidget);

    await tester.tap(find.text('Мои отчёты'));
    await tester.pumpAndSettle();

    expect(find.text('Результат за всё время'), findsOneWidget);
    expect(find.text('-15 кг'), findsOneWidget);
    expect(find.text('20 мая'), findsOneWidget);

    // Open Add Report sheet and save
    await tester.tap(find.text('Добавить отчёт'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сохранить отчёт'));
    await tester.pumpAndSettle();

    expect(find.text('27 мая'), findsOneWidget);

    // Back to profile — count updated to 13 отчётов
    await tester.tap(find.byIcon(Icons.chevron_left_rounded));
    await tester.pumpAndSettle();

    expect(find.text('13 отчётов'), findsOneWidget);
  });
}
