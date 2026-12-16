import 'package:material_ui/material_ui.dart';

class PageCompteur extends StatefulWidget {
  PageCompteur({super.key});

  int _compteur = 0;

  @override
  State<PageCompteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<PageCompteur> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Page Compteur"),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Compteur",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text("${widget._compteur}", style: TextStyle(fontSize: 50)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: "Incrémenter le compteur",
        onPressed: () {
          debugPrint("Incrémentation du compteur");
          widget._compteur++;
          setState(() {
            debugPrint("Valeur du compteur: ${widget._compteur}");
          });
        },
        backgroundColor: Colors.red.shade900,
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
