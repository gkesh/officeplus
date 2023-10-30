

import 'package:flutter/material.dart';

import '../custom_colors.dart';

class CustomTextField extends StatelessWidget {
  final dynamic controller;
  final String label;
  final String hint;
  final bool hideText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    required this.hideText
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
              color: CustomColors.primary,
              fontSize: 14.0,
              fontWeight: FontWeight.w700
          ),
        ),

        // Phone Number Text Field
        TextField(
          autocorrect: false,
          controller: controller,
          obscureText: hideText,
          decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 14.0
              ),
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(
                    color: Colors.grey.shade500
                ),
              ),
              focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(
                      color: CustomColors.primary
                  )
              )
          ),
        ),

        // Spacing
        const SizedBox(height: 10.0),
      ],
    );
  }


}