class Etudiant {
  // late String prenom; late permet de déclarer une variable qui sera initialisée plus tard
  // late String nom;
  // late int matricule;
  // late double _moyenne; //Underscore est équivalent à une variable privée

  //final String prenom; //final pour que la variable ne soit pas modifiable après l'initialisation
  //final String nom;
  // final int matricule;
  //double _moyenne=0;

  String prenom;
  String nom;
  int matricule;
  double note;
  double _moyenne = 0;

  //Etudiant(this.prenom, this.nom, this.matricule, this._moyenne);

  //constructeur avec arguments nommés
  Etudiant({
    required this.prenom,
    required this.nom,
    required this.matricule,
    required this.note,
  });
  // Les arguments n'acceptent pas les variables avec underscore car elles sont privées. Donc on ne peut pas les utiliser dans le constructeur.

  double get moyenne => _moyenne; //Getter pour accéder à la variable privée

  set set(double x) {
    if (x >= 0 && x <= 20) {
      _moyenne = x;
    } else {
      print("La moyenne doit être comprise entre 0 et 20.");
    }
  }

  @override
  String toString() {
    return "Matricule: $matricule: $nom $prenom a $_moyenne de moyenne";
  } //toString() est une méthode qui permet de retourner une chaîne de caractères représentant l'objet. Elle est appelée automatiquement lorsque l'on utilise print() sur un objet.

 static  Etudiant fromMap(Map<String, dynamic> et) {
    return Etudiant(
      prenom: et["prenom"],
      nom: et["nom"],
      matricule: et["matricule"],
      note: et["note"],
    );
  } 
  //constructeur qui permet de créer un objet à partir d'un Map. Il est utile pour récupérer les données d'une base de données ou d'une API.
  //static permet de créer une méthode qui n'a pas besoin d'une instance de la classe pour être appelée. On peut l'appeler directement avec le nom de la classe. Ici on l'appelle avec Etudiant.fromMap().
}
