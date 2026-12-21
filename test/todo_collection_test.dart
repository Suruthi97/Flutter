import 'package:flutter_test/flutter_test.dart';
import 'package:trying_flutter/models/todo_item.dart';
import 'package:trying_flutter/utils/todo_collection.dart';
import 'package:trying_flutter/utils/todo_task_input.dart';

void main() {
  group('TodoCollection', () {
    test('starts with default seed tasks', () {
      final todos = TodoCollection();
      expect(todos.length, 3);
      expect(
        todos.itemAt(0),
        const TodoItem(id: 'seed-1', name: 'Task 1', completed: false),
      );
    });

    test('itemAt returns null for out-of-range indices', () {
      final todos = TodoCollection();
      expect(todos.itemAt(-1), isNull);
      expect(todos.itemAt(99), isNull);
    });

    test('toggleCompletedById flips only the targeted task', () {
      final todos = TodoCollection();
      expect(todos.toggleCompletedById('seed-2'), isTrue);

      expect(todos.itemAt(0)!.completed, isFalse);
      expect(todos.itemAt(1)!.completed, isTrue);
      expect(todos.itemAt(2)!.completed, isFalse);
    });

    test('toggleCompletedById ignores unknown ids', () {
      final todos = TodoCollection();
      expect(todos.toggleCompletedById('unknown-id'), isFalse);
      expect(todos.itemAt(0)!.completed, isFalse);
    });

    test('addTask appends a validated task with generated id', () {
      final todos = TodoCollection();
      expect(todos.addTask('  Buy milk  '), AddTaskResult.added);

      expect(todos.length, 4);
      final added = todos.itemAt(3)!;
      expect(added.name, 'Buy milk');
      expect(added.id, startsWith('todo-'));
    });

    test('addTask returns invalid for rejected input', () {
      final todos = TodoCollection();
      expect(todos.addTask('   '), AddTaskResult.invalid);
      expect(todos.length, 3);
    });

    test('items exposes an unmodifiable view', () {
      final todos = TodoCollection();
      final view = todos.items;

      expect(
        () => view.add(
          const TodoItem(id: 'x', name: 'x', completed: false),
        ),
        throwsUnsupportedError,
      );
    });
  });

  test('max length boundary is accepted', () {
    final boundary = 'x' * TodoTaskInput.maxLength;
    final todos = TodoCollection();
    expect(todos.addTask(boundary), AddTaskResult.added);
  });
}