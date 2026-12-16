import 'package:material_ui/material_ui.dart';
import 'package:tp_devmobile/pages/page_accueil.dart';
import 'package:tp_devmobile/pages/page_404.dart';
import 'package:tp_devmobile/pages/page_profil.dart';
import 'package:tp_devmobile/pages/pages_parametre.dart';
import 'package:tp_devmobile/pages/pages_compteur.dart';

void main() {
  runApp(const MonApplicationDeTest());
}

class MonApplicationDeTest extends StatelessWidget {
  const MonApplicationDeTest({super.key}); // ici super.key est utilisé pour passer la clé au constructeur de la classe parente (StatelessWidget). Cela permet de gérer correctement l'état et l'identité du widget dans l'arbre des widgets.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Cette ligne désactive le bandeau de débogage affiché dans le coin supérieur droit de l'application lors de l'exécution en mode debug.
      title: "INGC2 - TP DevMobile", // Le titre de l'application, qui peut être utilisé par le système d'exploitation pour identifier l'application.
      home: const PageAccueil(),
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => Page404());
      },
      routes: { // Ici, nous définissons les routes de l'application. Chaque route est associée à un nom (une chaîne de caractères) et à une fonction qui retourne le widget correspondant à cette route.
        '/PageAccueil': (context) => const PageAccueil(),
        '/Page404': (context) => const Page404(),
        '/PageProfil': (context) => const PageProfil(),
        '/PageParametres': (context) => const PageParametres(),
        '/PageCompteur':(context) => PageCompteur(),
      }, // Ici, nous définissons la page d'accueil de l'application.
    ); //ici, MaterialApp est le widget racine de l'application Flutter. Il fournit des fonctionnalités de base telles que la navigation, le thème et la gestion des routes.
  }
}
