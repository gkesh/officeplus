import 'package:flutter/material.dart';
import 'package:officeplus/src/components/custom_app_bar.dart';
import 'package:officeplus/src/models/subscription.dart';
import 'package:officeplus/src/models/transaction.dart';
import 'package:officeplus/src/settings/settings_controller.dart';

import '../components/custom_button.dart';
import '../components/custom_location_box.dart';

class PaymentCreateView extends StatefulWidget {
  final Subscription subscription;
  final TransactionMode transactionMode;

  const PaymentCreateView({
    super.key,
    required this.subscription,
    required this.settingsController,
    required this.transactionMode
  });

  final SettingsController settingsController;

  @override
  State<PaymentCreateView> createState() => _PaymentCreateState();
}

class _PaymentCreateState extends State<PaymentCreateView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        elevation: 0,
        title: "Payment",
        onBack: () => Navigator.pop(context),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Column(
              children: [
                CustomLocationView(location: widget.subscription.location!),

                const SizedBox(height: 40.0),

                CustomButton(onTap: () {
                }, text: "Confirm Payment")
              ],
            ),
          ),
        ),
      ),
    );
  }

}