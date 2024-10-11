import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/LoginBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/VerifyOTPBox.dart';
import 'package:intern_bevis_kvarteret/services/auth_service.dart';
import 'package:provider/provider.dart';
import '../../Providers/UserProvider.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool sentOTP = false;
  String email = "";
  final AuthService _authService = AuthService();

  Future<void> _handleSuccessfulLogin(String email, String accessToken) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    await userProvider.fetchUser(email, accessToken);
    if (userProvider.user != null) {
      Navigator.of(context).pushReplacementNamed('/home');
    } else {
      // Handle login failure
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Failed to fetch user data. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("images/bg-image.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          !sentOTP
              ? Align(
                  alignment: Alignment.center,
                  child: LoginBox(
                    onOTPSent: (bool sentOTP, String email) async {
                      bool success =
                          await _authService.requestAccessToken(email);
                      if (success) {
                        setState(() {
                          this.sentOTP = sentOTP;
                          this.email = email;
                        });
                      } else {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  'Failed to send access token. Please try again.')),
                        );
                      }
                    },
                  ))
              : Align(
                  alignment: Alignment.center,
                  child: VerifyOTPBox(
                    email: email,
                    onOTPSent: (bool verified, String accessToken) async {
                      if (verified) {
                        await _authService.saveAccessToken(email, accessToken);
                        _handleSuccessfulLogin(email, accessToken);
                      } else {
                        // Show error message
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                              content: Text(
                                  'Invalid access token. Please try again.')),
                        );
                      }
                    },
                  ),
                )
        ],
      ),
    );
  }
}
