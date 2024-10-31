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
    // Calculate alignment based on keyboard visibility
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final alignmentY = bottomInset > 0
        ? -0.2
        : 0.0; // Slight shift up when keyboard is visible

    return Scaffold(
      resizeToAvoidBottomInset: true,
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
              ? AnimatedAlign(
                  alignment: Alignment(0, alignmentY),
                  duration: Duration(milliseconds: 100),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: bottomInset > 0 ? bottomInset + 20 : 0,
                      ),
                      child: LoginBox(
                        onOTPSent: (bool sentOTP, String email) async {
                          bool success =
                              await _authService.requestAccessToken(email);
                          if (success) {
                            FocusScope.of(context).unfocus();
                            setState(() {
                              this.sentOTP = sentOTP;
                              this.email = email;
                            });
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(
                                      'Failed to send access token. Please try again.')),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                )
              : AnimatedAlign(
                  alignment: Alignment(0, alignmentY),
                  duration: Duration(milliseconds: 100),
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: bottomInset > 0 ? bottomInset + 20 : 0,
                      ),
                      child: VerifyOTPBox(
                        email: email,
                        onOTPSent: (bool verified, String accessToken) async {
                          if (verified) {
                            FocusScope.of(context).unfocus();
                            await _authService.saveAccessToken(
                                email, accessToken);
                            _handleSuccessfulLogin(email, accessToken);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(
                                      'Invalid access token. Please try again.')),
                            );
                          }
                        },
                      ),
                    ),
                  ),
                )
        ],
      ),
    );
  }
}
