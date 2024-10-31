import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/DateUtils.dart';

class UserInfo extends StatelessWidget {
  final String fornavn;
  final String etternavn;
  final DateTime fodselsdato;
  final int pingvinPoengSum;
  final String dagensOrd;

  const UserInfo(this.fornavn, this.etternavn, this.fodselsdato,
      this.pingvinPoengSum, this.dagensOrd,
      {Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "$fornavn $etternavn",
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
        Text(FormatUtils.formatDate(fodselsdato),
            style:
                TextStyle(color: Colors.black.withOpacity(0.7), fontSize: 20)),
        SizedBox(height: 10),
        Text("Pingvin Poeng: $pingvinPoengSum",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        SizedBox(height: 10),
        Text("Dagens ord: $dagensOrd",
            style: TextStyle(fontStyle: FontStyle.italic, fontSize: 16)),
      ],
    );
  }
}
