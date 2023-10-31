import 'package:flutter/material.dart';
import 'package:officeplus/src/custom_colors.dart';

class CustomMaintenance extends StatelessWidget {
  final String name;

  const CustomMaintenance({
    super.key,
    required this.name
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
              Icons.handyman_outlined,
              color: CustomColors.primary.withOpacity(0.2),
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
              'This page is currently under development, check back in at a later update. We apologize for the inconvenience!',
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