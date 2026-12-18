import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/main.dart';

void main() {
  testWidgets('requires a title and lists newest first', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: TodoApp()));

    Future<void> add(String title) async {
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pump();
      expect(find.text('Title is required'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, title);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
    }

    await add('First');
    await add('Second');

    expect(
      tester.getTopLeft(find.text('Second')).dy,
      lessThan(tester.getTopLeft(find.text('First')).dy),
    );
  });
}
