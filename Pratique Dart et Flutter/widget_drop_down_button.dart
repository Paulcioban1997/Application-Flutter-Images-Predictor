import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
            title: const Text('Exercice 6 - Convertisseur'), centerTitle: true),
        body: const ConvertisseurTemp(),
      ),
    );
  }
}

class ConvertisseurTemp extends StatefulWidget {
  const ConvertisseurTemp({super.key});

  @override
  State<ConvertisseurTemp> createState() => _ConvertisseurTempState();
}

class _ConvertisseurTempState extends State<ConvertisseurTemp> {
  final TextEditingController _controller = TextEditingController();
  String? uniteDepart = 'Celsius';
  String? uniteArrivee = 'Fahrenheit';
  List<String> unites = ['Celsius', 'Fahrenheit', 'Kelvin'];
  String resultat = '';

  void convertir() {
    double? temp = double.tryParse(_controller.text);
    if (temp == null) {
      setState(() {
        resultat = 'Entrez une valeur valide';
      });
      return;
    }
    double? converted;

    // Conversion vers Celsius d'abord
    double celsius;
    if (uniteDepart == 'Celsius') {
      celsius = temp;
    } else if (uniteDepart == 'Fahrenheit') {
      celsius = (temp - 32) * 5 / 9;
    } else {
      celsius = temp - 273.15;
    }

    // Conversion de Celsius vers unit d'arrivée
    if (uniteArrivee == 'Celsius') {
      converted = celsius;
    } else if (uniteArrivee == 'Fahrenheit') {
      converted = (celsius * 9 / 5) + 32;
    } else {
      converted = celsius + 273.15;
    }

    setState(() {
      resultat = '${converted!.toStringAsFixed(2)} ${uniteArrivee![0]}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Température',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.thermostat),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const Text('De: ', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButton<String>(
                  value: uniteDepart,
                  isExpanded: true,
                  items: unites.map((String unite) {
                    return DropdownMenuItem<String>(
                      value: unite,
                      child: Text(unite),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      uniteDepart = newValue;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text('Vers: ', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 10),
              Expanded(
                child: DropdownButton<String>(
                  value: uniteArrivee,
                  isExpanded: true,
                  items: unites.map((String unite) {
                    return DropdownMenuItem<String>(
                      value: unite,
                      child: Text(unite),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      uniteArrivee = newValue;
                    });
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          ElevatedButton(
            onPressed: convertir,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 15),
              backgroundColor: Colors.blue,
            ),
            child: const Text('Convertir', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(height: 30),
          if (resultat.isNotEmpty)
            Card(
              color: Colors.blue[50],
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'Résultat: $resultat',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[900],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
