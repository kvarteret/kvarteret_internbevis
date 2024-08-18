import 'package:flutter/material.dart';
import '../../auth_service.dart';
import '../LoginView/Components/CustomButton.dart';

//Will only be shown if the user is logged in and then removed from the personal database
class NotRegisteredView extends StatelessWidget {
  const NotRegisteredView({super.key});

  @override
  Widget build(BuildContext context) {
    AuthService authService = AuthService();
    return Column(children: [
      const Text("Mailen din er ikke registrert i personaldatabsen"),
      const SizedBox(height: 20),
      const Text("Vennligst kontakt Kvarteret om du er intern"),
      const SizedBox(height: 20),
      CustomButton(onPressed: () => authService.signOut(), text: "Sign out"),
    ]);
  }
}
