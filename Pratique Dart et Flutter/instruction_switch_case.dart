// ignore_for_file: avoid_print
void main() {
  String mois = "Decembre";

  switch (mois) {
    case "Janvier": // Removed the extraneous '1 :'
      print("1");
      break;

    case "Fevrier":
      print("2");
      break;

    case "Mars":
      print("3");
      break;

    case "Avril":
      print("4");
      break;

    case "Mai":
      print("5");
      break;

    case "Juin":
      print("6");
      break;

    case "Juillet":
      print("7");
      break;

    case "Aout":
      print("8");
      break;

    case "Septembre":
      print("9");
      break;

    case "Octobre":
      print("10");
      break;

    case "Novembre":
      print("11");
      break;

    case "Decembre":
      print("12");
      break;

    default:
      print("Mois inconnu");
  }
}
