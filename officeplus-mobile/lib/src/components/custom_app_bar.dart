import 'package:flutter/material.dart';
import 'package:officeplus/src/custom_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final double elevation;
  final Function() onBack;

  const CustomAppBar({
    super.key,
    required this.title,
    required this.onBack,
    required this.elevation
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: elevation,
      leadingWidth: MediaQuery.sizeOf(context).width * 0.5,
      leading: Container(
        width: MediaQuery.sizeOf(context).width * 0.5,
        padding: const EdgeInsets.only(top: 20.0, left: 20.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Material(
              shape: const CircleBorder(),
              child: InkWell(
                splashColor: CustomColors.primary.withOpacity(0.2),
                customBorder: const CircleBorder(),
                onTap: onBack,
                child: Icon(
                  Icons.arrow_back,
                  color: CustomColors.primary,
                  size: 32.0,
                ),
              ),
            ),

            // Spacing
            const SizedBox(width: 10.0),

            Text(
              title,
              style: TextStyle(
                fontSize: 22.0,
                fontWeight: FontWeight.bold,
                color: Colors.grey.shade700
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(70.0);
}