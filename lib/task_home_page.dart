import 'package:flutter/material.dart';
import 'task_controller.dart';

class TaskHomePage extends StatefulWidget {
  const TaskHomePage({super.key});

  @override
  State<TaskHomePage> createState() => _TaskHomePageState();
}

class _TaskHomePageState extends State<TaskHomePage> {
  final TextEditingController _textController = TextEditingController();
  final TaskController _taskController = TaskController();

  @override
  void initState() {
    super.initState();
    _taskController.addListener(_onTasksChanged);
  }

  void _onTasksChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _taskController.removeListener(_onTasksChanged);
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gerenciador de Tarefas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_forever),
            onPressed: _taskController.clearTasks,
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _textController,
              decoration: const InputDecoration(
                labelText: 'Digite uma nova tarefa',
              ),
              onSubmitted: (_) => _addTask(),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: _addTask,
              child: const Text('Adicionar'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _taskController.tasks.length,
                itemBuilder: (context, index) {
                  final task = _taskController.tasks[index];
                  return ListTile(
                    title: Text(task),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => _taskController.removeTask(index),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addTask() {
    _taskController.addTask(_textController.text);
    _textController.clear();
  }
}
