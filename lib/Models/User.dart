import '../Services/TierManager.dart';

class User {
  int id;
  String fornavn;
  String etternavn;
  DateTime fodselsdato;
  DateTime opprettet;
  DateTime gyldigTil;
  String? bildeUrl;
  int pingvinPoengSum;
  List<InternKortVerv> aktiveVerv;
  String dagensOrd;

  User({
    required this.id,
    required this.fornavn,
    required this.etternavn,
    required this.fodselsdato,
    required this.opprettet,
    required this.gyldigTil,
    this.bildeUrl,
    required this.pingvinPoengSum,
    required this.aktiveVerv,
    required this.dagensOrd,
  });

  int get highestTier => TierManager().getHighestTier(aktiveVerv);
  String get highestTierGroup => TierManager().getHighestTierGroup(aktiveVerv);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fornavn: json['fornavn'],
      etternavn: json['etternavn'],
      fodselsdato: DateTime.parse(json['fodselsdato']),
      opprettet: DateTime.parse(json['opprettet']),
      gyldigTil: DateTime.parse(json['gyldigTil']),
      bildeUrl: json['bildeUrl'],
      pingvinPoengSum: json['pingvinPoengSum'],
      aktiveVerv: (json['aktiveVerv'] as List)
          .map((verv) => InternKortVerv.fromJson(verv))
          .toList(),
      dagensOrd: json['dagensOrd'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fornavn': fornavn,
      'etternavn': etternavn,
      'fodselsdato': fodselsdato.toIso8601String(),
      'opprettet': opprettet.toIso8601String(),
      'gyldigTil': gyldigTil.toIso8601String(),
      'bildeUrl': bildeUrl,
      'pingvinPoengSum': pingvinPoengSum,
      'aktiveVerv': aktiveVerv.map((verv) => verv.toJson()).toList(),
      'dagensOrd': dagensOrd,
    };
  }
}

class InternKortVerv {
  String navn;
  String gruppe;
  bool signertKontrakt;

  InternKortVerv({
    required this.navn,
    required this.gruppe,
    required this.signertKontrakt,
  });

  factory InternKortVerv.fromJson(Map<String, dynamic> json) {
    return InternKortVerv(
      navn: json['navn'],
      gruppe: json['gruppe'],
      signertKontrakt: json['signertKontrakt'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'navn': navn,
      'gruppe': gruppe,
      'signertKontrakt': signertKontrakt,
    };
  }
}
