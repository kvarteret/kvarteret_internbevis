// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Kvarteret Internal ID';

  @override
  String get login => 'Login';

  @override
  String get tryDemo => 'Try demo';

  @override
  String get emailHint => 'example@mail.com';

  @override
  String get privacyPolicyConsent => 'I accept the terms and privacy policy';

  @override
  String get privacyPolicyConsentAlert =>
      'You must accept the terms and privacy policy before you can login.';

  @override
  String get privacyPolicyConsentAlertHeader => 'Oops!';

  @override
  String get verifyEmail => 'Verify email';

  @override
  String get enterCodeFromEmail => 'Enter the code you received by email';

  @override
  String get codeFromEmail => 'Code from email';

  @override
  String get pleaseEnterCode => 'Please enter the one-time code';

  @override
  String get confirm => 'Confirm';

  @override
  String get sendNewCode => 'Send new code';

  @override
  String get back => 'Back';

  @override
  String get newCodeSent => 'New code has been sent to your email.';

  @override
  String get couldNotSendCode => 'Could not send new code. Please try again.';

  @override
  String get status => 'Status';

  @override
  String get validProof => 'Valid ID';

  @override
  String get invalidProof => 'Invalid ID';

  @override
  String validUntil(Object date) {
    return 'Valid until: $date';
  }

  @override
  String get notRegistered => 'You are not registered.';

  @override
  String get logout => 'Logout';

  @override
  String get privacy => 'Privacy';

  @override
  String get language => 'Language';

  @override
  String get norwegian => 'Norwegian';

  @override
  String get english => 'English';

  @override
  String get settings => 'Settings';

  @override
  String get couldNotFetchData => 'Could not fetch data. Please try again.';

  @override
  String get pingvinPoints => 'Penguin Points';

  @override
  String get wordOfTheDay => 'Word of the day';
}
