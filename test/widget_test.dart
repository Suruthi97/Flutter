import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trying_flutter/main.dart';
import 'package:trying_flutter/utils/todo_task_input.dart';

void main() {
  testWidgets('Todo home shows seeded tasks (no auth flow)', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Todo Application'), findsOneWidget);
    expect(find.text('Task 1'), findsOneWidget);
    expect(find.text('Login'), findsNothing);
    expect(find.byKey(const Key('addTaskFab')), findsOneWidget);
  });

  testWidgets('Checking a task updates its checkbox state', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    const checkboxKey = ValueKey('todo-checkbox-seed-1');
    expect(tester.widget<Checkbox>(find.byKey(checkboxKey)).value, isFalse);

    await tester.tap(find.byKey(checkboxKey));
    await tester.pump();

    expect(tester.widget<Checkbox>(find.byKey(checkboxKey)).value, isTrue);
  });

  testWidgets('FAB adds a new task through the dialog', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('addTaskFab')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('newTaskField')), 'Write tests');
    await tester.tap(find.byKey(const Key('confirmAddTask')));
    await tester.pumpAndSettle();

    expect(find.text('Write tests'), findsOneWidget);
    expect(find.byKey(const ValueKey('todo-checkbox-todo-4')), findsOneWidget);
  });

  testWidgets('Invalid task input shows validation feedback', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('addTaskFab')));
    await tester.pumpAndSettle();

    final tooLong = 'x' * (TodoTaskInput.maxLength + 1);
    await tester.enterText(find.byKey(const Key('newTaskField')), tooLong);
    await tester.tap(find.byKey(const Key('confirmAddTask')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('invalidTaskSnackBar')), findsOneWidget);
    expect(find.text(tooLong), findsNothing);
  });
}