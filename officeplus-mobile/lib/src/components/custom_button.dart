import 'package:flutter/material.dart';

import '../custom_colors.dart';

class CustomButton extends StatelessWidget {
  final Function()? onTap;
  final String text;

  const CustomButton({
    super.key,
    required this.onTap,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: MediaQuery.sizeOf(context).width,
        margin: const EdgeInsets.only(top: 40.0),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
                color: CustomColors.primary,
                blurRadius: 10.0,
                spreadRadius: 0.0005,
            )
          ]
        ),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: CustomColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0)),
            padding: const EdgeInsets.only(
                top: 15.0, bottom: 15.0, right: 20.0, left: 20.0),
          ),
          child: Text(
            text,
            style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.w800
            ),
          ),
          onPressed: () => onTap,
        ));
  }
}