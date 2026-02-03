import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inscription Flow',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Définition des routes
      initialRoute: '/',
      routes: {
        '/': (context) => const EmailPage(),
        '/page2': (context) => const PasswordPage(),
        '/page3': (context) => const ConfirmationPage(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

// ---------------------------------------------
// Étape 1 : Email
// ---------------------------------------------
class EmailPage extends StatelessWidget {
  const EmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Étape 1 : Email'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.email_outlined,
                size: 80, color: Colors.deepPurple),
            const SizedBox(height: 20),
            const Text(
              "Entrez votre adresse email",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const TextField(
              decoration: InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                // Navigation vers Page 2
                Navigator.pushNamed(context, '/page2');
              },
              child: const Text("Suivant"),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------
// Étape 2 : Mot de passe
// ---------------------------------------------
class PasswordPage extends StatelessWidget {
  const PasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Étape 2 : Mot de passe'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_outline, size: 80, color: Colors.deepPurple),
            const SizedBox(height: 20),
            const Text(
              "Choisissez un mot de passe",
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple),
            ),
            const SizedBox(height: 20),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Mot de passe',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                // Navigation vers Page 3
                Navigator.pushNamed(context, '/page3');
              },
              child: const Text("Suivant"),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------
// Étape 3 : Confirmation
// ---------------------------------------------
class ConfirmationPage extends StatelessWidget {
  const ConfirmationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Étape 3 : Confirmation'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // On enlève le bouton retour par défaut pour éviter la confusion
        // si on veut forcer l'usage du bouton "Terminer",
        // mais pour l'UX c'est souvent mieux de le laisser.
        // Ici on le laisse.
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle_outline,
                  size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                "Inscription réussie !",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                "Votre compte a été créé avec succès.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 50),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.home),
                label: const Text("Terminer (Retour à l'accueil)"),
                onPressed: () {
                  // Supprime tout l'historique et revient à la route '/'
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/',
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
