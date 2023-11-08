import 'package:dart_casing/dart_casing.dart';
import 'package:flutter/material.dart';

import '../theme.dart';
import '../settings/settings_controller.dart';

import '../models/subscription.dart';
import '../models/transaction.dart';

import '../components/custom_app_bar.dart';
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

                const SizedBox(height: 20.0),

                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    color: Colors.blueGrey.shade50
                  ),
                  child: Table(
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: [
                      TableRow(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18.0),
                          color: CustomColors.primary,
                          border: Border.all(
                            width: 4.0,
                            color: Colors.blueGrey.shade50
                          ),
                        ),
                        children: const [
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(18.0),
                              child: Text(
                                "Method",
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white
                                ),
                              ),
                            )
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(18.0),
                              child: Text(
                                "Duration",
                                style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white
                                ),
                              )
                            )
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.all(18.0),
                              child: Text(
                                "Rate",
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white
                                ),
                              )
                            )
                          )
                        ]
                      ),

                      TableRow(
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18.0),
                            color: Colors.white,
                            border: Border.all(
                                width: 4.0,
                                color: Colors.blueGrey.shade50
                            )
                        ),
                        children: [
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(18.0),
                              child: Text(
                                Casing.titleCase(widget.transactionMode.str),
                                style: const TextStyle(
                                    fontSize: 14.0
                                ),
                              )
                            )
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(18.0),
                              child: Text(
                                "${widget.subscription.duration.toString()} ${widget.subscription.unit!.str.toLowerCase()}(s)",
                                style: const TextStyle(
                                    fontSize: 14.0
                                ),
                              )
                            )
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(18.0),
                              child: Text(
                                (
                                    widget.subscription.unit == DurationUnit.hour
                                        ? widget.subscription.location!.rateHourly
                                        : widget.subscription.location!.rateDaily
                                ).toString(),
                                style: const TextStyle(
                                    fontSize: 14.0
                                ),
                              )
                            )
                          )
                        ]
                      ),
                      TableRow(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18.0),
                              color: Colors.white,
                              border: Border.all(
                                  width: 4.0,
                                  color: Colors.blueGrey.shade50
                              )
                          ),
                          children: [
                            const TableCell(
                                child: Padding(
                                  padding: EdgeInsets.all(18.0),
                                  child: Text(
                                    "Total",
                                    style: TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w900
                                    ),
                                  )
                                )
                            ),
                            const TableCell(
                              child: Padding(
                                padding: EdgeInsets.all(18.0),
                                child: Text(
                                  "",
                                  style: TextStyle(
                                    fontSize: 14.0,
                                    fontWeight: FontWeight.w900
                                  ),
                                )
                              )
                            ),
                            TableCell(
                              child: Padding(
                                padding: const EdgeInsets.all(18.0),
                                child: Text(
                                  widget.subscription.calculateTotal().toString(),
                                  style: const TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w900
                                  ),
                                )
                              )
                            )
                          ]
                      ),
                    ],
                  ),
                ),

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