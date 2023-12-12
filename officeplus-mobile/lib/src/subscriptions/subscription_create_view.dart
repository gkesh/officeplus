import 'package:dart_casing/dart_casing.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/models/subscription.dart';
import 'package:officeplus/src/models/transaction.dart';
import 'package:officeplus/src/settings/settings_controller.dart';

import '../models/user.dart';
import '../payments/payment_create_view.dart';
import '../theme.dart';
import './subscription_scan_view.dart';

import '../components/custom_button.dart';
import '../components/custom_dropdown_button.dart';
import '../components/custom_location_box.dart';
import '../components/custom_text_field.dart';

import '../components/custom_app_bar.dart';
import '../models/location.dart';

class SubscriptionCreateView extends StatelessWidget {
  final Location location;
  final User user;

  SubscriptionCreateView({
    super.key,
    required this.location,
    required this.user,
    required this.settingsController
  });

  final SettingsController settingsController;
  final paymentTypeController = TextEditingController();
  final durationController = TextEditingController();
  final durationUnitController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final List<String> durationUnits = location.type == LocationType.desk ? ['Hour', 'Day']: ['Day'];
    final List<String> paymentMethods = [
      "Midtrans",
      "Credit Card",
      "Debit Card",
      "Cash"
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'New Subscription',
        elevation: 0,
        onBack: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SubscriptionScanView(settingsController: settingsController, user: user,))),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Column(
              children: [
                CustomLocationView(location: location),
                const SizedBox(height: 40.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Make Choices!",
                      style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 20.0
                      ),
                    ),

                    const SizedBox(
                      height: 10.0,
                    ),

                    Text(
                      "Fill in the details of your subscription and choose how you wanna pay.",
                      style: TextStyle(
                          color: Colors.grey.shade500,
                          fontSize: 14.0
                      ),
                    ),

                    const SizedBox(
                      height: 35.0,
                    ),

                    CustomTextField(
                        controller: durationController,
                        label: "Duration",
                        hint: "Subscription Duration",
                        hideText: false
                    ),

                    const SizedBox(
                      height: 35.0,
                    ),

                    CustomDropdownButton(
                        label: "Unit of Time",
                        selection: "DAY",
                        items: durationUnits,
                        controller: durationUnitController
                    ),

                    const SizedBox(
                      height: 30.0,
                    ),

                    CustomDropdownButton(
                        label: "Payment Method",
                        selection: "CASH",
                        items: paymentMethods,
                        controller: paymentTypeController
                    ),
                  ],
                ),
                CustomButton(onTap: () {
                  int? duration = int.tryParse(durationController.text);

                  if (duration == null) {
                    Fluttertoast.showToast(
                        msg: "Please enter number for duration",
                        backgroundColor: CustomColors.primary,
                        textColor: Colors.white,
                        fontSize: 14.0,
                        gravity: ToastGravity.TOP
                    );
                    return;
                  }

                  DurationUnit durationUnit = DurationUnit.values.byName(Casing.camelCase(durationUnitController.text));
                  TransactionMode mode = TransactionMode.values.byName(Casing.camelCase(paymentTypeController.text));

                  Subscription subscription = Subscription(
                    duration: duration,
                    unit: durationUnit,
                    location: location,
                    locationId: location.id
                  );

                  Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentCreateView(subscription: subscription, transactionMode: mode, settingsController: settingsController, user: user)));
                }, text: "Proceed to Payment")
              ],
            ),
          ),
        ),
      ),
    );
  }
}