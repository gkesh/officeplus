import 'package:flutter/material.dart';

import '../theme.dart';

class CustomNotice extends StatelessWidget {
  final String name;
  final IconData icon;
  final String message;
  final Color? color;

  const CustomNotice({
    super.key,
    required this.name,
    required this.icon,
    required this.message,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500.0,
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: (color ?? CustomColors.primary).withOpacity(0.2),
              size: 72.0,
            ),

            const SizedBox(height: 40.0),

            Text(
              name,
              style: const TextStyle(
                fontSize: 24.0,
                fontWeight: FontWeight.w900
              ),
            ),

            const SizedBox(height: 10.0),

            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.0,
                color: Colors.blueGrey.shade500,
                fontWeight: FontWeight.w900
              ),
            )
          ],
        ),
      ),
    );
  }

}