import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomButton.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomTextField.dart';
import 'package:intern_bevis_kvarteret/auth_service.dart';

class VerifyOTPBox extends StatefulWidget {
  final String email;
  final Function(bool, String) onOTPSent;

  const VerifyOTPBox({Key? key, required this.email, required this.onOTPSent})
      : super(key: key);

  @override
  State<VerifyOTPBox> createState() => _VerifyOTPBoxState();
}

class _VerifyOTPBoxState extends State<VerifyOTPBox> {
  final _formKey = new GlobalKey<FormState>();
  TextEditingController oTPController = TextEditingController();
  String? otpErrorText;
  bool attemptedVerification = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(20),
      ),
      width: MediaQuery.of(context).size.width * 0.9,
      height: MediaQuery.of(context).size.height * 0.7,
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Column(
              children: [
                SizedBox(height: 20),
                Text(
                  "Bekreft epost",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                ),
                Divider(
                  color: Colors.black,
                  thickness: 2,
                  indent: 20,
                  endIndent: 20,
                ),
                Text("Skriv inn koden du mottok på epost"),
              ],
            ),
            CustomTextField(
              icon: const Icon(Icons.lock),
              hintText: "Kode fra epost",
              controller: oTPController,
              validator: (value) {
                if ((value == null || value.isEmpty) && attemptedVerification) {
                  return "Vennligst skriv inn engangskoden";
                }
                return otpErrorText;
              },
            ),
            CustomButton(onPressed: handleVerifyOTP, text: "Bekreft"),
            CustomButton(
              onPressed: handleSendOTP,
              text: "Send ny kode",
              secondary: true,
            ),
            CustomButton(
              onPressed: () => widget.onOTPSent(false, ""),
              text: "Tilbake",
              secondary: true,
            ),
            Container()
          ],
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
        AuthService authService = AuthService();
        var response =
            await authService.verifyOTP(oTPController.text, widget.email);
        bool isValid = response.user != null;
        if (isValid) {
          widget.onOTPSent(true, widget.email);
        } else {
          setState(() {
            otpErrorText = "Ugyldig eller utløpt engangskode. Prøv igjen.";
          });
          _formKey.currentState!.validate();
        }
      } catch (error) {
        setState(() {
          otpErrorText = "Ugyldig eller utløpt engangskode. Prøv igjen.";
        });
        _formKey.currentState!.validate();
      }
    }
  }

  void handleSendOTP() async {
    setState(() {
      attemptedVerification = false;
      otpErrorText = null;
    });
    AuthService authService = AuthService();
    await authService.signInWithEmail(widget.email);
  }
}
