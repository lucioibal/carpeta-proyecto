import 'package:flutter/material.dart';
import 'task_form_page.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  List<Map<String, String>> tareas = [];

  void _addTask(Map<String, String> tarea) {
    setState(() {
      tareas.add(tarea);
    });
  }

  void _deleteTask(int index) {
    setState(() {
      tareas.removeAt(index);
    });
  }

  void _goToAddTask() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TaskFormPage()),
    );

    if (result != null) {
      _addTask(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tareas")),
      body: ListView.builder(
        itemCount: tareas.length,
        itemBuilder: (context, index) {
          final tarea = tareas[index];
          return ListTile(
            title: Text(tarea["descripcion"]!),
            subtitle: Text(
              "Equipo: ${tarea["equipo"]} - Persona: ${tarea["persona"]}",
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => _deleteTask(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToAddTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}
