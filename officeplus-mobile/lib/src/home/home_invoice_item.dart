import 'package:flutter/material.dart';
import 'package:officeplus/src/models/invoice.dart';

class HomeInvoiceItem extends StatelessWidget {
  final Invoice invoice;

  const HomeInvoiceItem({
    super.key,
    required this.invoice
  });

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(children: []),
        Text("")
      ],
    );
  }

}