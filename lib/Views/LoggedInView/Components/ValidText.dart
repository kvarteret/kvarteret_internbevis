import 'package:flutter/material.dart';

class ValidText extends StatelessWidget {
  final String statusTekst;
  const ValidText(this.statusTekst, {Key? key});

  @override
  Widget build(BuildContext context) {
    return Text(
      statusTekst,
      style: TextStyle(fontSize: 16, color: Colors.black.withOpacity(0.65)),
    );
  }
}
