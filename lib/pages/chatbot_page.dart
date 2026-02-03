import 'package:flutter/material.dart';

class ChatbotPage extends StatefulWidget {
  final String? prediction;
  final double? confidence;

  const ChatbotPage({super.key, this.prediction, this.confidence});

  @override
  State<ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<ChatbotPage> {
  final List<Map<String, String>> _messages = [];
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _messages.add({
      'role': 'ia',
      'text':
          'Bonjour ! Je suis votre Expert IA. Je peux répondre à vos questions.'
    });

    if (widget.prediction != null) {
      _messages.add({
        'role': 'ia',
        'text': 'Vous avez analysé un(e) : ${widget.prediction}.'
      });
    }
  }

  void _repondre(String texteUtilisateur) {
    String reponse = "";
    String texteBas = texteUtilisateur.toLowerCase();
    String objet = widget.prediction ?? "votre image";

    if (texteBas.contains("bonjour") || texteBas.contains("salut")) {
      reponse =
          "Bonjour ! Comment puis-je vous aider pour votre analyse de $objet ?";
    } else if (texteBas.contains("comment") || texteBas.contains("pourquoi")) {
      reponse =
          "J'ai analysé les formes et les couleurs de l'image pour trouver $objet.";
    } else if (texteBas.contains("merci")) {
      reponse = "De rien ! Avez-vous une autre question ?";
    } else {
      reponse =
          "C'est très intéressant. Je continue d'apprendre sur l'analyse de $objet !";
    }

    setState(() {
      _messages.add({'role': 'ia', 'text': reponse});
    });
  }

  void _envoyerMessage() {
    String texte = _controller.text.trim();
    if (texte.isEmpty) return;

    setState(() {
      _messages.add({'role': 'moi', 'text': texte});
      _controller.clear();
      _repondre(texte);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assistant IA Expert',
            style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 1, 9, 244),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                bool estIA = message['role'] == 'ia';

                return Align(
                  alignment:
                      estIA ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: estIA ? Colors.grey[200] : Colors.blue,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      message['text']!,
                      style: TextStyle(
                        color: estIA ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Posez votre question...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.blue),
                  onPressed: _envoyerMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
