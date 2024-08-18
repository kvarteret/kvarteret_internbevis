import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/DateUtils.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/OrgInfo.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/SemesterBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/ValidText.dart';

class BottomContainer extends StatelessWidget {
  final String gruppe;
  final String verv;
  final DateTime gyldigTil;
  const BottomContainer(this.gruppe, this.verv, this.gyldigTil, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          OrgInfo(gruppe, verv),
          const SemesterBox("Gyldig bevis", "Høst 2021"),
          ValidText("Gyldig til: ${FormatUtils.formatDate(gyldigTil)}"),
        ],
      ),
    );
  }
}
