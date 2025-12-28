import 'package:flutter/material.dart';

class TaskFormPage extends StatefulWidget {
  const TaskFormPage({super.key});

  @override
  State<TaskFormPage> createState() => _TaskFormPageState();
}

class _TaskFormPageState extends State<TaskFormPage> {
  final _descController = TextEditingController();
  final _equipoController = TextEditingController();
  final _personaController = TextEditingController();

  void _saveTask() {
    if (_descController.text.isEmpty ||
        _equipoController.text.isEmpty ||
        _personaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Todos los campos son obligatorios")),
      );
      return;
    }

    Navigator.pop(context, {
      "descripcion": _descController.text,
      "equipo": _equipoController.text,
      "persona": _personaController.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Nueva Tarea")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _descController,
              decoration: const InputDecoration(labelText: "Descripción"),
            ),
            TextField(
              controller: _equipoController,
              decoration: const InputDecoration(labelText: "Equipo"),
            ),
            TextField(
              controller: _personaController,
              decoration: const InputDecoration(labelText: "Persona"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _saveTask, child: const Text("Guardar")),
          ],
        ),
      ),
    );
  }
}
