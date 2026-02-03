import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Exercice 10 Widget Divider'),
          centerTitle: true,
        ),
        body: const Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Accueil', style: TextStyle(fontSize: 20)),
              Divider(thickness: 2, color: Colors.grey),
              Text('Profil', style: TextStyle(fontSize: 20)),
              Divider(thickness: 2, color: Colors.grey),
              Text('Paramètres', style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
