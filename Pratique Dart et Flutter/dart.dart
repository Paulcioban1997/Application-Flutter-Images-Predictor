// ignore_for_file: avoid_print
void main() {
  List<String> couleurs = ["rouge", "vert", "bleu"];
  int numero = 1;
  for (var couleur in couleurs) {
    print("$numero: $couleur");
    numero++;
  }

  for (var entry in couleurs.asMap().entries) {
    print("${entry.key + 1}: ${entry.value}");
  }
}
