import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final Icon icon;
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const CustomTextField({
    Key? key,
    required this.icon,
    required this.hintText,
    required this.controller,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(
          color: Colors.grey, // Hint text color
          fontSize: 16, // Hint text size
        ),
        errorText: validator?.call(controller.text),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5), // Rounded corners
          borderSide: const BorderSide(
            color: Colors.black, // Border color
            width: 1.5, // Border width
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Colors.white, // Enabled border color
            width: 1.5,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Colors.black, // Focused border color
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(5),
          borderSide: const BorderSide(
            color: Colors.red, // Error border color
            width: 2,
          ),
        ),
        filled: true, // Enable background color
        fillColor: Colors.grey[200], // Background color
        prefixIcon: icon,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16, // Padding for input text
          horizontal: 20,
        ),
        errorMaxLines: 2, // To accommodate multi-line error messages
      ),
      style: const TextStyle(
        fontSize: 16, // Input text size
        color: Colors.black, // Input text color
      ),
      validator: validator,
    );
  }
}
