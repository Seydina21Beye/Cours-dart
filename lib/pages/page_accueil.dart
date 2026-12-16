import 'package:material_ui/material_ui.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.search),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {
              debugPrint("Navigation vers la page de profil"); // Cette ligne affiche un message de débogage dans la console lorsque l'utilisateur appuie sur l'icône de profil. Cela peut être utile pour suivre le flux de navigation dans l'application.
              Navigator.pushNamed(context, '/PageProfil'); // Cette ligne utilise le Navigator pour pousser une nouvelle route sur la pile de navigation. La route est identifiée par le nom '/PageProfil', ce qui signifie que l'utilisateur sera redirigé vers la page de profil lorsqu'il appuie sur l'icône de profil.
            },
            icon: Icon(Icons.person), // L'icône de l'utilisateur est affichée dans la barre d'application. Lorsque l'utilisateur appuie sur cette icône, il est redirigé vers la page de profil.
            tooltip: "Voir la page de profil", // Le tooltip est un texte d'aide qui s'affiche lorsque l'utilisateur survole l'icône avec la souris ou appuie longuement sur l'icône sur un appareil tactile.
          ),
          IconButton(
            color: Colors.white,
            onPressed: () {
              debugPrint("Navigation vers la page de paramètres");
              Navigator.pushNamed(context, '/PageParametres');
            },
            icon: Icon(Icons.settings),
            tooltip: "Voir la page de paramètres",
          ),
          IconButton(
            tooltip: "Accéder à la page de compteur",
            onPressed: () {
              debugPrint("Navigation vers la page de compteur");
              Navigator.pushNamed(context, '/PageCompteur');
            },
            icon: Icon(Icons.countertops),
          ),
        ],
        title: Text("Accueil"), // Le titre de la page d'accueil, affiché dans la barre d'application.
        backgroundColor:
            Colors.deepOrange, // La couleur de fond de la page d'accueil.
        foregroundColor: Colors
            .white, // La couleur du texte et des icônes sur la page d'accueil.
      ),
      body: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Container(
            width: double.infinity,

            child: Column(
              spacing: 20,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Bienvenu sur l\'application !'),
                Container(width: 200, height: 200, color: Colors.blue),
                Text('Cette application est fonctionnelle.'),
                Container(
                  width: 200,
                  height: 800,
                  margin: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.shade900,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
