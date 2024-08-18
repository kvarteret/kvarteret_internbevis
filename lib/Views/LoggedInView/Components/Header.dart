import 'package:flutter/material.dart';
import 'package:intern_bevis_kvarteret/Views/LoggedInView/Components/BottomActionSheet.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(
          height: 30,
        ),
        Stack(
          children: [
            const Align(
              alignment: Alignment.center,
              child: Text(
                "Kvarteret",
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () {
                  showModalBottomSheet(
                      context: context,
                      builder: (context) => const BottomActionSheet());
                },
              ),
            ),
          ],
        ),
      ],
    );
  }
}
