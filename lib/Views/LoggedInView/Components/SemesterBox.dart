import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/theme.dart';

class SemesterBox extends StatelessWidget {
  final String status;
  final String semester;
  final bool isValid;

  const SemesterBox(this.status, this.semester, this.isValid);

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isValid
        ? AppTheme.theme.colorScheme.secondary
        : Color(0xFFAA0000); // Dark red color for invalid status

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: backgroundColor,
      ),
      width: MediaQuery.of(context).size.width * 0.9,
      child: Column(
        children: [
          Text(
            status,
            style:
                TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 20),
          ),
          Text(
            semester,
            style: const TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
