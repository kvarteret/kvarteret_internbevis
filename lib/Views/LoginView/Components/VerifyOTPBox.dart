import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomButton.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomTextField.dart';
import 'package:intern_bevis_kvarteret/services/auth_service.dart';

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
        final user = await _authService.getInternkortInformation(
            widget.email, oTPController.text);
        if (user != null) {
          widget.onOTPSent(true, oTPController.text);
        } else {
          setState(() {
            otpErrorText = "Failed to fetch user data. Please try again.";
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
        SnackBar(content: Text('Ny kode er sendt til din e-post.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Kunne ikke sende ny kode. Vennligst prøv igjen.')),
      );
    }
  }
}
