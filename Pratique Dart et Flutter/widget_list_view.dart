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
        appBar: AppBar(
          title: const Text('Exercice 8 - ListView'),
          centerTitle: true,
        ),
        body: const MyListView(),
      ),
    );
  }
}

class MyListView extends StatefulWidget {
  const MyListView({super.key});

  @override
  State<MyListView> createState() => _MyListViewState();
}

class _MyListViewState extends State<MyListView> {
  // 1. Liste pour stocker les notes
  final List<String> _notes = [];

  // 2. Contrôleur pour lire le texte du champ de saisie
  final TextEditingController _controller = TextEditingController();

  // Fonction pour ajouter une note
  void _ajouterNote() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _notes.add(_controller.text); // Ajouter à la liste
        _controller.clear(); // Effacer le champ de texte
      });
    }
  }

  // Fonction pour supprimer une note
  void _supprimerNote(int index) {
    setState(() {
      _notes.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Zone de saisie (TextField + Bouton)
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'Nouvelle note',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: _ajouterNote,
                child: const Text('Ajouter'),
              ),
            ],
          ),
        ),

        // Affichage du nombre total de notes
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Nombre total de notes : ${_notes.length}',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        const Divider(),

        // Liste des notes (utilise Expanded pour prendre le reste de l'espace)
        Expanded(
          child: ListView.builder(
            itemCount: _notes.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: ListTile(
                  title: Text(_notes[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _supprimerNote(index),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
