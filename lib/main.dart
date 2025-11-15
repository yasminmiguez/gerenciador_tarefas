import 'package:flutter/material.dart';
import 'package:gerenciador_tarefas/task_home_page.dart';
import 'task_controller.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Task Manager',
      home: TaskHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
