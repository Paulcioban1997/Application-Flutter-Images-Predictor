// ignore_for_file: avoid_print
// Dart
class Compte {
  double _solde;

  Compte(this._solde);

  double get solde => _solde;

  set solde(double val) {
    if (val >= 0) {
      _solde = val;
    }
  }
}

void main() {
  var compte = Compte(1000.0);
  print("Solde initial : ${compte.solde}");

  compte.solde = 200.0; // Utilisation du setter
  print("Nouveau solde : ${compte.solde}");

  compte.solde = -50.0; // Setter ignore la valeur négative
  print("Solde après assignation invalide : ${compte.solde}");
}
