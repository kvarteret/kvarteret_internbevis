import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomButton.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomTextField.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/Services/deep_link_service.dart';
import 'package:intern_bevis_kvarteret/l10n/app_localizations.dart';

class VerifyOTPBox extends StatefulWidget {
  final String email;
  final Function(bool, String) onOTPSent;

  const VerifyOTPBox({Key? key, required this.email, required this.onOTPSent})
      : super(key: key);

  @override
  State<VerifyOTPBox> createState() => _VerifyOTPBoxState();
}

class _VerifyOTPBoxState extends State<VerifyOTPBox> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController oTPController = TextEditingController();
  String? otpErrorText;
  bool attemptedVerification = false;
  final AuthService _authService = AuthService();

  @override
  void initState() {
    super.initState();
    // Setup deep link handling
    DeepLinkService.handleInitialLink(context, widget.email);
    DeepLinkService.handleDynamicLinks(context, widget.email);
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey),
          borderRadius: BorderRadius.circular(20),
        ),
        width: MediaQuery.of(context).size.width * 0.9,
        margin: EdgeInsets.symmetric(vertical: 20),
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: 20),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Column(
                children: [
                  Text(
                    AppLocalizations.of(context)!.verifyEmail,
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                  ),
                  SizedBox(height: 10),
                  Divider(
                    color: Colors.black,
                    thickness: 2,
                    indent: 20,
                    endIndent: 20,
                  ),
                  SizedBox(height: 10),
                  Text(AppLocalizations.of(context)!.enterCodeFromEmail),
                ],
              ),
              SizedBox(height: 40),
              CustomTextField(
                icon: const Icon(Icons.lock),
                hintText: AppLocalizations.of(context)!.codeFromEmail,
                controller: oTPController,
                validator: (value) {
                  if ((value == null || value.isEmpty) &&
                      attemptedVerification) {
                    return AppLocalizations.of(context)!.pleaseEnterCode;
                  }
                  return otpErrorText;
                },
              ),
              SizedBox(height: 40),
              CustomButton(
                  onPressed: handleVerifyOTP,
                  text: AppLocalizations.of(context)!.confirm),
              SizedBox(height: 20),
              CustomButton(
                onPressed: handleSendOTP,
                text: AppLocalizations.of(context)!.sendNewCode,
                secondary: true,
              ),
              SizedBox(height: 20),
              CustomButton(
                onPressed: () => widget.onOTPSent(false, ""),
                text: AppLocalizations.of(context)!.back,
                secondary: true,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> handleVerifyOTP() async {
    setState(() {
      otpErrorText = null;
      attemptedVerification = true;
    });

    if (_formKey.currentState!.validate()) {
      try {
        final user = await _authService.getInternkortInformation(
            widget.email, oTPController.text);
        if (user != null) {
          widget.onOTPSent(true, oTPController.text);
        } else {
          setState(() {
            otpErrorText = AppLocalizations.of(context)!.couldNotFetchData;
          });
        }
      } catch (error) {
        setState(() {
          otpErrorText = error.toString();
        });
      }
      _formKey.currentState!.validate();
    }
  }

  void handleSendOTP() async {
    setState(() {
      attemptedVerification = false;
      otpErrorText = null;
    });
    bool success = await _authService.requestAccessToken(widget.email);
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context)!.newCodeSent)),
      );
    } else {
      setState(() {
        otpErrorText = AppLocalizations.of(context)!.couldNotSendCode;
      });
    }
  }
}
