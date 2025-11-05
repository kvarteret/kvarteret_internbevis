// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Norwegian (`no`).
class AppLocalizationsNo extends AppLocalizations {
  AppLocalizationsNo([String locale = 'no']) : super(locale);

  @override
  String get appTitle => 'Kvarteret Internbevis';

  @override
  String get login => 'Logg inn';

  @override
  String get tryDemo => 'Prøv demo';

  @override
  String get emailHint => 'eksempel@mail.no';

  @override
  String get privacyPolicyConsent => 'Jeg godtar personvernerklæringen';

  @override
  String get privacyPolicyConsentAlert =>
      'Du må godta bruksvilkårene og personvernerklæringen før du kan logge inn.';

  @override
  String get privacyPolicyConsentAlertHeader => 'Oops!';

  @override
  String get verifyEmail => 'Bekreft epost';

  @override
  String get enterCodeFromEmail => 'Skriv inn koden du mottok på epost';

  @override
  String get codeFromEmail => 'Kode fra epost';

  @override
  String get pleaseEnterCode => 'Vennligst skriv inn engangskoden';

  @override
  String get confirm => 'Bekreft';

  @override
  String get sendNewCode => 'Send ny kode';

  @override
  String get back => 'Tilbake';

  @override
  String get newCodeSent => 'Ny kode er sendt til din e-post.';

  @override
  String get couldNotSendCode =>
      'Kunne ikke sende ny kode. Vennligst prøv igjen.';

  @override
  String get status => 'Status';

  @override
  String get validProof => 'Gyldig bevis';

  @override
  String get invalidProof => 'Ugyldig bevis';

  @override
  String validUntil(Object date) {
    return 'Gyldig til: $date';
  }

  @override
  String get notRegistered => 'Du er ikke registrert.';

  @override
  String get logout => 'Logg ut';

  @override
  String get privacy => 'Personvern';

  @override
  String get language => 'Språk';

  @override
  String get norwegian => 'Norsk';

  @override
  String get english => 'English';

  @override
  String get settings => 'Innstillinger';

  @override
  String get couldNotFetchData => 'Kunne ikke hente inn data. Prøv igjen.';

  @override
  String get pingvinPoints => 'Pingvin Poeng';

  @override
  String get wordOfTheDay => 'Dagens ord';
}
