import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  void _ouvrirLien(String url) async {
    try {
      final uri = Uri.parse(url);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Erreur : $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mes Paramètres',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 1, 9, 244),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(15),
            child: Text("SÉCURITÉ",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.blue),
            title: const Text("Changer mon mot de passe"),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Lien envoyé par email !")),
              );
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(15),
            child: Text("APPARENCE",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode, color: Colors.blue),
            title: const Text("Mode Sombre"),
            value: themeProvider.isDarkMode,
            onChanged: (valeur) {
              themeProvider.toggleTheme(valeur);
            },
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(15),
            child: Text("À PROPOS",
                style:
                    TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
          ),
          ListTile(
            leading: const Icon(Icons.code, color: Colors.blue),
            title: const Text("Lien GitHub"),
            onTap: () => _ouvrirLien('https://github.com/Paulcioban1997'),
          ),
          ListTile(
            leading: const Icon(Icons.link, color: Colors.blue),
            title: const Text("Lien LinkedIn"),
            onTap: () => _ouvrirLien(
                'https://www.linkedin.com/in/mircea-paul-cioban-ba85422bb/'),
          ),
          const SizedBox(height: 50),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton.icon(
              icon: const Icon(Icons.logout, color: Colors.white),
              label: const Text("SE DÉCONNECTER",
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            ),
          ),
        ],
      ),
    );
  }
}
