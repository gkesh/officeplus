import 'package:dart_casing/dart_casing.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:officeplus/src/notifications.dart';
import 'package:officeplus/src/payments/payment_controller.dart';
import 'package:officeplus/src/payments/payment_service.dart';
import 'package:officeplus/src/payments/payment_success_view.dart';

import '../models/user.dart';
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
  final User user;

  const PaymentCreateView({
    super.key,
    required this.subscription,
    required this.settingsController,
    required this.transactionMode,
    required this.user
  });

  final SettingsController settingsController;

  @override
  State<PaymentCreateView> createState() => _PaymentCreateState();
}

class _PaymentCreateState extends State<PaymentCreateView> {
  final PaymentController paymentController = PaymentController(PaymentService());
  bool _isSending = false;
  final NumberFormat currencyForm = NumberFormat("###,###.0#", "en_US");

  @override
  void initState() {
    super.initState();
  }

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
                                "Rate (Rp.)",
                                style: TextStyle(
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white
                                ),
                                textAlign: TextAlign.end,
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
                                currencyForm.format((
                                    widget.subscription.unit == DurationUnit.hour
                                        ? widget.subscription.location!.rateHourly
                                        : widget.subscription.location!.rateDaily
                                )).split(".")[0],
                                style: const TextStyle(
                                  fontSize: 14.0
                                ),
                                textAlign: TextAlign.end,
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
                                    "Total (Rp.)",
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
                                  currencyForm.format(widget.subscription.total).split(".")[0],
                                  style: const TextStyle(
                                      fontSize: 14.0,
                                      fontWeight: FontWeight.w900
                                  ),
                                  textAlign: TextAlign.end,
                                )
                              )
                            )
                          ]
                      ),
                    ],
                  ),
                ),

                _isSending ?
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 30.0),
                      child: SizedBox(
                        height: 40.0,
                        width: 40.0,
                        child: CircularProgressIndicator(
                          color: CustomColors.primary,
                        ),
                      ),
                    )
                  ) :
                  CustomButton(onTap: () {
                    if (!_isSending) {
                      setState(() {
                        _isSending = true;
                      });

                      if (widget.transactionMode == TransactionMode.cash) {
                        paymentController.executeCashPayment(widget.subscription).then((transaction) {
                          Fluttertoast.showToast(
                              msg: "Transaction completed successfully: ${transaction!.code}",
                              backgroundColor: CustomColors.primary,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              gravity: ToastGravity.TOP
                          );
                          
                          Duration notificationTriggerDuration = widget.subscription.unit! == DurationUnit.day ? Duration(days: widget.subscription.duration!): Duration(hours: widget.subscription.duration!); 
                          Notifications().scheduleNotification(
                            id: transaction.subscription!.id!,
                            title: "Subscription expiring soon!",
                            body: "Your subscription to ${widget.subscription.location!.title} is about to expire, please renew your subscription or prepare for checkout immediately",
                            triggerDuration: notificationTriggerDuration
                          ).then((value) {
                            Fluttertoast.showToast(
                                msg: "Notification for subscription expiry scheduled for ${DateTime.now().add(notificationTriggerDuration)}",
                                backgroundColor: CustomColors.primary,
                                textColor: Colors.white,
                                fontSize: 14.0,
                                gravity: ToastGravity.TOP
                            );
                          });

                          Navigator.push(context, MaterialPageRoute(builder: (context) => PaymentSuccessView(transaction: transaction, settingsController: widget.settingsController, user: widget.user)));
                        }).catchError((error) {
                          Fluttertoast.showToast(
                              msg: error.toString(),
                              backgroundColor: CustomColors.primary,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              gravity: ToastGravity.TOP
                          );
                        });
                      } else {
                        Fluttertoast.showToast(
                            msg: "Sorry, this payment method is not yet available. Please select another option!",
                            backgroundColor: CustomColors.primary,
                            textColor: Colors.white,
                            fontSize: 14.0,
                            gravity: ToastGravity.TOP
                        );
                      }
                    }
                  }, text: "Confirm Payment")
              ],
            ),
          ),
        ),
      ),
    );
  }

}