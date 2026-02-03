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
        appBar: AppBar(title: const Text('Exercice 7 Widget SizedBox')),
        body: const Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Text('Titre',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            SizedBox(
                height: 300,
                width: double.infinity,
                child: ColoredBox(
                  color: Color.fromARGB(255, 255, 0, 0),
                )),
            Text('Sous-titre', style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text('Description', style: TextStyle(fontSize: 16)),
          ]),
        ),
      ),
    );
  }
}
