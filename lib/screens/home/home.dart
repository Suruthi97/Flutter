import 'package:flutter/material.dart';
import 'package:trying_flutter/utils/todo_collection.dart';
import 'package:trying_flutter/utils/todo_list.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TodoCollection _todos = TodoCollection();

  void _toggleTask(int index) {
    setState(() => _todos.toggleCompleted(index));
  }

  Future<void> _promptAddTask() async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New task'),
        content: TextField(
          key: const Key('newTaskField'),
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(hintText: 'Task name'),
          onSubmitted: (value) => Navigator.of(context).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            key: const Key('confirmAddTask'),
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Add'),
          ),
        ],
      ),
    );
    controller.dispose();

    if (name == null) {
      return;
    }
    setState(() => _todos.addTask(name));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('homeScaffold'),
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: const Text('Todo Application'),
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: _todos.length,
        itemBuilder: (context, index) {
          final task = _todos[index];
          return Todolist(
            taskName: task.name,
            taskCompleted: task.completed,
            onChanged: (_) => _toggleTask(index),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        key: const Key('addTaskFab'),
        onPressed: _promptAddTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}