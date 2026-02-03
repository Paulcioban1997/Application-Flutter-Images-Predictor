// --- CORRIGÉ EXERCICE 2 ---

import 'package:flutter/material.dart';

// Point d'entrée
void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ListFruitPage(),
    ));

class ListFruitPage extends StatelessWidget {
  const ListFruitPage({super.key});

  // 1. La source de données
  final List<String> fruits = const [
    'Pomme',
    'Banane',
    'Orange',
    'Fraise',
    'Kiwi'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Mes Fruits")),
      // 2. Construction dynamique de la liste
      body: ListView.builder(
        itemCount: fruits.length, // Nombre d'éléments
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.food_bank),
              title: Text(fruits[index]), // Affiche le fruit courant
              trailing: const Icon(Icons.arrow_forward_ios),
              // 3. Gestion du clic
              onTap: () {
                // Navigation vers le détail en passant la donnée
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailFruitPage(fruitName: fruits[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class DetailFruitPage extends StatelessWidget {
  // Variable pour stocker la donnée reçue
  final String fruitName;

  // Constructeur obligatoire
  const DetailFruitPage({Key? key, required this.fruitName}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Détail du fruit")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.local_florist, size: 100, color: Colors.green),
            const SizedBox(height: 20),
            // 4. Affichage de la donnée
            Text(
              fruitName,
              style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context), // Retour liste
              child: const Text("Choisir un autre fruit"),
            )
          ],
        ),
      ),
    );
  }
}
