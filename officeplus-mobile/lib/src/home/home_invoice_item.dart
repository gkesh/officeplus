import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/invoice.dart';

class HomeInvoiceItem extends StatelessWidget {
  final Invoice invoice;

  const HomeInvoiceItem({
    super.key,
    required this.invoice,
  });

  @override
  Widget build(BuildContext context) {
    final NumberFormat currencyForm = NumberFormat("###,###.0#", "en_US");

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              invoice.subscription!.location!.title!,
              style: const TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w900
              ),
            ),

            Text(
              DateFormat.yMd().format(invoice.createdAt!),
              style: const TextStyle(
                  fontSize: 10.0,
                  fontWeight: FontWeight.w600,
                  color: Colors.blueGrey
              ),
            ),
          ],
        ),

        Padding(
          padding: const EdgeInsets.only(bottom: 5.0),
          child: Text(
            'Rp. ${currencyForm.format(invoice.total).split(".")[0]}',
            style: TextStyle(
                color: Colors.blueGrey.shade500,
                fontWeight: FontWeight.w900,
                fontSize: 12.0
            ),
          ),
        )
      ],
    );
  }

}