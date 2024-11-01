import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intern_bevis_kvarteret/utils/responsive_helper.dart';

class UserImage extends StatelessWidget {
  final String bildeUrl;
  final double? radius;

  const UserImage(this.bildeUrl, {this.radius, super.key});

  @override
  Widget build(BuildContext context) {
    final availableHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = availableHeight < 600;
    final calculatedRadius = isSmallScreen
        ? (availableHeight * 0.12) // 12% of screen height for small screens
        : (availableHeight * 0.15); // 15% of screen height for larger screens

    final finalRadius = radius ?? calculatedRadius;

    return CircleAvatar(
      radius: finalRadius,
      child: ClipOval(
        child: bildeUrl.startsWith('assets/images/')
            ? Image(
                image: AssetImage(bildeUrl),
                fit: BoxFit.cover,
                width: finalRadius * 2,
                height: finalRadius * 2,
              )
            : CachedNetworkImage(
                imageUrl: bildeUrl,
                fit: BoxFit.cover,
                width: finalRadius * 2,
                height: finalRadius * 2,
                placeholder: (context, url) =>
                    const CircularProgressIndicator(),
                errorWidget: (context, url, error) => Icon(
                  Icons.error,
                  size: ResponsiveHelper.isMobile(context) ? 24 : 32,
                ),
              ),
      ),
    );
  }
}
