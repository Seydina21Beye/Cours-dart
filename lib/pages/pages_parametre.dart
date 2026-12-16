import 'package:material_ui/material_ui.dart';

class PageParametres extends StatelessWidget {
  const PageParametres({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false, // Cette ligne empêche l'affichage automatique du bouton de retour dans la barre d'application. Cela peut être utile si vous souhaitez personnaliser la navigation ou si vous ne voulez pas que l'utilisateur puisse revenir à la page précédente.
        title: const Text("Paramètres"),
      ),
      body: Center(
      ),
    );
  }
}
