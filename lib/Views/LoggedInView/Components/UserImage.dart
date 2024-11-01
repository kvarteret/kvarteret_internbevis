import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intern_bevis_kvarteret/utils/responsive_helper.dart';

class UserImage extends StatelessWidget {
  final String bildeUrl;
  final double? radius;

  const UserImage(this.bildeUrl, {this.radius, super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius ?? ResponsiveHelper.getImageRadius(context),
      child: ClipOval(
        child: bildeUrl.startsWith('images/')
            ? Image(
                image: AssetImage(bildeUrl),
                fit: BoxFit.cover,
                width: (radius ?? ResponsiveHelper.getImageRadius(context)) * 2,
                height:
                    (radius ?? ResponsiveHelper.getImageRadius(context)) * 2,
              )
            : CachedNetworkImage(
                imageUrl: bildeUrl,
                fit: BoxFit.cover,
                width: (radius ?? ResponsiveHelper.getImageRadius(context)) * 2,
                height:
                    (radius ?? ResponsiveHelper.getImageRadius(context)) * 2,
                placeholder: (context, url) => CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(
                  Icons.error,
                  size: ResponsiveHelper.isMobile(context) ? 24 : 32,
                ),
              ),
      ),
    );
  }
}
