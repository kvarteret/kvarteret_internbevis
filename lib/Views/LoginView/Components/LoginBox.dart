import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Providers/UserProvider.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomButton.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomTextField.dart';
import 'package:provider/provider.dart';
import 'package:intern_bevis_kvarteret/Models/DemoUser.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

class LoginBox extends StatefulWidget {
  final Function(bool, String) onOTPSent;

  const LoginBox({Key? key, required this.onOTPSent}) : super(key: key);

  @override
  State<LoginBox> createState() => _LoginBoxState();
}

class _LoginBoxState extends State<LoginBox> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final AuthService _authService = AuthService();
  String? emailErrorText;
  bool sendingOTP = false;
  bool? privacyPolicyChecked = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        width: MediaQuery.of(context).size.width * 0.9,
        padding: EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppLocalizations.of(context)!.login,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 24),
              CustomTextField(
                icon: const Icon(Icons.mail),
                hintText: AppLocalizations.of(context)!.emailHint,
                controller: emailController,
                validator: (value) => emailErrorText,
              ),
              SizedBox(height: 24),
              sendingOTP
                  ? CircularProgressIndicator()
                  : Column(
                      children: [
                        CustomButton(
                          onPressed: sendOTP,
                          text: AppLocalizations.of(context)!.login,
                        ),
                        SizedBox(height: 12),
                        CustomButton(
                          onPressed: () => handleDemoLogin(),
                          text: AppLocalizations.of(context)!.tryDemo,
                          secondary: true,
                        ),
                      ],
                    ),
              SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: privacyPolicyChecked,
                    onChanged: (bool? newValue) {
                      setState(() {
                        privacyPolicyChecked = newValue ?? false;
                      });
                    },
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 16.0),
                      child: TextButton(
                        onPressed: () =>
                            Navigator.pushNamed(context, '/privacy'),
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          alignment: Alignment.centerLeft,
                        ),
                        child: Text(
                          AppLocalizations.of(context)!.privacyPolicyConsent,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> sendOTP() async {
    setState(() {
      emailErrorText = null;
    });

    /* Check if privacy policy is accepted */
    if (privacyPolicyChecked == false) {
      showDialog(
          context: context,
          builder: (_) =>

              /* Alert box that pops up if privacy policy is not accepted */
              AlertDialog(
                title: Text(
                    AppLocalizations.of(context)!.privacyPolicyConsentAlert),
                actions: <Widget>[
                  CustomButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      text: "OK")
                ],
              ));
    } else {
      /* Logic for sending a request for an access token */

      if (_formKey.currentState!.validate()) {
        setState(() {
          sendingOTP = true;
        });

        try {
          // Check for deep link token first
          final deepLinkToken = await _authService.getDeepLinkToken();

          if (deepLinkToken != null) {
            // If we have a deep link token, use it directly
            final user = await _authService.getInternkortInformation(
              emailController.text,
              deepLinkToken,
            );

            if (user != null) {
              await _authService.saveAccessToken(
                  emailController.text, deepLinkToken);
              await _authService.clearDeepLinkToken();
              widget.onOTPSent(true, emailController.text);
              return;
            }
          }

          // If no deep link token or it's invalid, proceed with normal flow
          await _authService.requestAccessToken(emailController.text);
          widget.onOTPSent(true, emailController.text);
        } catch (e) {
          setState(() {
            emailErrorText = e.toString();
          });
        } finally {
          setState(() {
            sendingOTP = false;
          });
        }
      }
    }
  }

  void handleDemoLogin() {
    final demoUser = Demouser.getDemoUser();
    Provider.of<UserProvider>(context, listen: false).updateUser(demoUser);
    Navigator.of(context).pushReplacementNamed('/home');
  }
}
