// ignore_for_file: avoid_print
enum Categorie { roman, scienceFiction, histoire, biographie }

class Livre {
  String titre;
  String auteur;
  int annee = 2025;
  Categorie categorie;
  bool estEmprunte = false;

  Livre(this.titre, this.auteur, this.annee, this.categorie,
      [this.estEmprunte = false]);
  int get age => 2025 - annee;

  void emprunter() {
    estEmprunte = true;
    print("Le livre '$titre' a été emprunté.");
  }

  void retourner() {
    estEmprunte = false;
    print("Le livre '$titre' a ete retourner");
  }

  String afficherInfo() {
    return "Titre: $titre | Auteur: $auteur | "
        "Catégorie: $categorie | Emprunté: $estEmprunte";
  }
}

class Bibliotheque {
  List<Livre> livres = [];

  Bibliotheque()
      : livres =
            []; //Constructeur de la classe qui initialise la liste des livres

  int get nombreLivres =>
      livres.length; // getter qui retourne le nombre total de livres

  void ajouterLivre(Livre livre) {
    livres.add(livre);
  }

  List<Livre> rechercherParAuteur(String auteur) {
    //methode qui retourne une valeur
    List<Livre> resultats = [];

    for (Livre livre in livres) {
      if (livre.auteur == auteur) {
        resultats.add(livre);
      }
    }

    return resultats;
  }

  List<Livre> livresDisponibles() {
    List<Livre> disponibles = [];

    for (Livre livre in livres) {
      if (!livre.estEmprunte) {
        disponibles.add(livre);
      }
    }

    return disponibles;
  }
}

double calculerMoyenneAge(List<Livre> livres) {
  int somme = 0;

  for (Livre livre in livres) {
    somme += livre.age;
  }

  return somme / livres.length;
}

void afficherStatistiques(Bibliotheque biblio) {
  int total = biblio.livres.length;
  int disponibles = biblio.livresDisponibles().length;
  int empruntes = total - disponibles;

  print("Statistiques de la bibliothèque");
  print("Total de livres: $total");
  print("Livres disponibles: $disponibles");
  print("Livres empruntés: $empruntes");
}

void main() {
  Bibliotheque biblio = Bibliotheque();
  Livre l1 = Livre("1984", "George Orwell", 1949, Categorie.scienceFiction);
  Livre l2 = Livre("Animal Farm", "George Orwell", 1945, Categorie.roman);
  Livre l3 = Livre("Dune", "Frank Herbert", 1965, Categorie.scienceFiction);
  Livre l4 = Livre("Sapiens", "Yuval Noah Harari", 2011, Categorie.histoire);
  Livre l5 = Livre("Steve Jobs", "Walter Isaacson", 2011, Categorie.biographie);

  biblio.ajouterLivre(l1);
  biblio.ajouterLivre(l2);
  biblio.ajouterLivre(l3);
  biblio.ajouterLivre(l4);
  biblio.ajouterLivre(l5);

  print("Nombre de livres: ${biblio.nombreLivres}");
  print("Livres disponibles: ${biblio.livresDisponibles().length}");
  print(
      "Livres empruntés: ${biblio.nombreLivres - biblio.livresDisponibles().length}");

  l1.emprunter();
  l3.emprunter();

  afficherStatistiques(biblio);

  print("\n📚 Tous les livres :");
  for (Livre livre in biblio.livres) {
    print(livre.afficherInfo());
  }
  l1.retourner();
}
