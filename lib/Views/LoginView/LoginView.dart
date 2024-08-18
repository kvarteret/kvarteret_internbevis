import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/LoginBox.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/VerifyOTPBox.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  bool sentOTP = false;
  String email = "";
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
                    onOTPSent: (bool sentOTP, String email) {
                      setState(() {
                        this.sentOTP = sentOTP;
                        this.email = email;
                      });
                    },
                  ))
              : Align(
                  alignment: Alignment.center,
                  child: VerifyOTPBox(
                    email: email,
                    onOTPSent: (bool sentOTP, String email) {
                      setState(() {
                        this.sentOTP = sentOTP;
                        this.email = email;
                      });
                    },
                  ),
                )
        ],
      ),
    );
  }
}
