class User {
  String id;
  String fornavn;
  String etternavn;
  String email;
  DateTime fodselsdato;
  DateTime oprettet;
  DateTime gyldigTil;
  String bildeUrl;
  String verv;
  String gruppe;

  User({
    required this.id,
    required this.fornavn,
    required this.etternavn,
    required this.email,
    required this.fodselsdato,
    required this.oprettet,
    required this.gyldigTil,
    required this.bildeUrl,
    required this.verv,
    required this.gruppe,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      fornavn: json['fornavn'],
      etternavn: json['etternavn'],
      email: json['email'],
      fodselsdato: DateTime.parse(json['fodselsdato']),
      oprettet: DateTime.parse(json['oprettet']),
      gyldigTil: DateTime.parse(json['gyldigTil']),
      bildeUrl: json['bildeUrl'],
      verv: json['verv'],
      gruppe: json['gruppe'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fornavn': fornavn,
      'etternavn': etternavn,
      'email': email,
      'fodselsdato': fodselsdato.toIso8601String(),
      'oprettet': oprettet.toIso8601String(),
      'gyldigTil': gyldigTil.toIso8601String(),
      'bildeUrl': bildeUrl,
      'verv': verv,
      'gruppe': gruppe,
    };
  }
}
