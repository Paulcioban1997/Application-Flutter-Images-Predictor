// ignore_for_file: avoid_print
//Dart Atributs

class Personne {
  String nom;
  int age;

  Personne(this.nom, this.age);
}

void main() {
  Personne p = Personne("Alice", 25);
  print("Nom : ${p.nom}, Âge : ${p.age}");
}
