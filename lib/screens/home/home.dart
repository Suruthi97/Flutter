import 'package:material_ui/material_ui.dart';
import 'package:trying_flutter/utils/todo_collection.dart';
import 'package:trying_flutter/utils/todo_list.dart';
import 'package:trying_flutter/utils/todo_task_input.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TodoCollection _todos = TodoCollection();

  void _toggleTask(String taskId) {
    setState(() => _todos.toggleCompletedById(taskId));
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
          maxLength: TodoTaskInput.maxLength,
          decoration: const InputDecoration(
            hintText: 'Task name',
            counterText: '',
          ),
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

    if (name == null || !mounted) {
      return;
    }

    final result = _todos.addTask(name);
    setState(() {});

    if (result == AddTaskResult.invalid && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          key: Key('invalidTaskSnackBar'),
          content: Text('Enter a task name up to 120 characters.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final tasks = _todos.items;
    return Scaffold(
      key: const Key('homeScaffold'),
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        title: const Text('Todo Application'),
        backgroundColor: Colors.blue.shade300,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          final task = tasks[index];
          return Todolist(
            taskId: task.id,
            taskName: task.name,
            taskCompleted: task.completed,
            onChanged: (_) => _toggleTask(task.id),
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