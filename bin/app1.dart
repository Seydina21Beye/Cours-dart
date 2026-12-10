import 'package:app1/models/etudiant.dart';
import 'package:app1/services/api_services.dart';
import 'package:app1/models/enseignant.dart';

Future<void> main() async {
  print("Salut le monde!");

  Etudiant e = Etudiant(
    prenom: "Oumar",
    nom: "Ndiaye",
    matricule: 12345,
    note: 15.5,
  );

  print(e.prenom);
  print(e.nom);
  print(e.matricule);
  print(e.moyenne);

  print("-" * 100);

  print(
    "${e.prenom} ${e.nom} ${e.matricule} ${e.moyenne}",
  ); // $ si vous voulez afficher une variable dans une chaîne de caractères

  const annee = 2026; //const pour une variable qui ne change pas

  print("L'année est $annee");

  e.set = 18.5; //Setter pour modifier la variable privée
  print(e.moyenne);
  print(e.toString());

  print("-" * 100);
  print(e); //Lorsqu'on met le nom de l'instance ça appelle automatiquement la méthode toString() de la classe Etudiant. Donc on peut l'écrire comme ça ou comme au dessus.

  Map<String, dynamic> etudiantMap = {
    "prenom": "Samuel",
    "nom": "Dupont",
    "matricule": 67890,
    "moyenne": 12.5,
    "note": 12.5,
  };
  //Map est une structure de données qui permet de stocker des paires clé-valeur. Ici on crée un Map avec les informations de l'étudiant.
  //dynamic est un type qui permet de stocker n'importe quel type de données. Ici on utilise dynamic car la valeur de la clé "moyenne" est un double et les autres sont des String ou int.

  print("-" * 100);
  print("Affichage du map");

  print(etudiantMap["prenom"]);
  print(etudiantMap["nom"]);
  print(etudiantMap["matricule"]);
  print(etudiantMap["moyenne"]);
  print(etudiantMap["note"]);

  Etudiant e2 = Etudiant(
    prenom: etudiantMap["prenom"],
    nom: etudiantMap["nom"],
    matricule: etudiantMap["matricule"],
    note: etudiantMap["note"],
  );

  print("|" * 100);
  print("La méthode FROM MAP");

  Etudiant e3 = Etudiant.fromMap(etudiantMap); //from Map est une méthode statique qui permet de créer un objet à partir d'un Map. Elle est utile pour récupérer les données d'une base de données ou d'une API.

  e3.set = 19;
  print(e3.toString());

  List<Map<String, dynamic>> etudiants = [
    {"prenom": "Cheikh", "nom": "Diop", "matricule": 11111, "note": 14.5},
    {"prenom": "Abdoulaye", "nom": "Coly", "matricule": 22222, "note": 16.0},
    {"prenom": "Abba", "nom": "Mbaye", "matricule": 33333, "note": 13.0},
  ];

  print("-" * 100);
  print("Utilisation de FOREACH");

  etudiants.forEach((et) {
    print(Etudiant.fromMap(et).toString());
  });

  //forEach est une méthode qui permet de parcourir une liste et d'appliquer une fonction à chaque élément de la liste. Ici on utilise forEach pour parcourir la liste des étudiants et afficher les informations de chaque étudiant.

  print("-" * 100);
  print("Utilisation de FOR IN");

  var resultat; // var est un mot clé qui permet de déclarer une variable sans préciser son type. Le type sera déterminé automatiquement par le compilateur en fonction de la valeur assignée à la variable. Ici on utilise var pour déclarer la variable resultat qui sera utilisée pour stocker les informations de chaque étudiant.

  for (var et in etudiants) {
    print(Etudiant.fromMap(et).toString());
  } 
  //for in est une boucle qui permet de parcourir une liste et d'appliquer une fonction à chaque élément de la liste. Ici on utilise for in pour parcourir la liste des étudiants et afficher les informations de chaque étudiant.

  //Pour le choix d'un package on doit vérifier si le package est vérifié par la communauté et s'il est maintenu régulièrement, la note du package, le nombre de likes et de téléchargements, la documentation et les exemples d'utilisation. On peut vérifier ces informations sur le site pub.dev.

  final result =await ApiServices.getData("https://jsonplaceholder.typicode.com/users");

  List<Map<String, dynamic>> value = List<Map<String, dynamic>>.from(result);

  print("-" * 100);

  for (var e in value) {
    print("${e["name"]} ${e["username"]} ${e["email"]}");
  }

  Enseignant enseignant = Enseignant(
    nom: "Diop",
    prenom: "Moussa",
    matricule: 234,
    matiere: "IA",
  );

  print("-" * 100);
  print("${enseignant.matricule} ${enseignant.nom} ${enseignant.prenom} ${enseignant.matiere}");

}

