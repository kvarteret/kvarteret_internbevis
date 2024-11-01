import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:uni_links/uni_links.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:provider/provider.dart';
import '../Providers/UserProvider.dart';

class DeepLinkService {
  static Future<void> handleInitialLink(
      BuildContext context, String email) async {
    if (kIsWeb) {
      return;
    }

    try {
      final initialLink = await getInitialLink();
      if (initialLink != null) {
        await _handleLink(initialLink, context, email);
      }
    } catch (e) {
      print('Error handling initial deep link: $e');
    }
  }

  static void handleDynamicLinks(BuildContext context, String email) {
    if (kIsWeb) {
      return;
    }

    try {
      linkStream.listen((String? link) async {
        if (link != null) {
          await _handleLink(link, context, email);
        }
      }, onError: (err) {
        print('Error handling dynamic deep link: $err');
      });
    } catch (e) {
      print('Error setting up dynamic links: $e');
    }
  }

  static Future<void> _handleLink(
      String link, BuildContext context, String email) async {
    final uri = Uri.parse(link);
    final accessToken = uri.queryParameters['accessToken'];

    if (accessToken != null) {
      final authService = AuthService();
      await authService.saveDeepLinkToken(accessToken);
      try {
        final user =
            await authService.getInternkortInformation(email, accessToken);
        if (user != null) {
          await authService.saveAccessToken(email, accessToken);

          if (context.mounted) {
            Provider.of<UserProvider>(context, listen: false).updateUser(user);
            Navigator.of(context).pushReplacementNamed('/home');
          }
        } else {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Invalid or expired access token')),
            );
          }
        }
      } catch (e) {
        if (e.toString().contains('expired') ||
            e.toString().contains('invalid')) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Invalid or expired access token')),
            );
          }
        }
      }
    }
  }
}
