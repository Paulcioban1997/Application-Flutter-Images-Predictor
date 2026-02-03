import 'package:flutter/material.dart';

// Classe de données simple
class User {
  final String name;
  final int age;

  // Initializer list for constructor
  User(this.name, this.age);
}

class UserListPage extends StatelessWidget {
  // Création d'un utilisateur fictif
  // This data could come from a data model or service in a more complex app.
  final User currentUser = User("Paul", 28);

  UserListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Liste des utilisateurs")),
      body: Center(
        child: ElevatedButton(
          child: Text("Voir profil de ${currentUser.name}"),
          onPressed: () {
            // On pousse la nouvelle page
            Navigator.push<void>(
              context,
              MaterialPageRoute<void>(
                // On passe l'objet 'currentUser' directement dans le constructeur
                builder: (BuildContext context) =>
                    ProfilePage(user: currentUser),
              ),
            );
          },
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  // Cette page nécessite un User pour fonctionner
  final User user;

  // Le constructeur force l'envoi d'un utilisateur
  const ProfilePage({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profil")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Affichage des données reçues
            Text("Nom : ${user.name}", style: const TextStyle(fontSize: 20)),
            Text("Age : ${user.age} ans", style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemple de Navigation', // Descriptive title
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: UserListPage(), // Set UserListPage as the home screen
    );
  }
}
