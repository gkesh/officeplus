import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/home/home_view.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_service.dart';

import '../components/custom_button.dart';
import '../components/custom_location_box.dart';
import '../components/custom_device_toggle.dart';

import '../models/device.dart';
import '../models/user.dart';
import '../theme.dart';

import '../models/location.dart';

class SubscriptionMaintenanceView extends StatefulWidget {
  final User user;
  final SettingsController settingsController;
  final Location location;
  final SubscriptionController controller = SubscriptionController(SubscriptionService());

  SubscriptionMaintenanceView({
    super.key,
    required this.location,
    required this.user,
    required this.settingsController
  });

  @override
  State<SubscriptionMaintenanceView> createState() => _SubscriptionMaintenanceState();
}

class _SubscriptionMaintenanceState extends State<SubscriptionMaintenanceView> {
  late Location _location;
  bool _isToggling = false;

  @override
  void initState() {
    _location = widget.location;
    super.initState();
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
            padding: const EdgeInsets.all(25.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50.0,),
                Text(
                  'Maintenance Mode',
                  style: TextStyle(
                    color: CustomColors.primary,
                    fontWeight: FontWeight.w900,
                    fontSize: 24.0
                  ),
                ),

                const SizedBox(height: 30.0,),

                CustomLocationView(location: _location),

                CustomButton(
                  text: 'Finish up!',
                  onTap: () {
                    widget.controller.updateMaintenance(widget.location.id, false).then((success) {
                      if (success) {
                        Fluttertoast.showToast(
                            msg: "Released maintenance mode from location!",
                            backgroundColor: CustomColors.primary,
                            textColor: Colors.white,
                            fontSize: 14.0,
                            gravity: ToastGravity.TOP
                        );

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                              HomeView(
                                user: widget.user,
                                settingsController: widget.settingsController
                              )
                          )
                        );
                      } else {
                        Fluttertoast.showToast(
                            msg: "Failed to update maintenance status, please retry!",
                            backgroundColor: CustomColors.primary,
                            textColor: Colors.white,
                            fontSize: 14.0,
                            gravity: ToastGravity.TOP
                        );
                      }
                    }).catchError((error) {
                      Fluttertoast.showToast(
                          msg: "Failed to update maintenance status, please retry!",
                          backgroundColor: CustomColors.primary,
                          textColor: Colors.white,
                          fontSize: 14.0,
                          gravity: ToastGravity.TOP
                      );
                    });
                  },
                ),

                const SizedBox(height: 30.0,),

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
                    children: _location.devices != null && _location.devices!.isNotEmpty ? _location.devices!.asMap().entries.map<Container>((entry) => Container(
                      margin: EdgeInsets.only(right: MediaQuery.sizeOf(context).width * 0.04),
                      width: MediaQuery.sizeOf(context).width * 0.25,
                      height: MediaQuery.sizeOf(context).width * 0.25,
                      child: Material(
                        borderRadius: BorderRadius.circular(24.0),
                        child: InkWell(
                          onTap: () {
                            if (!_isToggling) {
                              setState(() {
                                _isToggling = true;
                              });

                              Device device = _location.devices![entry.key];

                              widget.controller.toggleDevice(device.id).then((value) {
                                setState(() {
                                  _location.devices![entry.key].status = !device.status!;
                                  _isToggling = false;
                                });
                              }).catchError((e) {
                                Fluttertoast.showToast(
                                    msg: "Failed to perform action",
                                    backgroundColor: CustomColors.primary,
                                    textColor: Colors.white,
                                    fontSize: 14.0,
                                    gravity: ToastGravity.TOP
                                );

                                setState(() {
                                  _isToggling = false;
                                });
                              });
                            }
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