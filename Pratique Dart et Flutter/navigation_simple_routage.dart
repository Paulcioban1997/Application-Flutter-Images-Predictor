// --- EXEMPLE 1 : Navigation Basique ---

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: FirstPage(), // Définit la page de démarrage
  ));
}

// Première Page (L\'accueil)
class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Première Page')), // Titre de la page
      body: Center(
        child: ElevatedButton(
          child: const Text('Aller à la page 2'), // Texte du bouton
          onPressed: () {
            // Utilisation de Navigator pour changer d'écran
            Navigator.push(
              context, // Le contexte situe le widget dans l'arbre
              // MaterialPageRoute crée la transition standard (glissement)
              MaterialPageRoute(builder: (context) => const SecondPage()),
            );
          },
        ),
      ),
    );
  }
}

// Deuxième Page
class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Deuxième Page')), // Titre différent
      body: Center(
        child: ElevatedButton(
          child: const Text('Retour'), // Bouton pour revenir
          onPressed: () {
            // Pop retire cette page de la pile, affichant celle du dessous
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}
