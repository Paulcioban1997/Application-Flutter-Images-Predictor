// ignore_for_file: avoid_print
void main() {
  int age = 15;
  String categorie;
  if (age < 13) {
    categorie = 'Tous publics';
  } else if (age < 16) {
    categorie = 'Adolescents';
  } else if (age < 18) {
    categorie = 'Jeunes adultes';
  } else {
    categorie = 'Adultes';
  }

  print('Catégorie: $categorie');
}
