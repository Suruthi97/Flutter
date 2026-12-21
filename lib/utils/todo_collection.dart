import 'package:trying_flutter/models/todo_item.dart';

/// In-memory todo list with explicit mutations for unit testing.
class TodoCollection {
  TodoCollection([List<TodoItem>? seed])
      : _items = List<TodoItem>.from(seed ?? defaultSeed);

  static const defaultSeed = <TodoItem>[
    TodoItem(name: 'Task 1', completed: false),
    TodoItem(name: 'Task 2', completed: false),
    TodoItem(name: 'Task 3', completed: false),
  ];

  final List<TodoItem> _items;

  List<TodoItem> get items => List<TodoItem>.unmodifiable(_items);

  int get length => _items.length;

  TodoItem operator [](int index) => _items[index];

  void toggleCompleted(int index) {
    final item = _items[index];
    _items[index] = item.copyWith(completed: !item.completed);
  }

  void addTask(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) {
      return;
    }
    _items.add(TodoItem(name: trimmed, completed: false));
  }
}