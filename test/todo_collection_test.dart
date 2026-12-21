import 'package:flutter_test/flutter_test.dart';
import 'package:trying_flutter/models/todo_item.dart';
import 'package:trying_flutter/utils/todo_collection.dart';

void main() {
  group('TodoCollection', () {
    test('starts with default seed tasks', () {
      final todos = TodoCollection();
      expect(todos.length, 3);
      expect(todos[0], const TodoItem(name: 'Task 1', completed: false));
    });

    test('toggleCompleted flips only the targeted task', () {
      final todos = TodoCollection();
      todos.toggleCompleted(1);

      expect(todos[0].completed, isFalse);
      expect(todos[1].completed, isTrue);
      expect(todos[2].completed, isFalse);
    });

    test('addTask appends a non-empty trimmed name', () {
      final todos = TodoCollection();
      todos.addTask('  Buy milk  ');

      expect(todos.length, 4);
      expect(todos[3], const TodoItem(name: 'Buy milk', completed: false));
    });

    test('addTask ignores blank names', () {
      final todos = TodoCollection();
      todos.addTask('   ');

      expect(todos.length, 3);
    });

    test('items exposes an unmodifiable view', () {
      final todos = TodoCollection();
      final view = todos.items;

      expect(() => view.add(const TodoItem(name: 'x', completed: false)),
          throwsUnsupportedError);
    });
  });
}