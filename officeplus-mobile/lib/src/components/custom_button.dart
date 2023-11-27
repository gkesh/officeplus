import 'package:flutter/material.dart';

import '../theme.dart';

class CustomButton extends StatelessWidget {
  final Function()? onTap;
  final String text;
  final Color? color;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.text,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.only(top: 40.0),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: color ?? CustomColors.primary,
                blurRadius: 24.0,
                spreadRadius: 0.0005,
            )
          ]
        ),
        child: ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? CustomColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24.0)),
            padding: const EdgeInsets.only(
                top: 18.0, bottom: 18.0, right: 20.0, left: 20.0),
          ),
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w800
            ),
          )
        ));
  }
}