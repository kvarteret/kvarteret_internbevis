import 'package:intern_bevis_kvarteret/Models/User.dart';

class Demouser {
  static User getDemoUser() {
    return User(
      id: 0,
      fornavn: "Demo",
      etternavn: "Bruker",
      fodselsdato: DateTime(2000, 1, 1),
      opprettet: DateTime.now(),
      gyldigTil: DateTime.now().add(Duration(days: 180)),
      pingvinPoengSum: 42,
      aktiveVerv: [],
      dagensOrd: "Velkommen til demo-modus!",
      bildeUrl: "assets/images/launch.png",
    );
  }
}
