import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intern_bevis_kvarteret/Providers/LanguageProvider.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/LoggedInView.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/LoginView.dart';
import 'package:intern_bevis_kvarteret/Views/PrivacyPolicyView.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:provider/provider.dart';
import 'Providers/UserProvider.dart';
import 'Services/deep_link_service.dart';
import 'Utils/error_boundry.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(
    ErrorBoundary(
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => UserProvider()),
          ChangeNotifierProvider(create: (context) => LanguageProvider()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LanguageProvider>(
      builder: (context, languageProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Kvarteret Internbevis',
          theme: AppTheme.theme,
          locale: languageProvider.currentLocale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('no'),
            Locale('en'),
          ],
          initialRoute: '/',
          routes: {
            '/': (context) => const MyHomePage(),
            '/home': (context) => const LoggedInView(),
            '/login': (context) => const LoginView(),
            '/privacy': (context) => const PrivacyPolicyView(),
          },
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    _checkSavedCredentials();
    _initializeDeepLinks();
  }

  Future<void> _checkSavedCredentials() async {
    final credentials = await _authService.getSavedCredentials();
    if (credentials['email'] != null && credentials['accessToken'] != null) {
      final user = await _authService.getInternkortInformation(
        credentials['email']!,
        credentials['accessToken']!,
      );
      if (user != null) {
        if (mounted) {
          Provider.of<UserProvider>(context, listen: false).updateUser(user);
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const LoggedInView()),
          );
        }
      }
    }
  }

  void _initializeDeepLinks() {
    DeepLinkService.handleInitialLink(context, '');
    DeepLinkService.handleDynamicLinks(context, '');
  }

  @override
  Widget build(BuildContext context) {
    return LoginView();
  }
}
