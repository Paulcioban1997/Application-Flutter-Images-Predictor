// ignore_for_file: avoid_print
class Robot {
  String nom;
  List<String> outils;

  Robot(this.nom) : outils = [];

  void ajouterOutils(String outil) {
    outils.add(outil);
  }

  //Boucles integrer dans la classe for in

  void afficherOutils() {
    for (var outil in outils) {
      print("$nom a loutil : $outil");
    }
  }

  //Boucle for

  void afficherAvecIndex() {
    for (int i = 0; i < outils.length; i++) {
      print("Position $i : ${outils[i]}");
    }
  }
  //Boucle while quand tu veux un controle manuel

  void scannerInventaire() {
    int i = 0;
    while (i < outils.length) {
      print("Scan de : ${outils[i]}");
      i++;
    }
  }

  // Do-While executer au moins 1 fois

  void diagnostic() {
    int cycles = 0;

    do {
      print("Diagnostic cycle : $cycles");
      cycles++;
    } while (cycles < 1);
  }

  //For Each

  void afficherForEach() {
    for (var outil in outils) {
      print("Analyse de : $outil");
    }
  }
}

//Heritage : un robot ingenieur specialiser

class RobotIngenieur extends Robot {
  RobotIngenieur(String nom) : super(nom);

  void reparer() {
    for (var outil in outils) {
      print("$nom utilise $outil pour reparer un module.");
    }
  }
}

//Abstract Class

abstract class Machine {
  void initialiser();
  void executerCycle();
}

//Interface

abstract class IAControl {
  void analyser();
  void prendreDecision();
}

class RobotAvance extends Robot implements IAControl {
  RobotAvance(String nom) : super(nom);

  @override
  void analyser() {
    print("Analyse via IA...");
    for (var outil in outils) {
      print("IA analyse : $outil");
    }
  }

  @override
  void prendreDecision() {
    print("Decision prise apres analyse.");
  }
}

//Polymorphisme avec boucles

void executerAcions(List<IAControl> machines) {
  for (var machine in machines) {
    machine.analyser();
    machine.prendreDecision();
  }
}

void main() {
  Robot robot = Robot("Alpha");
  robot.ajouterOutils("Scanner");
  robot.ajouterOutils("Caméra");

  // Test des méthodes déplacées dans la classe
  robot.afficherOutils();
  robot.afficherAvecIndex();

  RobotIngenieur robotIngenieur = RobotIngenieur("Beta");
  robotIngenieur.ajouterOutils("Scanner");
  robotIngenieur.ajouterOutils("Caméra");

  RobotAvance robotAvance = RobotAvance("Gamma");
  robotAvance.ajouterOutils("Scanner");
  robotAvance.ajouterOutils("Caméra");

  // executerAcions attend des objets de type IAControl.
  // Seul RobotAvance implémente cette interface.
  executerAcions([robotAvance]);
}
