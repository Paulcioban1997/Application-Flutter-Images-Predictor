// ignore_for_file: avoid_print
void main() {
  // 1. Créer une liste contenant 5 notes
  List<double> notes = [
    1.0,
    2.0,
    3.0,
    4.0,
    5.0,
    6.0,
    7.0,
    8.0,
    9.0,
    10.0,
    11.0,
    12.0,
    13.0,
    14.0,
    15.0,
    16.0,
    17.0,
    18.0,
    19.0,
    20.0,
    96.0,
  ];

  // Variables pour les calculs
  double somme = 0;
  int notesSuperieuresOuEgalesA10 = 0;

  // 2. Calcul des stats
  // On peut utiliser reduce pour min/max ou le faire dans une boucle.
  // Utilisons reduce pour l'exemple de concision, et une boucle pour la somme et le décompte.
  for (double note in notes) {
    somme += note;
    if (note >= 10) {
      notesSuperieuresOuEgalesA10++;
    }
  }

  double moyenne = somme / notes.length;

  double noteMax = notes[0]; // On commence avec la première note
  double noteMin = notes[0];

  for (int i = 1; i < notes.length; i++) {
    double noteActuelle = notes[i];

    // Trouver le max
    if (noteActuelle > noteMax) {
      noteMax = noteActuelle;
    }

    // Trouver le min
    if (noteActuelle < noteMin) {
      noteMin = noteActuelle;
    }
  }
  // Affichage des statistiques globales
  print("--- Statistiques de la classe ---");
  print(
    "Moyenne des notes : ${moyenne.toStringAsFixed(2)}",
  ); // toStringAsFixed pour un affichage propre
  print("Note la plus haute : $noteMax");
  print("Note la plus basse : $noteMin");
  print("Nombre de notes >= 10 : $notesSuperieuresOuEgalesA10");
  print(""); // Saut de ligne

  // 3. Pour chaque note, afficher numéro, valeur et appréciation
  print("--- Détail par élève ---");
  for (int i = 0; i < notes.length; i++) {
    double note = notes[i];
    int numero = i + 1; // Numéro 1, 2, 3...
    String appreciation;

    if (note >= 16) {
      appreciation = "Excellent";
    } else if (note >= 14) {
      appreciation = "Très bien";
    } else if (note >= 12) {
      appreciation = "Bien";
    } else if (note >= 10) {
      appreciation = "Assez bien";
    } else {
      appreciation = "Insuffisant";
    }

    print("Élève $numero : $note/20 -> $appreciation");
  }
  print("");

  // 4. Mention finale à partir de la moyenne
  print("--- Mention Finale ---");
  String mention;
  if (moyenne >= 16) {
    mention = "Mention Très Bien";
  } else if (moyenne >= 14) {
    mention = "Mention Bien";
  } else if (moyenne >= 12) {
    mention = "Mention Assez Bien";
  } else if (moyenne >= 10) {
    mention = "Mention Passable";
  } else {
    mention = "Non admis";
  }

  print("Moyenne générale : ${moyenne.toStringAsFixed(2)} -> $mention");
}
