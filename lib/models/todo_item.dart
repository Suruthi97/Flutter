/// A single todo entry shown on the home screen.
class TodoItem {
  const TodoItem({
    required this.id,
    required this.name,
    required this.completed,
  });

  /// Stable identifier assigned by [TodoCollection]; not derived from list index.
  final String id;
  final String name;
  final bool completed;

  TodoItem copyWith({String? name, bool? completed}) {
    return TodoItem(
      id: id,
      name: name ?? this.name,
      completed: completed ?? this.completed,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TodoItem &&
            id == other.id &&
            name == other.name &&
            completed == other.completed;
  }

  @override
  int get hashCode => Object.hash(id, name, completed);
}