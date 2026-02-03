class AIService {
  Future<String> envoyerMessage(String text) async {
    await Future.delayed(const Duration(seconds: 1));
    return "Réponse simulée pour : $text";
  }
}
