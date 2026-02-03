// ignore_for_file: deprecated_member_use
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
          title: const Text('Exercice 7 - Radio Button'),
          centerTitle: true,
        ),
        body: const MyRadioButton(),
      ),
    );
  }
}

class MyRadioButton extends StatefulWidget {
  const MyRadioButton({super.key});

  @override
  State<MyRadioButton> createState() => _MyRadioButtonState();
}

class _MyRadioButtonState extends State<MyRadioButton> {
  String? _value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        const Text('Quel est le language utilisé par Flutter',
            style: TextStyle(fontSize: 20), textAlign: TextAlign.center),
        const SizedBox(height: 20),
        RadioListTile(
          title: const Text('Java'),
          value: 'Java',
          groupValue: _value,
          onChanged: (value) {
            setState(() {
              _value = value;
            });
          },
        ),
        const SizedBox(height: 20),
        RadioListTile(
          title: const Text('Dart'),
          value: 'Dart',
          groupValue: _value,
          onChanged: (value) {
            setState(() {
              _value = value;
            });
          },
        ),
        const SizedBox(height: 20),
        RadioListTile(
          title: const Text('Python'),
          value: 'Python',
          groupValue: _value,
          onChanged: (value) {
            setState(() {
              _value = value;
            });
          },
        ),
        const SizedBox(height: 20),
        RadioListTile(
          title: const Text('JavaScript'),
          value: 'JavaScript',
          groupValue: _value,
          onChanged: (value) {
            setState(() {
              _value = value;
            });
          },
        ),
      ],
    );
  }
}
