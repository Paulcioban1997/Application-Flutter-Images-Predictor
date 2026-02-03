import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Exercice 2 - ToDo')),
        body: const TodoList(),
      ),
    );
  }
}

class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  bool tache1 = false;
  bool tache2 = false;
  bool tache3 = false;

  int getTachesCompletes() {
    int count = 0;
    if (tache1) count++;
    if (tache2) count++;
    if (tache3) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          buildTache('Apprendre Flutter', tache1, (value) {
            setState(() {
              tache1 = value ?? false;
            });
          }),
          buildTache('Créer une application', tache2, (value) {
            setState(() {
              tache2 = value ?? false;
            });
          }),
          buildTache('Publier sur le Play Store', tache3, (value) {
            setState(() {
              tache3 = value ?? false;
            });
          }),
          const SizedBox(height: 30),
          Text(
            'Tâches complétées: ${getTachesCompletes()}/3',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTache(String titre, bool isChecked, Function(bool?) onChanged) {
    return Card(
      child: ListTile(
        leading: Checkbox(
          value: isChecked,
          onChanged: onChanged,
        ),
        title: Text(
          titre,
          style: TextStyle(
            decoration:
                isChecked ? TextDecoration.lineThrough : TextDecoration.none,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}
