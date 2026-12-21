/// A single todo entry shown on the home screen.
class TodoItem {
  const TodoItem({
    required this.name,
    required this.completed,
  });

  final String name;
  final bool completed;

  TodoItem copyWith({String? name, bool? completed}) {
    return TodoItem(
      name: name ?? this.name,
      completed: completed ?? this.completed,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is TodoItem && name == other.name && completed == other.completed;
  }

  @override
  int get hashCode => Object.hash(name, completed);
}