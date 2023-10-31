import 'package:flutter/material.dart';
import 'package:officeplus/src/components/custom_button.dart';
import 'package:officeplus/src/components/custom_dropdown_button.dart';
import 'package:officeplus/src/components/custom_location_box.dart';
import 'package:officeplus/src/components/custom_text_field.dart';
import 'package:officeplus/src/custom_colors.dart';

import '../components/custom_app_bar.dart';
import '../models/location.dart';

class SubscriptionCreateView extends StatelessWidget {
  final Location location;

  SubscriptionCreateView({
    super.key,
    required this.location
  });

  final paymentTypeController = TextEditingController();
  final durationController = TextEditingController();
  final durationUnitController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'New Subscription',
        elevation: 0,
        onBack: () => {},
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
                        selection: "HOUR",
                        items: const [
                          "Hour",
                          "Day"
                        ],
                        controller: durationUnitController
                    ),

                    const SizedBox(
                      height: 35.0,
                    ),

                    CustomDropdownButton(
                        label: "Payment Method",
                        selection: "IPAYMU",
                        items: const [
                          "iPaymu",
                          "Credit Card",
                          "Debit Card",
                          "Employee Credit"
                        ],
                        controller: paymentTypeController
                    ),
                  ],
                ),
                CustomButton(onTap: () => {}, text: "Proceed to Payment")
              ],
            ),
          ),
        ),
      ),
    );
  }
}