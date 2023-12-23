import 'package:dart_casing/dart_casing.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../home/home_view.dart';
import '../models/location.dart';
import '../models/subscription.dart';
import '../models/transaction.dart';
import '../settings/settings_controller.dart';
import '../models/user.dart';
import '../payments/payment_create_view.dart';
import '../theme.dart';

import '../components/custom_button.dart';
import '../components/custom_location_box.dart';
import '../components/custom_text_field.dart';

import '../components/custom_app_bar.dart';

class SubscriptionCreateView extends StatefulWidget {
  final Location location;
  final User user;
  final SettingsController settingsController;

  const SubscriptionCreateView({
    super.key,
    required this.location,
    required this.user,
    required this.settingsController
  });
  
  @override
  State<SubscriptionCreateView> createState() => _SubscriptionCreateState();
}

class _SubscriptionCreateState extends State<SubscriptionCreateView> {
  List<String> durationUnits = ['Day'];
  final List<String> paymentMethods = [
    "Midtrans",
    "Credit Card",
    "Debit Card",
    "Cash"
  ];
  final List<String> disabledPaymentMethods = [
    "Midtrans",
    "Credit Card",
    "Debit Card"
  ];
  String selectedDurationUnit = 'DAY';
  String selectedPaymentMethod = 'CASH';

  final durationController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.location.type == LocationType.desk) {
      durationUnits = ['Hour', 'Day'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: 'New Subscription',
        elevation: 0,
        onBack: () => Navigator.push(context, MaterialPageRoute(builder: (context) => HomeView(settingsController: widget.settingsController, user: widget.user,))),
      ),
      body: SingleChildScrollView(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(25.0),
          child: Center(
            child: Column(
              children: [
                CustomLocationView(location: widget.location),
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

                    // CustomDropdownButton(
                    //     label: "Unit of Time",
                    //     items: durationUnits,
                    //     controller: durationUnitController
                    // ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Unit of Time",
                          style: TextStyle(
                              color: CustomColors.primary,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700
                          ),
                        ),

                        const SizedBox(
                          height: 10.0,
                        ),

                        DropdownButton(
                            isExpanded: true,
                            icon: const Icon(Icons.expand_more),
                            value: selectedDurationUnit,
                            items: durationUnits.map((String item) {
                              return DropdownMenuItem(
                                  value: item.toUpperCase().replaceAll(" ", "_"),
                                  child: Text(
                                    item,
                                    style: TextStyle(
                                        color: Colors.grey.shade900
                                    ),
                                  )
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              if (value != null) {
                                setState(() {
                                  selectedDurationUnit = value;
                                });
                              }
                            }
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 30.0,
                    ),

                    // CustomDropdownButton(
                    //     label: "Payment Method",
                    //     items: paymentMethods,
                    //     controller: paymentTypeController,
                    //     disabledItems: disabledPaymentMethods,
                    // ),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Payment Method",
                          style: TextStyle(
                              color: CustomColors.primary,
                              fontSize: 14.0,
                              fontWeight: FontWeight.w700
                          ),
                        ),

                        const SizedBox(
                          height: 10.0,
                        ),

                        DropdownButton(
                            isExpanded: true,
                            icon: const Icon(Icons.expand_more),
                            value: selectedPaymentMethod,
                            items: paymentMethods.map((String item) {
                              return DropdownMenuItem(
                                  value: item.toUpperCase().replaceAll(" ", "_"),
                                  child: Text(
                                    item,
                                    style: TextStyle(
                                        color: !disabledPaymentMethods.contains(item) ? Colors.grey.shade900: Colors.grey.shade500
                                    ),
                                  )
                              );
                            }).toList(),
                            onChanged: (String? value) {
                              if (value != null) {
                                if (disabledPaymentMethods.where((item) => item.toUpperCase().replaceAll(" ", "_") == value).isEmpty) {
                                  setState(() {
                                    selectedPaymentMethod = value;
                                  });
                                }
                              }
                            }
                        ),
                      ],
                    )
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

                  DurationUnit durationUnit = DurationUnit.values.byName(Casing.camelCase(selectedDurationUnit));
                  TransactionMode mode = TransactionMode.values.byName(Casing.camelCase(selectedPaymentMethod));

                  Subscription subscription = Subscription(
                      duration: duration,
                      unit: durationUnit,
                      location: widget.location,
                      locationId: widget.location.id
                  );

                  Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentCreateView(subscription: subscription, transactionMode: mode, settingsController: widget.settingsController, user: widget.user)));
                }, text: "Proceed to Payment")
              ],
            ),
          ),
        ),
      ),
    );
  }
}