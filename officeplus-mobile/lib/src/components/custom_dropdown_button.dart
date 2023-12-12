import 'package:flutter/material.dart';

import '../theme.dart';

class CustomDropdownButton extends StatelessWidget {
  final String label;
  final String selection;
  final List<String> items;
  final TextEditingController controller;

  const CustomDropdownButton({
    super.key,
    required this.label,
    required this.selection,
    required this.items,
    required this.controller
  });

  @override
  Widget build(BuildContext context) {
    controller.text = selection;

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

        const SizedBox(
          height: 10.0,
        ),

        Visibility(
            visible: false,
            child: TextField(
              controller: controller,
            )
        ),

        DropdownButton(
            isExpanded: true,
            icon: const Icon(Icons.expand_more),
            value: controller.text,
            items: items.map((String item) {
              return DropdownMenuItem(
                  value: item.toUpperCase().replaceAll(" ", "_"),
                  child: Text(
                      item,
                    style: TextStyle(
                      color: item == 'Cash' ? Colors.grey.shade900: Colors.grey.shade500
                    ),
                  )
              );
            }).toList(),
            onChanged: (String? value) {
              controller.text = value!;
            }
        ),
      ],
    );
  }
}