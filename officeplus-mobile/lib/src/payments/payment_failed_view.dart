import 'package:flutter/material.dart';

import '../models/transaction.dart';

import '../components/custom_button.dart';
import '../components/custom_notice.dart';
import '../components/custom_app_bar.dart';

class PaymentFailedView extends StatelessWidget {
  const PaymentFailedView({
    super.key,
    required this.transaction
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Payment Failed",
        onBack: () => Navigator.pop(context),
        elevation: 0.0,
      ),
      body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomNotice(
                icon: Icons.sentiment_very_dissatisfied_outlined,
                name: "Payment Failed!",
                message: "Your payment via IPaymu has failed. Please try to scan the QR code again or contact support!",
              ),
              CustomButton(
                text: "Go Home",
                onTap: () {},
              )
            ],
          )
      ),
    );
  }
}