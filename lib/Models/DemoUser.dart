import 'package:intern_bevis_kvarteret/Models/User.dart';

class Demouser {
  static User getDemoUser() {
    return User(
      id: 0,
      fornavn: "Bar",
      etternavn: "Pingvin",
      fodselsdato: DateTime(2000, 1, 1),
      opprettet: DateTime.now(),
      gyldigTil: DateTime.now().add(Duration(days: 180)),
      pingvinPoengSum: 42,
      aktiveVerv: [
        InternKortVerv(
          navn: "Medlem",
          gruppe: "PR-Etaten",
          signertKontrakt: true,
          rabattTrinn: 2,
        )
      ],
      dagensOrd: "Dagens ord: eplepingvin",
      bildeUrl: "assets/images/demopingvin.png",
    );
  }
}
