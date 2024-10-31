import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Providers/UserProvider.dart';
import 'package:provider/provider.dart';

class NotRegisteredView extends StatelessWidget {
  const NotRegisteredView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('You are not registered.'),
          ElevatedButton(
            onPressed: () async {
              await userProvider.logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('Log out'),
          ),
        ],
      ),
    );
  }
}
