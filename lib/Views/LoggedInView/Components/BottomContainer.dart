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

    return SingleChildScrollView(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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
            if (aktiv)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                child: ValidText(
                  AppLocalizations.of(context)!
                      .validUntil(FormatUtils.formatDate(widget.user.gyldigTil)),
                ),
              ),
            if (_showPenguin)
              AnimatedOpacity(
                duration: const Duration(seconds: 1),
                opacity: 1.0,
                child: GestureDetector(
                  onTap: _resetPenguin,
                  child: Image.asset(
                    'assets/images/penguin-eg.png',
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
          ].where((widget) => widget != null).toList(),
        ),
      ),
    );
  }
}
