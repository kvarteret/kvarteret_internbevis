import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Utils/error_boundry.dart';
import 'package:intern_bevis_kvarteret/Views/LanguageSelector.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/LoginBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/VerifyOTPBox.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/Utils/responsive_helper.dart';
import 'package:provider/provider.dart';
import '../../Providers/UserProvider.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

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
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final alignmentY = bottomInset > 0 ? -0.2 : 0.0;

    return ErrorBoundary(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/bg-image.png"),
                  fit: ResponsiveHelper.isMobile(context)
                      ? BoxFit.cover
                      : BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              right: 8,
              child: IconButton(
                icon: const Icon(
                  Icons.language,
                  color: Colors.white,
                  size: 28,
                ),
                onPressed: () => showDialog(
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
                            FocusScope.of(context).unfocus();
                            setState(() {
                              this.sentOTP = sentOTP;
                              this.email = email;
                            });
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
      ),
    );
  }
}
