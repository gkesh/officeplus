import 'package:flutter/material.dart';
import 'package:officeplus/src/custom_colors.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/settings/settings_view.dart';
import 'package:officeplus/src/subscriptions/subscription_scan_view.dart';

// import '../models/invoice.dart';
// import '../models/subscription.dart';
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

  const HomeView({
    super.key,
    required this.user,
    required this.settingsController
  });

  static const String routeName = '/';

  @override
  State<HomeView> createState() => _HomeState();
}

class _HomeState extends State<HomeView> {
  // late List<Subscription>? _subscriptions;
  // late List<Invoice>? _invoices;

  @override
  void initState() {
    super.initState();
    // _subscriptions = [];
    // _invoices = [];
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

              Container(
                height: 400.0,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(25.0)
                ),
              ),

              const SizedBox(height: 30.0),

              Container(
                height: 400.0,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(25.0)
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}