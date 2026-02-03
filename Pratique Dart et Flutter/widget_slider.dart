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
        appBar: AppBar(title: const Text('Exercice 5 - Slider Volume')),
        body: const VolumeControl(),
      ),
    );
  }
}

class VolumeControl extends StatefulWidget {
  const VolumeControl({super.key});

  @override
  State<VolumeControl> createState() => _VolumeControlState();
}

class _VolumeControlState extends State<VolumeControl> {
  double volume = 25;

  IconData getVolumeIcon() {
    if (volume == 0) return Icons.volume_off;
    if (volume <= 30) return Icons.volume_mute;
    if (volume <= 70) return Icons.volume_down;
    return Icons.volume_up;
  }

  Color getVolumeColor() {
    if (volume <= 30) return Colors.green;
    if (volume <= 70) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            getVolumeIcon(),
            size: 100,
            color: getVolumeColor(),
          ),
          const SizedBox(height: 20),
          Text(
            'Volume : ${volume.round()} %',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: getVolumeColor(),
            ),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40.0),
            child: Slider(
              value: volume,
              min: 0,
              max: 100,
              activeColor: getVolumeColor(),
              divisions: 100,
              label: volume.round().toString(),
              onChanged: (double value) {
                setState(() {
                  volume = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}
