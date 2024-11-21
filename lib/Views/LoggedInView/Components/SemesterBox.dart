import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/theme.dart';
import 'package:intern_bevis_kvarteret/Utils/responsive_helper.dart';

class SemesterBox extends StatelessWidget {
  final String status;
  final String semester;
  final bool isValid;
  final int tier;
  final VoidCallback onTap;

  const SemesterBox(
    this.status,
    this.semester,
    this.isValid,
    this.tier, {
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final backgroundColor = _getBackgroundColor(context);
    final icon = _getTierIcon();
    final containerWidth = ResponsiveHelper.isMobile(context)
        ? MediaQuery.of(context).size.width * 0.9
        : MediaQuery.of(context).size.width * 0.7;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: ResponsiveHelper.isMobile(context) ? 12 : 16,
          horizontal: ResponsiveHelper.isMobile(context) ? 20 : 30,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: backgroundColor,
        ),
        width: containerWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                icon,
                const SizedBox(width: 8),
                Text(
                  "Trinn $tier",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              status,
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              semester,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor(BuildContext context) {
    if (!isValid) {
      return Color(0xFFAA0000); // Dark red color for invalid status
    }
    switch (tier) {
      case 1:
        return Colors.green.shade600;
      case 2:
        return Colors.orange.shade700;
      case 3:
        return AppTheme.theme.colorScheme.secondary;
      case 4:
        return Colors.blue.shade700;
      default:
        return AppTheme.theme.colorScheme.secondary;
    }
  }

  Icon _getTierIcon() {
    const double iconSize = 24;
    const color = Colors.white;

    switch (tier) {
      case 1:
        return const Icon(Icons.school, color: color, size: iconSize);
      case 2:
        return const Icon(Icons.group, color: color, size: iconSize);
      case 3:
        return const Icon(Icons.home, color: color, size: iconSize);
      case 4:
        return const Icon(Icons.business, color: color, size: iconSize);
      default:
        return const Icon(Icons.person, color: color, size: iconSize);
    }
  }
}
