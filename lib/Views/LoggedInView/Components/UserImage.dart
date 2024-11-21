import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intern_bevis_kvarteret/Utils/UserImageAnimationManager.dart';
import 'package:intern_bevis_kvarteret/Utils/responsive_helper.dart';

class UserImage extends StatefulWidget {
  final String bildeUrl;
  final double? radius;
  final bool animate;

  const UserImage(
    this.bildeUrl, {
    this.radius,
    this.animate = false,
    super.key,
  });

  @override
  State<UserImage> createState() => _UserImageState();
}

class _UserImageState extends State<UserImage>
    with SingleTickerProviderStateMixin {
  late final UserImageAnimationManager _animationManager;

  @override
  void initState() {
    super.initState();
    _animationManager = UserImageAnimationManager(this);
  }

  @override
  void didUpdateWidget(UserImage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate) {
      _animationManager.triggerAnimation();
    }
  }

  @override
  void dispose() {
    _animationManager.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final availableHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = availableHeight < 600;
    final calculatedRadius =
        isSmallScreen ? (availableHeight * 0.12) : (availableHeight * 0.15);

    final finalRadius = widget.radius ?? calculatedRadius;

    return AnimatedBuilder(
      animation: _animationManager.controller,
      builder: (context, child) {
        return Transform.scale(
          scale: _animationManager.scaleAnimation.value,
          child: Transform.rotate(
            angle: _animationManager.rotationAnimation.value,
            child: child,
          ),
        );
      },
      child: CircleAvatar(
        radius: finalRadius,
        child: ClipOval(
          child: widget.bildeUrl.startsWith('assets/images/')
              ? Image(
                  image: AssetImage(widget.bildeUrl),
                  fit: BoxFit.cover,
                  width: finalRadius * 2,
                  height: finalRadius * 2,
                )
              : CachedNetworkImage(
                  imageUrl: widget.bildeUrl,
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
      ),
    );
  }
}
