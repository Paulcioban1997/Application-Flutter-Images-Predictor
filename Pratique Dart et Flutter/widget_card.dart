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
        appBar: AppBar(title: const Text("Exercice 6 Icon Widgets")),
        body: const Center(
          child: Card(
            elevation: 8,
            margin: EdgeInsets.all(20),
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.person, size: 100, color: Colors.blue),
                  SizedBox(height: 10),
                  Text('Nom: Mircea Paul Cioban',
                      style: TextStyle(fontSize: 24)),
                  Text('Age: 28 ans', style: TextStyle(fontSize: 20)),
                  Text('Ville: Montreal', style: TextStyle(fontSize: 20)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
