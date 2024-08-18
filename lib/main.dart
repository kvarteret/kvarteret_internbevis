import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Import the services package
import 'package:intern_bevis_kvarteret/Views/LoggedInView/LoggedInView.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/LoginView.dart';
import 'package:intern_bevis_kvarteret/auth_service.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'Providers/UserProvider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const SUPABASE_URL = String.fromEnvironment('SUPABASE_URL', defaultValue: '');
  const SUPABASE_API_KEY =
      String.fromEnvironment('SUPABASE_API_KEY', defaultValue: "");
  await Supabase.initialize(
    url: SUPABASE_URL,
    anonKey: SUPABASE_API_KEY,
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: MyApp(),
    ),
  );
}

final supabase = Supabase.instance.client;

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kvarteret intern Demo',
      theme: AppTheme.theme,
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    return StreamBuilder(
      stream: authService.currentUser,
      builder: (BuildContext context, AsyncSnapshot<User?> snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;
          if (user != null) {
            return const LoggedInView();
          } else {
            return LoginView();
          }
        } else {
          return const CircularProgressIndicator();
        }
      },
    );
  }
}
