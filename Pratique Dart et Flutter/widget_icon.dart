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
        appBar: AppBar(title: const Text('Exercice 5')),
        body: const Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Icon(Icons.star,
                  color: Color.fromARGB(255, 242, 227, 10), size: 40),
              Icon(Icons.star, color: Colors.yellow, size: 40),
              Icon(Icons.star, color: Colors.yellow, size: 40),
              Icon(Icons.star, color: Colors.yellow, size: 40),
              Icon(Icons.star, color: Colors.yellow, size: 40),
            ],
          ),
        ),
      ),
    );
  }
}
