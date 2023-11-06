import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/subscriptions/subscription_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_service.dart';

import '../components/custom_app_bar.dart';
import '../components/custom_circle_progress.dart';
import '../components/custom_location_box.dart';
import '../components/custom_device_toggle.dart';

import '../models/device.dart';
import '../theme.dart';

import '../models/location.dart';
import '../models/subscription.dart';

class SubscriptionDetailView extends StatefulWidget {
  final Subscription subscription;
  final SubscriptionController controller = SubscriptionController(SubscriptionService());

  SubscriptionDetailView({
    super.key,
    required this.subscription
  });

  @override
  State<SubscriptionDetailView> createState() => _SubscriptionDetailState();
}

class _SubscriptionDetailState extends State<SubscriptionDetailView> {
  late Subscription _subscription;
  
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    _subscription = widget.subscription;
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: '${_subscription.location!.type!.str}#${_subscription.location!.id}',
        onBack: () => Navigator.pop(context),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomLocationView(location: _subscription.location!),
              const SizedBox(height: 30.0),
              Container(
                padding: const EdgeInsets.all(18.0),
                decoration: BoxDecoration(
                  color: Colors.blueGrey.shade50,
                  borderRadius: BorderRadius.circular(25.0),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomCircleProgress(
                                percent: 0.8,
                                text: "2",
                                progressColor: CustomColors.primary
                            ),
                            const SizedBox(height: 5.0),
                            const Text(
                              "Days",
                              style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900
                              ),
                            )
                          ],
                        )
                    ),
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomCircleProgress(
                                percent: 0.2,
                                text: "1",
                                progressColor: CustomColors.primary
                            ),
                            const SizedBox(height: 5.0),
                            const Text(
                              "Hours",
                              style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900
                              ),
                            )
                          ],
                        )
                    ),
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomCircleProgress(
                                percent: 0.9,
                                text: "58",
                                progressColor: CustomColors.primary
                            ),
                            const SizedBox(height: 5.0),
                            const Text(
                              "Minutes",
                              style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900
                              ),
                            )
                          ],
                        )
                    ),
                    Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            CustomCircleProgress(
                                percent: 0.7,
                                text: "49",
                                progressColor: CustomColors.primary
                            ),
                            const SizedBox(height: 5.0),
                            const Text(
                              "Seconds",
                              style: TextStyle(
                                  fontSize: 12.0,
                                  fontWeight: FontWeight.w900
                              ),
                            )
                          ],
                        )
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30.0),

              const Text(
                "Interactibles",
                style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 20.0
                ),
              ),

              const SizedBox(
                height: 10.0,
              ),

              Text(
                "Here are the devices that you can control within this current space. Click the buttons to turn them on or off.",
                style: TextStyle(
                    color: Colors.grey.shade500,
                    fontSize: 14.0
                ),
              ),

              const SizedBox(height: 30.0),

              Wrap(
                  children: _subscription.location!.devices != null && _subscription.location!.devices!.isNotEmpty ? _subscription.location!.devices!.asMap().entries.map<Container>((entry) => Container(
                    margin: EdgeInsets.only(right: MediaQuery.sizeOf(context).width * 0.04),
                    width: MediaQuery.sizeOf(context).width * 0.25,
                    height: MediaQuery.sizeOf(context).width * 0.25,
                    child: Material(
                      borderRadius: BorderRadius.circular(24.0),
                      child: InkWell(
                        onTap: () {
                          Device device = _subscription.location!.devices![entry.key];

                          widget.controller.toggleDevice(device.id).then((value) {
                            setState(() => _subscription.location!.devices![entry.key].status = !device.status!);
                          }).catchError((e) {
                            Fluttertoast.showToast(
                                msg: "Failed to perform action",
                                backgroundColor: CustomColors.primary,
                                textColor: Colors.white,
                                fontSize: 14.0,
                                gravity: ToastGravity.TOP
                            );
                          });
                        },
                        child: CustomDeviceToggle(device: entry.value),
                      ),
                    ),
                  )).toList() : [
                    Container(
                      padding: const EdgeInsets.all(18.0),
                      width: MediaQuery.sizeOf(context).width * 0.85,
                      decoration: BoxDecoration(
                        color: CustomColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(25.0),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                              flex: 1,
                              child: Icon(
                                Icons.sentiment_dissatisfied_rounded,
                                size: 32.0,
                                color: CustomColors.primary,
                              )
                          ),
                          const SizedBox(
                              width: 10.0
                          ),
                          Expanded(
                              flex: 7,
                              child: Text(
                                "Sorry! No registered devices were found for this location. Please contact the front desk if needed.",
                                style: TextStyle(
                                    color: CustomColors.primary,
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700
                                ),
                              )
                          )
                        ],
                      ),
                    )
                  ]
              ),
            ],
          ),
        ),
      )
    );
  }
}