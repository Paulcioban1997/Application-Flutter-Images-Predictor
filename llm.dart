import 'package:http/http.dart' as http;
import 'dart:convert';

class AIService {
  final String apiKey = "TON_API_KEY_ICI";

  Future<String> envoyerMessage(String message) async {
    final url = Uri.parse("https://api.openai.com/v1/chat/completions");

    final body = {
      "model": "gpt-4o-mini",
      "messages": [
        {"role": "user", "content": message}
      ]
    };

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $apiKey",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      return "Erreur API : ${response.body}";
    }

    final data = jsonDecode(response.body);
    return data["choices"][0]["message"]["content"];
  }
}
