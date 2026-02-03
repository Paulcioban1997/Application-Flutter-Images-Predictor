import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class CnnService {
  Interpreter? _interpreter;
  List<String>? _labels;

  Future<void> loadModel() async {
    try {
      _interpreter =
          await Interpreter.fromAsset('assets/models/model_unquant.tflite');
      debugPrint('Modèle chargé avec succès');

      final labelsData =
          await rootBundle.loadString('assets/models/labels.txt');
      _labels = labelsData
          .split('\n')
          .where((s) => s.isNotEmpty)
          .map((s) => s.trim())
          .toList();
      debugPrint('Étiquettes chargées: $_labels');
    } catch (e) {
      debugPrint("Erreur lors du chargement du modèle: $e");
      rethrow;
    }
  }

  Future<Map<String, dynamic>> predict(File imageFile) async {
    if (_interpreter == null) {
      await loadModel();
    }

    final imageBytes = await imageFile.readAsBytes();
    final image = img.decodeImage(imageBytes);

    if (image == null) return {'label': 'Erreur image', 'confidence': 0.0};

    final imageInput = img.copyResize(image, width: 224, height: 224);

    var input = Float32List(1 * 224 * 224 * 3);
    int pixelIndex = 0;

    for (var y = 0; y < 224; y++) {
      for (var x = 0; x < 224; x++) {
        final pixel = imageInput.getPixel(x, y);

        input[pixelIndex++] = pixel.r / 255.0;
        input[pixelIndex++] = pixel.g / 255.0;
        input[pixelIndex++] = pixel.b / 255.0;
      }
    }

    debugPrint(
        "DEBUG INPUT (First 5 pixels): [${input.sublist(0, 15).join(', ')}]");

    var inputReshaped = input.reshape([1, 224, 224, 3]);

    var output =
        List.generate(1, (index) => List.filled(_labels?.length ?? 1, 0.0));

    try {
      _interpreter!.run(inputReshaped, output);
    } catch (e) {
      debugPrint("Erreur pendant l'exécution du modèle: $e");
      return {'label': 'Erreur modèle', 'confidence': 0.0};
    }

    debugPrint("\n--- RÉSULTATS DÉTAILLÉS ---");
    List<double> probabilities = List<double>.from(output[0]);
    double maxScore = 0.0;
    int maxIndex = 0;

    for (int i = 0; i < probabilities.length; i++) {
      String labelName =
          (_labels != null && i < _labels!.length) ? _labels![i] : "Inconnu $i";
      debugPrint(
          "$labelName : ${(probabilities[i] * 100).toStringAsFixed(2)}%");

      if (probabilities[i] > maxScore) {
        maxScore = probabilities[i];
        maxIndex = i;
      }
    }
    debugPrint("---------------------------\n");

    String label = _labels != null && _labels!.length > maxIndex
        ? _labels![maxIndex]
        : "Inconnu";

    label = label.replaceAll(RegExp(r'^\d+\s*'), '');

    List<Map<String, dynamic>> allPredictions = [];
    for (int i = 0; i < probabilities.length; i++) {
      String l =
          (_labels != null && i < _labels!.length) ? _labels![i] : "Inconnu $i";
      l = l.replaceAll(RegExp(r'^\d+\s*'), '');
      allPredictions.add({
        'label': l,
        'confidence': probabilities[i],
      });
    }
    allPredictions.sort((a, b) => b['confidence'].compareTo(a['confidence']));

    return {
      'label': label,
      'confidence': maxScore,
      'allPredictions': allPredictions,
    };
  }

  void dispose() {
    _interpreter?.close();
  }
}
