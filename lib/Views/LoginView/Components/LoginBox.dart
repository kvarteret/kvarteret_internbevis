import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Services/auth_service.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomButton.dart';
import 'package:intern_bevis_kvarteret/Views/LoginView/Components/CustomTextField.dart';

class LoginBox extends StatefulWidget {
  final Function(bool, String) onOTPSent;

  const LoginBox({Key? key, required this.onOTPSent}) : super(key: key);

  @override
  State<LoginBox> createState() => _LoginBoxState();
}

class _LoginBoxState extends State<LoginBox> {
  final _formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  bool sendingOTP = false;
  String? emailErrorText;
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
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          mainAxisSize: MainAxisSize.max,
          children: [
            const Column(
              children: [
                SizedBox(height: 20),
                Text(
                  "Logg inn",
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.w500),
                ),
                Divider(
                  color: Colors.black,
                  thickness: 2,
                  indent: 20,
                  endIndent: 20,
                ),
              ],
            ),
            Container(),
            CustomTextField(
              icon: const Icon(Icons.mail),
              hintText: "eksempel@mail.no",
              controller: emailController,
              validator: (value) => emailErrorText,
            ),
            sendingOTP
                ? const CircularProgressIndicator()
                : CustomButton(
                    onPressed: sendOTP,
                    text: "Logg inn",
                  ),
          ],
        ),
      ),
    );
  }

  Future<void> sendOTP() async {
    setState(() {
      emailErrorText = null;
    });
    if (_formKey.currentState!.validate()) {
      setState(() {
        sendingOTP = true;
      });

      try {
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
