import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/DateUtils.dart';
import 'package:intern_bevis_kvarteret/Models/User.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/OrgInfo.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/SemesterBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/ValidText.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

class BottomContainer extends StatefulWidget {
  final User user;
  final VoidCallback onSemesterBoxTap;

  const BottomContainer(this.user, {required this.onSemesterBoxTap, super.key});

  @override
  _BottomContainerState createState() => _BottomContainerState();
}

class _BottomContainerState extends State<BottomContainer> {
  int _tapCount = 0;
  bool _showPenguin = false;

  void _handleTap() {
    widget.onSemesterBoxTap();
    setState(() {
      _tapCount++;
      if (_tapCount >= 10) {
        _showPenguin = true;
      }
    });
  }

  void _resetPenguin() {
    setState(() {
      _tapCount = 0;
      _showPenguin = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool aktiv = widget.user.aktiveVerv.isNotEmpty;

    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.height * 0.35,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          OrgInfo(widget.user.highestTierGroup, widget.user.highestTierName),
          GestureDetector(
            child: SemesterBox(
              "Status",
              widget.user.aktiveVerv.isNotEmpty
                  ? AppLocalizations.of(context)!.validProof
                  : AppLocalizations.of(context)!.invalidProof,
              widget.user.aktiveVerv.isNotEmpty,
              widget.user.highestTier,
              onTap: _handleTap,
            ),
          ),
          ValidText(aktiv
              ? AppLocalizations.of(context)!
                  .validUntil(FormatUtils.formatDate(widget.user.gyldigTil))
              : ""),
          AnimatedOpacity(
            duration: const Duration(seconds: 1),
            opacity: _showPenguin ? 1.0 : 0.0,
            child: GestureDetector(
              onTap: _resetPenguin,
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/penguin-eg.png',
                    height: 100,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
