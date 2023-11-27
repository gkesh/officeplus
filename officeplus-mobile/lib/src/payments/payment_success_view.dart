import 'package:flutter/material.dart';

import '../models/transaction.dart';

import '../components/custom_button.dart';
import '../components/custom_notice.dart';
import '../components/custom_app_bar.dart';

class PaymentSuccessView extends StatelessWidget {
  const PaymentSuccessView({
    super.key,
    required this.transaction
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Payment Success",
        onBack: () => Navigator.pop(context),
        elevation: 0.0,
      ),
      body: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CustomNotice(
                icon: Icons.sentiment_very_satisfied_outlined,
                name: "Payment Successful!",
                message: "Your payment via IPaymu was processed successfully and your subscription was activated!",
              ),
              CustomButton(
                text: "Finish",
                onTap: () {},
              )
            ],
          )
      ),
    );
  }
}