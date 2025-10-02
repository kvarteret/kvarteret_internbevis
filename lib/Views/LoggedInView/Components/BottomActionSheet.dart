import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';
import 'package:intern_bevis_kvarteret/Views/LanguageSelector.dart';

class BottomActionSheet extends StatelessWidget {
  const BottomActionSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: _buildAdaptiveActionSheet(context),
    );
  }

  Widget _buildAdaptiveActionSheet(BuildContext context) {
    final actions = [
      {
        'title': AppLocalizations.of(context)!.privacy,
        'icon': Icons.privacy_tip,
        'onPressed': () => Navigator.pushNamed(context, '/privacy'),
        'isDestructive': false,
      },
      {
        'title': AppLocalizations.of(context)!.language,
        'icon': Icons.language,
        'onPressed': () => showDialog(
              context: context,
              builder: (context) => Dialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        AppLocalizations.of(context)!.language,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Divider(height: 1),
                    const LanguageSelector(),
                  ],
                ),
              ),
            ),
        'isDestructive': false,
      },
      {
        'title': AppLocalizations.of(context)!.logout,
        'icon': Icons.logout,
        'onPressed': () async {
          await AuthService().clearCredentials();
          if (context.mounted) {
            Navigator.of(context).pushReplacementNamed('/login');
          }
        },
        'isDestructive': true,
      },
    ];

    if (Theme.of(context).platform == TargetPlatform.iOS) {
      return CupertinoActionSheet(
        actions: actions.map((action) {
          return CupertinoActionSheetAction(
            onPressed: action['onPressed'] as void Function(),
            isDestructiveAction: action['isDestructive'] as bool,
            child: DefaultTextStyle(
              style: TextStyle(
                color: action['title'] == AppLocalizations.of(context)!.privacy
                    ? Theme.of(context).colorScheme.tertiary
                    : Colors.black,
              ),
              child: Text(action['title'] as String),
            ),
          );
        }).toList(),
        cancelButton: CupertinoActionSheetAction(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const DefaultTextStyle(
            style: TextStyle(color: Colors.black),
            child: Text('Lukk'),
          ),
        ),
      );
    } else {
      return Container(
        color: Colors.white,
        child: Wrap(
          children: actions.map((action) {
            return ListTile(
              leading: Icon(action['icon'] as IconData),
              title: Text(
                action['title'] as String,
                style: action['isDestructive'] as bool
                    ? const TextStyle(color: Colors.red)
                    : null,
              ),
              onTap: action['onPressed'] as void Function(),
            );
          }).toList(),
        ),
      );
    }
  }
}
