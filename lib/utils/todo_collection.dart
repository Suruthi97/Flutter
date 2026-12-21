import 'package:trying_flutter/models/todo_item.dart';
import 'package:trying_flutter/utils/todo_task_input.dart';

enum AddTaskResult { added, invalid }

/// In-memory todo list. Mutations resolve tasks by stable [TodoItem.id], not caller-supplied indices.
class TodoCollection {
  TodoCollection([List<TodoItem>? seed])
      : _items = List<TodoItem>.from(seed ?? defaultSeed),
        _nextId = (seed ?? defaultSeed).length + 1;

  static const defaultSeed = <TodoItem>[
    TodoItem(id: 'seed-1', name: 'Task 1', completed: false),
    TodoItem(id: 'seed-2', name: 'Task 2', completed: false),
    TodoItem(id: 'seed-3', name: 'Task 3', completed: false),
  ];

  final List<TodoItem> _items;
  int _nextId;

  /// Unmodifiable snapshot for UI binding and tests.
  List<TodoItem> get items => List<TodoItem>.unmodifiable(_items);

  int get length => _items.length;

  /// Returns the task at [index], or `null` when [index] is out of range.
  TodoItem? itemAt(int index) {
    if (index < 0 || index >= _items.length) {
      return null;
    }
    return _items[index];
  }

  /// Toggles completion for the task identified by [id]. Returns `false` if [id] is unknown.
  bool toggleCompletedById(String id) {
    final index = _indexForId(id);
    if (index == null) {
      return false;
    }
    final item = _items[index];
    _items[index] = item.copyWith(completed: !item.completed);
    return true;
  }

  /// Adds a task after [TodoTaskInput] validation. IDs are generated internally.
  AddTaskResult addTask(String rawName) {
    final name = TodoTaskInput.sanitize(rawName);
    if (name == null) {
      return AddTaskResult.invalid;
    }
    _items.add(
      TodoItem(id: 'todo-$_nextId', name: name, completed: false),
    );
    _nextId++;
    return AddTaskResult.added;
  }

  int? _indexForId(String id) {
    for (var i = 0; i < _items.length; i++) {
      if (_items[i].id == id) {
        return i;
      }
    }
    return null;
  }
}