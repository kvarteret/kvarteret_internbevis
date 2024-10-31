import 'package:flutter/material.dart';

class UserImage extends StatelessWidget {
  final String bildeUrl;
  const UserImage(this.bildeUrl, {super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: MediaQuery.of(context).size.width * 0.35,
      backgroundImage: bildeUrl.startsWith('images/')
          ? AssetImage(bildeUrl)
          : Image.network(bildeUrl).image,
    );
  }
}
