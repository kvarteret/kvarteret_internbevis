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

  InternKortVerv? _highestTierVerv;
  /**
   * Sørger for at appen prioriterer interne verv før eksterne verv
   */
  final Map<int, int> _tierMapping = {
    0: 0,
    1: 1,
    4: 2,
    2: 3,
    3: 4,
  };

  InternKortVerv? get _getHighestTierVerv {
    if (_highestTierVerv == null && aktiveVerv.isNotEmpty) {
      _highestTierVerv = aktiveVerv.reduce((a, b) {
        int mappedTierA = _tierMapping[a.rabattTrinn] ?? 0;
        int mappedTierB = _tierMapping[b.rabattTrinn] ?? 0;
        return mappedTierA > mappedTierB ? a : b;
      });
    }
    return _highestTierVerv;
  }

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

  int get highestTier {
    if (aktiveVerv.isEmpty) return 0;
    return _getHighestTierVerv?.rabattTrinn ?? 0;
  }

  String get highestTierGroup {
    if (aktiveVerv.isEmpty) return '';
    return _getHighestTierVerv?.gruppe ?? '';
  }

  String get highestTierName {
    if (aktiveVerv.isEmpty) return '';
    return _getHighestTierVerv?.navn ?? '';
  }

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
  int rabattTrinn;

  InternKortVerv({
    required this.navn,
    required this.gruppe,
    required this.signertKontrakt,
    required this.rabattTrinn,
  });

  factory InternKortVerv.fromJson(Map<String, dynamic> json) {
    return InternKortVerv(
      navn: json['navn'],
      gruppe: json['gruppe'],
      signertKontrakt: json['signertKontrakt'],
      rabattTrinn: json['rabattTrinn'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'navn': navn,
      'gruppe': gruppe,
      'signertKontrakt': signertKontrakt,
      'rabattTrinn': rabattTrinn,
    };
  }
}
