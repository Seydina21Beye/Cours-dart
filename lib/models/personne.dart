abstract class Personne { //abstract class
  final String nom;
  final String prenom;
  final int matricule;

  Personne({required this.nom, required this.prenom, required this.matricule}); //constructeur avec arguments nommés

  String getNom();
  String getPrenom();
}
