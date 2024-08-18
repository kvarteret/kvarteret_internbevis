import 'package:flutter/material.dart';

class OrgInfo extends StatelessWidget {
  final String org;
  final String stilling;
  const OrgInfo(this.org, this.stilling, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(
            org,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(stilling,
              style: TextStyle(
                  fontSize: 20, color: Colors.black.withOpacity(0.7))),
        ],
      ),
    );
  }
}
