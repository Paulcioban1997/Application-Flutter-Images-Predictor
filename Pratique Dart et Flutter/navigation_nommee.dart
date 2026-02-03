// --- EXEMPLE 2 : Routes Nommées ---

import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Demo Navigation',
    // Route initiale : celle qui s'affiche au lancement
    initialRoute: '/',
    // Table de routage : Map<String, WidgetBuilder>
    routes: {
      '/': (context) => const HomeScreen(), // La racine
      '/details': (context) => const DetailScreen(), // Une autre page
      '/commandes': (context) => const CommandesScreen(), // Une autre page
    },
  ));
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          // Use Column to hold multiple buttons
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () {
                // Navigation en utilisant le nom défini dans 'routes'
                Navigator.pushNamed(context, '/details');
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Voir les détails'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent, // Use a nice accent color
                foregroundColor: Colors.white, // Text/Icon color
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                elevation: 5, // Subtle shadow
              ),
            ),
            const SizedBox(height: 20), // Add some space between buttons
            ElevatedButton.icon(
              // Also convert the second button to ElevatedButton.icon for consistency
              onPressed: () {
                // Navigation en utilisant le nom défini dans 'routes'
                Navigator.pushNamed(context, '/commandes');
              },
              icon: const Icon(Icons.shopping_cart), // Example icon for orders
              label: const Text('Voir les commandes'),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    Colors.green, // Different color for distinction
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                textStyle:
                    const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                elevation: 5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détails'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Retour en arrière fonctionne de la même façon
            Navigator.pop(context);
          },
          child: const Text('Retour à l\'accueil'),
        ),
      ),
    );
  }
}

class CommandesScreen extends StatelessWidget {
  const CommandesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Commandes'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Retour en arrière fonctionne de la même façon
            Navigator.pop(context);
          },
          child: const Text('Retour à l\'accueil'),
        ),
      ),
    );
  }
}
