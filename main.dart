import 'package:flutter/material.dart';
import 'ai_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chat IA',
      theme: ThemeData.dark(),
      home: const ChatPage(),
    );
  }
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController controller = TextEditingController();
  final AIService ai = AIService();

  String reponse = "";
  bool loading = false;

  Future<void> envoyer() async {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() => loading = true);

    final result = await ai.envoyerMessage(text);

    setState(() {
      reponse = result;
      loading = false;
    });

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ChatBot IA")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Écris un message…",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: envoyer,
              child: const Text("Envoyer"),
            ),
            const SizedBox(height: 20),
            loading
                ? const CircularProgressIndicator()
                : Text(
                    reponse,
                    style: const TextStyle(fontSize: 16),
                  ),
          ],
        ),
      ),
    );
  }
}
