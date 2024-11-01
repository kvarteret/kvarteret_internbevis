import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';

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
        'title': 'Personvern',
        'icon': Icons.person,
        'isDestructive': false,
        'onPressed': () {
          Navigator.pop(context);
          Navigator.pushNamed(context, '/privacy');
        },
      },
      {
        'title': 'Logg ut',
        'icon': Icons.logout,
        'isDestructive': true,
        'onPressed': () async {
          Navigator.pop(context);
          AuthService authService = AuthService();
          await authService.clearCredentials();
          Navigator.of(context).pushReplacementNamed('/login');
        },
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
                color: action['title'] == 'Personvern'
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
