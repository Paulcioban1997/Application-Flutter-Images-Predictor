import 'package:flutter/material.dart';
import 'dart:io';
import '../services/cnn_service.dart';
import 'package:image_picker/image_picker.dart';
import '../database/database_helper.dart';

class PredictionPage extends StatefulWidget {
  final File? image;
  const PredictionPage({super.key, this.image});

  @override
  State<PredictionPage> createState() => _PredictionPageState();
}

class _PredictionPageState extends State<PredictionPage> {
  final _service = CnnService();
  File? _monImage;
  String _resultat = "En attente...";
  double _confiance = 0.0;
  bool _enChargement = false;

  @override
  void initState() {
    super.initState();
    _monImage = widget.image;
    if (_monImage != null) {
      _calculerIA();
    }
  }

  void _calculerIA() {
    setState(() {
      _enChargement = true;
    });

    _service.loadModel().then((fini) {
      _service.predict(_monImage!).then((reponse) {
        setState(() {
          _resultat = reponse['label'];
          _confiance = reponse['confidence'];
          _enChargement = false;
        });

        DatabaseHelper.instance.insertPrediction({
          'label': reponse['label'],
          'confidence': reponse['confidence'],
          'image_path': _monImage!.path,
          'date': DateTime.now().toIso8601String(),
        });
      });
    });
  }

  void _ouvrirGalerie() {
    ImagePicker().pickImage(source: ImageSource.gallery).then((photo) {
      if (photo != null) {
        setState(() {
          _monImage = File(photo.path);
          _calculerIA();
        });
      }
    });
  }

  void _ouvrirCamera() {
    ImagePicker().pickImage(source: ImageSource.camera).then((photo) {
      if (photo != null) {
        setState(() {
          _monImage = File(photo.path);
          _calculerIA();
        });
      }
    });
  }

  void _direMerci() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Merci ! Votre avis aide l'IA.")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Analyse IA',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color.fromARGB(255, 1, 9, 244),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            if (_monImage != null) Image.file(_monImage!, height: 200),
            const SizedBox(height: 30),
            if (_enChargement)
              const CircularProgressIndicator()
            else
              Column(
                children: [
                  Text(
                    _resultat.toUpperCase(),
                    style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue),
                  ),
                  Text(
                    "Confiance : ${(_confiance * 100).toStringAsFixed(1)}%",
                    style: const TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  const SizedBox(height: 20),
                  const Text("Est-ce correct ?"),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.thumb_up,
                            color: Colors.green, size: 35),
                        onPressed: _direMerci,
                      ),
                      const SizedBox(width: 20),
                      IconButton(
                        icon: const Icon(Icons.thumb_down,
                            color: Colors.red, size: 35),
                        onPressed: _direMerci,
                      ),
                    ],
                  ),
                ],
              ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: _ouvrirCamera,
                  icon: const Icon(Icons.camera_alt),
                  label: const Text("Photo"),
                ),
                ElevatedButton.icon(
                  onPressed: _ouvrirGalerie,
                  icon: const Icon(Icons.image),
                  label: const Text("Galerie"),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/chatbot',
                    arguments: {'prediction': _resultat}),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                ),
                child: const Text("PARLER À L'EXPERT IA",
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
