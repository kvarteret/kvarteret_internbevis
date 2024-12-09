import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;
  final bool? secondary;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.secondary,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSecondary = secondary ?? false;
    final double width = isSecondary ? 319 : 319;
    final double height = isSecondary ? 45 : 45;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isSecondary ? Colors.grey[300] : Colors.black,
          foregroundColor: isSecondary ? Colors.black : Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: isSecondary ? Colors.black : Colors.white,
          ),
        ),
      ),
    );
  }
}
