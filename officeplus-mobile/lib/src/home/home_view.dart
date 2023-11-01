import 'package:flutter/material.dart';
import 'package:officeplus/src/custom_colors.dart';
import 'package:officeplus/src/home/home_controller.dart';
import 'package:officeplus/src/home/home_invoice_item.dart';
import 'package:officeplus/src/home/home_service.dart';
import 'package:officeplus/src/models/subscription.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/settings/settings_view.dart';
import 'package:officeplus/src/subscriptions/subscription_scan_view.dart';

import '../models/invoice.dart';
import '../models/user.dart';
import '../subscriptions/subscription_detail_view.dart';
import 'home_subscription_item.dart';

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

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _subscriptions = widget.homeController.subscriptions();
    _invoices = widget.homeController.invoices();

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
                          widget.user.profile!,
                          height: 75.0,
                          width: 75.0,
                        ),
                      ),

                      const SizedBox(width: 20.0),

                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi, ${widget.user.name!}',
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
                  child: InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SubscriptionScanView())),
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
                    Text(
                      "No active subscriptions",
                      style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.blueGrey.shade500,
                          fontWeight: FontWeight.w900
                      ),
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

                    _invoices != null && _invoices!.isNotEmpty ? Column(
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
                        "No pending invoices",
                        style: TextStyle(
                            fontSize: 14.0,
                            color: Colors.blueGrey.shade500,
                            fontWeight: FontWeight.w900,
                            fontStyle: FontStyle.italic
                        ),
                      )
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}