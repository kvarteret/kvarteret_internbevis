import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Providers/UserProvider.dart';
import 'package:provider/provider.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

class NotRegisteredView extends StatelessWidget {
  const NotRegisteredView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(AppLocalizations.of(context)!.notRegistered),
          ElevatedButton(
            onPressed: () async {
              await userProvider.logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: Text(AppLocalizations.of(context)!.logout),
          ),
        ],
      ),
    );
  }
}
