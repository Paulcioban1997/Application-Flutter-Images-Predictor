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
        appBar: AppBar(title: const Text('Exercice 1')),
        body: const Center(child: TextFieldExercice()),
      ),
    );
  }
}

class TextFieldExercice extends StatefulWidget {
  const TextFieldExercice({super.key});

  @override
  State<TextFieldExercice> createState() => _TextFieldExerciceState();
}

class _TextFieldExerciceState extends State<TextFieldExercice> {
  String prenom = '';

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          TextField(
            decoration: const InputDecoration(
              labelText: 'Entrez votre prénom',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
            onChanged: (value) {
              setState(() {
                prenom = value;
              });
            },
          ),
          const SizedBox(height: 20),
          Text(
            prenom.isEmpty ? 'Entrez votre prénom' : 'Bonjour $prenom !',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
