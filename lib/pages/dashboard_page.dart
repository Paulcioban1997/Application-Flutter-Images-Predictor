import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mes Statistiques',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 1, 9, 244),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: DatabaseHelper.instance.getStats(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final stats = snapshot.data as Map;

          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ListTile(
                leading:
                    const Icon(Icons.analytics, color: Colors.blue, size: 30),
                title: const Text("Total des analyses"),
                trailing: Text("${stats['total']}",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const Divider(),
              ListTile(
                leading:
                    const Icon(Icons.speed, color: Colors.orange, size: 30),
                title: const Text("Confiance moyenne"),
                trailing: Text(
                    "${(stats['avgConfidence'] * 100).toStringAsFixed(1)}%",
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.star, color: Colors.teal, size: 30),
                title: const Text("Objet le plus détecté"),
                subtitle: Text("${stats['topClass'] ?? 'Aucun'}"),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(15),
                color: Colors.blue[50],
                child: const Text(
                  "Conseil : Prenez vos photos avec une bonne lumière pour de meilleurs résultats !",
                  style: TextStyle(fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
