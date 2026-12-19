import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('empty state, disabled save and newest first', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    expect(find.text('Add your first todo'), findsOneWidget);

    Future<void> add(String title) async {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      final save = find.widgetWithText(FilledButton, 'Save');
      expect(tester.widget<FilledButton>(save).onPressed, isNull);
      await tester.enterText(find.byType(TextField).first, title);
      await tester.pump();
      expect(tester.widget<FilledButton>(save).onPressed, isNotNull);
      await tester.tap(save);
      await tester.pumpAndSettle();
    }

    await add('First');
    await add('Second');

    expect(find.text('Add your first todo'), findsNothing);
    expect(
      tester.getTopLeft(find.text('Second')).dy,
      lessThan(tester.getTopLeft(find.text('First')).dy),
    );
  });
}
