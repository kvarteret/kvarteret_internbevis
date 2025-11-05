import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/DateUtils.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

class UserInfo extends StatelessWidget {
  final String fornavn;
  final String etternavn;
  final DateTime fodselsdato;
  final int pingvinPoengSum;
  final String dagensOrd;

  const UserInfo(
    this.fornavn,
    this.etternavn,
    this.fodselsdato,
    this.pingvinPoengSum,
    this.dagensOrd, {
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.height < 600;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "$fornavn $etternavn",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isSmallScreen ? 20 : 24,
            ),
          ),
          Text(
            FormatUtils.formatDate(fodselsdato),
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.black.withOpacity(0.7),
              fontSize: isSmallScreen ? 18 : 20,
            ),
          ),
          SizedBox(height: isSmallScreen ? 5 : 10),
          Text(
            "${AppLocalizations.of(context)!.pingvinPoints}: $pingvinPoengSum",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: isSmallScreen ? 16 : 18,
            ),
          ),
          SizedBox(height: isSmallScreen ? 5 : 10),
          Text(
            "${AppLocalizations.of(context)!.wordOfTheDay}: $dagensOrd",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontSize: isSmallScreen ? 18 : 20,
            ),
          ),
        ],
      ),
    );
  }
}
