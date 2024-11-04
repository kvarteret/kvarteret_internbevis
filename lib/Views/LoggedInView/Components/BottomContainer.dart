import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/DateUtils.dart';
import 'package:intern_bevis_kvarteret/Models/User.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/OrgInfo.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/SemesterBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/ValidText.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class BottomContainer extends StatelessWidget {
  final User user;
  final VoidCallback onSemesterBoxTap;

  const BottomContainer(this.user, {required this.onSemesterBoxTap, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          OrgInfo(user.highestTierGroup,
              user.aktiveVerv.isNotEmpty ? user.aktiveVerv.first.navn : ''),
          SemesterBox(
            "Status",
            user.aktiveVerv.isNotEmpty
                ? AppLocalizations.of(context)!.validProof
                : AppLocalizations.of(context)!.invalidProof,
            user.aktiveVerv.isNotEmpty,
            user.highestTier,
            onTap: onSemesterBoxTap,
          ),
          ValidText(AppLocalizations.of(context)!
              .validUntil(FormatUtils.formatDate(user.gyldigTil))),
        ],
      ),
    );
  }
}
