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
        appBar: AppBar(title: const Text('Exercice 4 - Compteur')),
        body: const CompteurApp(),
      ),
    );
  }
}

class CompteurApp extends StatefulWidget {
  const CompteurApp({super.key});

  @override
  State<CompteurApp> createState() => _CompteurAppState();
}

class _CompteurAppState extends State<CompteurApp> {
  int compteur = 0;
  void incrementer() {
    setState(() {
      compteur++;
    });
  }

  void decrementer() {
    setState(() {
      compteur--;
    });
  }

  void reinitialiser() {
    setState(() {
      compteur = 0;
    });
  }

  Color getCouleur() {
    if (compteur > 0) return Colors.green;
    if (compteur < 0) return Colors.red;
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Compteur',
            style: TextStyle(fontSize: 24, color: Colors.grey),
          ),
          const SizedBox(height: 20),
          Text(
            '$compteur',
            style: TextStyle(
              fontSize: 80,
              fontWeight: FontWeight.bold,
              color: getCouleur(),
            ),
          ),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: decrementer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                child: const Icon(Icons.remove, size: 30),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: incrementer,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                child: const Icon(Icons.add, size: 30),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: reinitialiser,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
            ),
            child: const Text('Reinitialiser'),
          ),
        ],
      ),
    );
  }
}
