import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trying_flutter/main.dart';

void main() {
  testWidgets('Todo home shows seeded tasks', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Todo Application'), findsOneWidget);
    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Task 2'), findsOneWidget);
    expect(find.text('Task 3'), findsOneWidget);
    expect(find.byKey(const Key('addTaskFab')), findsOneWidget);
  });

  testWidgets('Checking a task updates its checkbox state', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    final checkboxFinder = find.byKey(const ValueKey('todo-checkbox-Task 1'));
    expect(tester.widget<Checkbox>(checkboxFinder).value, isFalse);

    await tester.tap(checkboxFinder);
    await tester.pump();

    expect(tester.widget<Checkbox>(checkboxFinder).value, isTrue);
  });

  testWidgets('FAB adds a new task through the dialog', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('addTaskFab')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('newTaskField')), 'Write tests');
    await tester.tap(find.byKey(const Key('confirmAddTask')));
    await tester.pumpAndSettle();

    expect(find.text('Write tests'), findsOneWidget);
    expect(find.byKey(const ValueKey('todo-checkbox-Write tests')), findsOneWidget);
  });
}