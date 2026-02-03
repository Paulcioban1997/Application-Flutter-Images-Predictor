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
            title: const Text('Mon Profil'),
            backgroundColor: Colors.teal,
            centerTitle: true),
        body: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipRRect(
                  //Elle va couper chaque widget en forme de rectangle
                  borderRadius: BorderRadius.circular(75),
                ),
                Card(
                  elevation: 10,
                  margin: const EdgeInsets.all(20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Image.asset(
                      'assets/images/204106483.gif',
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Nom: Mircea Paul Cioban',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Développeur Flutter',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const Divider(thickness: 4, color: Colors.grey),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.email,
                        size: 100, color: Color.fromARGB(255, 54, 67, 244)),
                    Icon(Icons.phone, size: 100, color: Colors.green),
                    Icon(Icons.location_on, size: 100, color: Colors.yellow),
                  ],
                ),
                const SizedBox(height: 20),
                const Column(
                  children: [
                    Text('Email: paulmircea15@gmail.com',
                        style: TextStyle(fontSize: 24)),
                    Text('Phone: 514-295-5720', style: TextStyle(fontSize: 24)),
                    Text('Location: Montreal', style: TextStyle(fontSize: 24)),
                  ],
                ),
                const SizedBox(height: 30),
                Container(
                  width: 150,
                  height: 80,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    //Widget de style qui fonctionne seulement avec des widgets de decoration
                    color: Colors.teal,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Text('Envoyer un message',
                      style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
