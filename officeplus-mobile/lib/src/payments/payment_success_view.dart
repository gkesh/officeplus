import 'package:flutter/material.dart';
import 'package:officeplus/src/home/home_view.dart';
import 'package:officeplus/src/models/user.dart';
import 'package:officeplus/src/settings/settings_controller.dart';

import '../models/transaction.dart';

import '../components/custom_button.dart';
import '../components/custom_notice.dart';
import '../components/custom_app_bar.dart';

class PaymentSuccessView extends StatelessWidget {
  const PaymentSuccessView({
    super.key,
    required this.transaction,
    required this.settingsController,
    required this.user
  });

  final User user;
  final Transaction transaction;
  final SettingsController settingsController;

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
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomeView(user: user, settingsController: settingsController)));
                },
              )
            ],
          )
      ),
    );
  }
}