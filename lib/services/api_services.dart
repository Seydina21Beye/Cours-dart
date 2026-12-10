import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiServices {
  static dynamic getData(String url) async { // async permet de dire que la fonction est asynchrone. Elle peut donc contenir des opérations qui prennent du temps, comme des requêtes HTTP. Elle retourne un Future, qui est un objet qui représente une valeur qui sera disponible dans le futur.
    try {
      var response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        var value = jsonDecode(response.body);
        return value;
      }else{
        throw ("Code : ${response.statusCode} Raison: ${response.reasonPhrase}"); //throw permet de lancer une exception. Ici on lance une exception avec un message qui contient le code et la raison de l'erreur. Cela permet de savoir pourquoi la requête a échoué.
      }
    } catch (e, stacktrace) { //stacktrace est une variable qui permet de récupérer la trace de l'erreur. Elle est utile pour déboguer le code.
      print("$e $stacktrace");
    }
  }
}
