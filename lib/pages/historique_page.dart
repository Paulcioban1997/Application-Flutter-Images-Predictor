import 'dart:io';
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class HistoriquePage extends StatefulWidget {
  const HistoriquePage({super.key});

  @override
  State<HistoriquePage> createState() => _HistoriquePageState();
}

class _HistoriquePageState extends State<HistoriquePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon Historique',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 1, 9, 244),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
        elevation: 0,
      ),
      body: FutureBuilder(
        future: DatabaseHelper.instance.queryAllPredictions(),
        builder: (context, snapshot) {
          if (snapshot.data == null) {
            return const Center(child: CircularProgressIndicator());
          }

          List mesAnalyses = snapshot.data as List;

          if (mesAnalyses.isEmpty) {
            return const Center(child: Text("Aucun historique."));
          }

          return ListView.builder(
            itemCount: mesAnalyses.length,
            itemBuilder: (context, index) {
              final item = mesAnalyses[index];
              return ListTile(
                leading: Image.file(
                  File(item['image_path']),
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                  errorBuilder: (ctx, err, stack) => const Icon(Icons.image),
                ),
                title: Text(item['label'].toString().toUpperCase()),
                subtitle: Text("Confiance : ${item['confidence']}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    DatabaseHelper.instance
                        .deletePrediction(item['id'])
                        .then((val) {
                      setState(() {});
                    });
                  },
                ),
                onTap: () {
                  Navigator.pushNamed(context, '/prediction',
                      arguments: File(item['image_path']));
                },
              );
            },
          );
        },
      ),
    );
  }
}
