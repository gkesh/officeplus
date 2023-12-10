import 'dart:async';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/models/location.dart';
import 'package:officeplus/src/subscriptions/subscription_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_maintenance_view.dart';
import 'package:officeplus/src/subscriptions/subscription_service.dart';

import '../routes.dart';
import '../theme.dart';

import './home_controller.dart';
import './home_invoice_item.dart';
import './home_service.dart';
import './home_subscription_item.dart';

import '../models/subscription.dart';
import '../settings/settings_controller.dart';
import '../settings/settings_view.dart';

import '../subscriptions/subscription_detail_view.dart';
import '../subscriptions/subscription_scan_view.dart';

import '../models/invoice.dart';
import '../models/user.dart';

class HomeCTA {
  final String text;
  final IconData icon;

  HomeCTA({
    required this.icon,
    required this.text
  });
}

class HomeView extends StatefulWidget {
  final User user;
  final SettingsController settingsController;
  final HomeController homeController = HomeController(HomeService());
  final SubscriptionController subscriptionController = SubscriptionController(SubscriptionService());

  HomeView({
    super.key,
    required this.user,
    required this.settingsController
  });

  static const String routeName = '/home';

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  late List<Subscription>? _subscriptions;
  late List<Invoice>? _invoices;
  late Timer _timer;

  bool _subscriptionsLoading = true;
  bool _invoicesLoading = true;

  String _subscriptionsText = "No active subscriptions";
  String _invoicesText = "No pending invoices";

  void _initData() {
    switch (widget.user.type) {
      case UserType.member:
        widget.homeController.subscriptions().then((value) {
          setState(() {
            _subscriptions = value;
            _subscriptionsLoading = false;
          });
        }).catchError((e) {
          setState(() {
            _subscriptions = null;
            _subscriptionsText = "Failed to load subscriptions";
            _subscriptionsLoading = false;
          });
        });

        widget.homeController.invoices().then((value) {
          setState(() {
            _invoices = value;
            _invoicesLoading = false;
          });
        }).catchError((e) {
          setState(() {
            _invoices = null;
            _invoicesText = "Failed to load invoices";
            _invoicesLoading = false;
          });
        });
      case UserType.staff:
        widget.subscriptionController.fetchMaintenanceLocation().then((id) {
          if (id != null) {
            widget.subscriptionController.fetchLocation(id).then((location) {
              if (location.state == LocationState.maintenance) {
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) =>
                        SubscriptionMaintenanceView(
                          user: widget.user,
                          location: location,
                          settingsController: widget.settingsController,
                        )
                    )
                );
              } else {
                widget.subscriptionController.clearMaintenanceLocation().then((value) {
                  Fluttertoast.showToast(
                      msg: "Reset maintenance location, please scan to proceed",
                      backgroundColor: CustomColors.primary,
                      textColor: Colors.white,
                      fontSize: 14.0,
                      gravity: ToastGravity.TOP
                  );
                }).catchError((error) {
                  Fluttertoast.showToast(
                      msg: error.toString(),
                      backgroundColor: CustomColors.primary,
                      textColor: Colors.white,
                      fontSize: 14.0,
                      gravity: ToastGravity.TOP
                  );
                });
              }
            }).catchError((error) {
              widget.subscriptionController.clearMaintenanceLocation().then((value) {
                Fluttertoast.showToast(
                    msg: "Reset maintenance location, please scan to proceed",
                    backgroundColor: CustomColors.primary,
                    textColor: Colors.white,
                    fontSize: 14.0,
                    gravity: ToastGravity.TOP
                );
              }).catchError((error) {
                Fluttertoast.showToast(
                    msg: error.toString(),
                    backgroundColor: CustomColors.primary,
                    textColor: Colors.white,
                    fontSize: 14.0,
                    gravity: ToastGravity.TOP
                );
              });

              Fluttertoast.showToast(
                  msg: error.toString(),
                  backgroundColor: CustomColors.primary,
                  textColor: Colors.white,
                  fontSize: 14.0,
                  gravity: ToastGravity.TOP
              );
            });
          }
        }).catchError((error) {
          Fluttertoast.showToast(
              msg: error.toString(),
              backgroundColor: CustomColors.primary,
              textColor: Colors.white,
              fontSize: 14.0,
              gravity: ToastGravity.TOP
          );
        });
      default:
        return;
    }

    // Notifications().showNotification(
    //     id: 1,
    //     title: 'Welcome back, ${widget.user.name!.split(' ')[0]}',
    //     body: 'Make sure to check your subscriptions and invoices to stay up to date!'
    // );
  }

  @override
  void initState() {
    super.initState();
    _initData();

    _timer = Timer.periodic(
      const Duration(seconds: 10),
      (_) => _initData(),
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<String> name = widget.user.name!.split(' ');
    name.removeLast();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 80.0, right: 25.0, left: 25.0, bottom: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(25.0),
                        child: Image.network(
                          '${Routes.avatarsApi}${widget.user.profile!}',
                          height: 75.0,
                          width: 75.0,
                        ),
                      ),

                      const SizedBox(width: 20.0),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi, ${name.join(' ')}",
                            style: const TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.w900
                            ),
                          ),

                          Text(
                            widget.user.email!,
                            style: const TextStyle(
                                fontSize: 14.0,
                                fontWeight: FontWeight.w600,
                                color: Colors.blueGrey
                            ),
                          ),

                          const SizedBox(height: 6.0),

                          Container(
                            padding: const EdgeInsets.only(left: 12.0, right: 12.0, top: 4.0, bottom: 4.0),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.0),
                                color: CustomColors.primary
                            ),
                            child: Text(
                              widget.user.type!.str,
                              style: const TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.white
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  Material(
                    borderRadius: BorderRadius.circular(24.0),
                    child: InkWell(
                        onTap: () =>
                            Navigator.push(context, MaterialPageRoute(builder: (context) => SettingsView(controller: widget.settingsController))),
                        child: Container(
                          width: 50.0,
                          height: 50.0,
                          padding: const EdgeInsets.all(15.0),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              color: Colors.blueGrey.shade50,
                              boxShadow: [
                                BoxShadow(
                                  offset: const Offset(12, 11),
                                  blurRadius: 26,
                                  color: Colors.blueGrey.shade500.withOpacity(0.1),
                                )
                              ]
                          ),
                          child: const Icon(
                              Icons.settings,
                              color: Colors.blueGrey,
                              size: 20.0
                          ),
                        )
                    ),
                  )
                ],
              ),

              const SizedBox(height: 30.0),

              // Location CTAs
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  HomeCTA(icon: Icons.desk, text: "Desk"),
                  HomeCTA(icon: Icons.home_repair_service_outlined, text: "Storage"),
                  HomeCTA(icon: Icons.bed_rounded, text: "Room")
                ].map<Material>((HomeCTA cta) => Material(
                  borderRadius: BorderRadius.circular(24.0),
                  child: InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SubscriptionScanView(settingsController: widget.settingsController, user: widget.user,))),
                    child: Container(
                      width: 100.0,
                      height: 100.0,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24.0),
                          color: Colors.blueGrey.shade50,
                          boxShadow: [
                            BoxShadow(
                              offset: const Offset(12, 11),
                              blurRadius: 26,
                              color: Colors.blueGrey.shade500.withOpacity(0.1),
                            )
                          ]
                      ),
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              cta.icon,
                              size: 32.0,
                              color: Colors.blueGrey.shade700,
                            ),
                            const SizedBox(height: 5.0),
                            Text(
                              cta.text,
                              style: const TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.blueGrey
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                )).toList(),
              ),

              const SizedBox(height: 30.0),

              widget.user.type == UserType.member ?
                  Column(
                    children: [
                      // Subscriptions Box
                      Container(
                        padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(16, 16),
                                blurRadius: 26,
                                color: Colors.blueGrey.shade900.withOpacity(0.1),
                              )
                            ]
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 50.0,
                                  width: 50.0,
                                  decoration: BoxDecoration(
                                      color: Colors.green.shade50,
                                      borderRadius: BorderRadius.circular(12.0),
                                      boxShadow: [
                                        BoxShadow(
                                          offset: const Offset(12, 11),
                                          blurRadius: 26,
                                          color: Colors.green.shade500.withOpacity(0.1),
                                        )
                                      ]
                                  ),
                                  child: Icon(
                                      Icons.local_mall_outlined,
                                      size: 24.0,
                                      color: Colors.green.shade800
                                  ),
                                ),

                                const SizedBox(width: 12.0),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Subscriptions",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 20.0
                                      ),
                                    ),

                                    Text(
                                      "Tap to view more details and controls",
                                      style: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14.0
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),

                            const SizedBox(height: 20.0),

                            _subscriptionsLoading ?
                            Container(
                                padding: const EdgeInsets.all(25.0),
                                child: Center(
                                  child: SizedBox(
                                    height: 30.0,
                                    width: 30.0,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                          color: CustomColors.primary,
                                          strokeWidth: 4.0
                                      ),
                                    ),
                                  ),
                                )
                            ) :
                            (
                                _subscriptions != null && _subscriptions!.isNotEmpty ? Column(
                                  children: [
                                    ..._subscriptions!.map<Container>((Subscription subscription) {
                                      return Container(
                                        decoration: BoxDecoration(
                                            border: Border(
                                                top: BorderSide(
                                                    color: Colors.blueGrey.shade50
                                                )
                                            )
                                        ),
                                        padding: const EdgeInsets.only(top: 16.0, bottom: 16.0),
                                        child: Material(
                                          color: Colors.white,
                                          child: InkWell(
                                            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => SubscriptionDetailView(subscription: subscription))),
                                            child: HomeSubscriptionItem(subscription: subscription),
                                          ),
                                        ),
                                      );
                                    }).toList()
                                  ],
                                ) :
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Text(
                                    _subscriptionsText,
                                    style: TextStyle(
                                        fontSize: 14.0,
                                        fontStyle: FontStyle.italic,
                                        color: Colors.blueGrey.shade500,
                                        fontWeight: FontWeight.w900
                                    ),
                                  ),
                                )
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 30.0),

                      // Invoice Box
                      Container(
                        padding: const EdgeInsets.only(top: 16.0, left: 16.0, right: 16.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25.0),
                            boxShadow: [
                              BoxShadow(
                                offset: const Offset(16, 16),
                                blurRadius: 26,
                                color: Colors.blueGrey.shade900.withOpacity(0.1),
                              )
                            ]
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  height: 50.0,
                                  width: 50.0,
                                  decoration: BoxDecoration(
                                      color: Colors.amber.shade50,
                                      borderRadius: BorderRadius.circular(12.0),
                                      boxShadow: [
                                        BoxShadow(
                                          offset: const Offset(12, 11),
                                          blurRadius: 26,
                                          color: Colors.amber.shade500.withOpacity(0.1),
                                        )
                                      ]
                                  ),
                                  child: Icon(
                                      Icons.receipt_long_rounded,
                                      size: 24.0,
                                      color: Colors.amber.shade800
                                  ),
                                ),

                                const SizedBox(width: 12.0),

                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Invoices",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w900,
                                          fontSize: 20.0
                                      ),
                                    ),

                                    Text(
                                      "All unpaid credit invoices with amounts",
                                      style: TextStyle(
                                          color: Colors.grey.shade500,
                                          fontSize: 14.0
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),

                            const SizedBox(height: 20.0),

                            _invoicesLoading ?
                            Container(
                                padding: const EdgeInsets.all(25.0),
                                child: Center(
                                  child: SizedBox(
                                    height: 30.0,
                                    width: 30.0,
                                    child: Center(
                                      child: CircularProgressIndicator(
                                          color: CustomColors.primary,
                                          strokeWidth: 4.0
                                      ),
                                    ),
                                  ),
                                )
                            ) :
                            (_invoices != null && _invoices!.isNotEmpty ? Column(
                              children: [
                                ..._invoices!.map<Container>((Invoice invoice) {
                                  return Container(
                                      decoration: BoxDecoration(
                                          border: Border(
                                              top: BorderSide(
                                                  color: Colors.blueGrey.shade50
                                              )
                                          )
                                      ),
                                      padding: const EdgeInsets.only(top: 16.0, bottom: 16.0),
                                      child: HomeInvoiceItem(invoice: invoice)
                                  );
                                }).toList()
                              ],
                            ) :
                            Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Text(
                                  _invoicesText,
                                  style: TextStyle(
                                      fontSize: 14.0,
                                      color: Colors.blueGrey.shade500,
                                      fontWeight: FontWeight.w900,
                                      fontStyle: FontStyle.italic
                                  ),
                                )
                            ))
                          ],
                        ),
                      ),
                    ],
                  ) :
                  const SizedBox(height: 30.0,)
            ],
          ),
        ),
      )
    );
  }
}