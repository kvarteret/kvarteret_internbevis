import 'package:flutter/material.dart';

class UserImage extends StatelessWidget {
  final String bildeUrl;
  const UserImage(this.bildeUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 129,
      backgroundImage: Image.network(
        bildeUrl,
      ).image,
    );
  }
}
