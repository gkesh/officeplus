import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:officeplus/src/models/location.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_controller.dart';
import 'package:officeplus/src/subscriptions/subscription_create_view.dart';
import 'package:officeplus/src/subscriptions/subscription_service.dart';

import '../components/custom_app_bar.dart';
import '../components/custom_qr_overlay.dart';
import '../theme.dart';

class SubscriptionScanView extends StatefulWidget {
  SubscriptionScanView({
    super.key,
    required this.settingsController
  });

  final SettingsController settingsController;
  final SubscriptionController controller = SubscriptionController(SubscriptionService());

  @override
  State<SubscriptionScanView> createState() => _SubscriptionScanState();
}

class _SubscriptionScanState extends State<SubscriptionScanView> {
  bool scanComplete = false;
  bool torchEnabled = false;
  String officePlusQrPrefix = "OFPLOC#";

  void resetScan () {
    scanComplete = false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
          title: 'New Order',
          elevation: 0,
          onBack: () => Navigator.pop(context),
      ),
      body: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 40.0),
        padding: const EdgeInsets.all(25.0),
        child: Center(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Title
                    const Text(
                      'Scan QR code',
                      style: TextStyle(
                          fontSize: 18.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),

                    // Spacing
                    const SizedBox(height: 5.0),

                    // Subtitle
                    Text(
                      'Please scan the sticker attached to the location you want to subscribe to.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.grey.shade500
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                  flex: 4,
                  child: Stack(
                    children: [
                      MobileScanner(
                        controller: MobileScannerController(
                          detectionSpeed: DetectionSpeed.normal,
                          torchEnabled: torchEnabled
                        ),
                        onDetect: (BarcodeCapture capture) {
                          if (!scanComplete) {
                            List<Barcode> codes = capture.barcodes;
                            String? code = codes.first.rawValue;

                            if (code == null || !code.startsWith(officePlusQrPrefix)) {
                              Fluttertoast.showToast(
                                  msg: "Invalid QR, please check!",
                                  backgroundColor: CustomColors.primary,
                                  textColor: Colors.white,
                                  fontSize: 14.0,
                                  gravity: ToastGravity.TOP
                              );
                            } else {
                              int id = int.tryParse(code.replaceAll(officePlusQrPrefix, '')) ?? -1;

                              if (id > 0) {
                                scanComplete = true;
                                widget.controller.fetchLocation(id).then((location) {
                                  if (location.state == LocationState.available) {
                                    Navigator.push(context, MaterialPageRoute(
                                        builder: (context) =>
                                            SubscriptionCreateView(
                                              location: location,
                                              settingsController: widget
                                                  .settingsController,)));
                                  } else {
                                    Fluttertoast.showToast(
                                        msg: "Location is not available",
                                        backgroundColor: CustomColors.primary,
                                        textColor: Colors.white,
                                        fontSize: 14.0,
                                        gravity: ToastGravity.TOP
                                    );
                                  }
                                }).catchError((e) {
                                  Fluttertoast.showToast(
                                      msg: "Failed to fetch location!",
                                      backgroundColor: CustomColors.primary,
                                      textColor: Colors.white,
                                      fontSize: 14.0,
                                      gravity: ToastGravity.TOP
                                  );
                                });
                              } else {
                                Fluttertoast.showToast(
                                    msg: "Invalid location Id, please check!",
                                    backgroundColor: CustomColors.primary,
                                    textColor: Colors.white,
                                    fontSize: 14.0,
                                    gravity: ToastGravity.TOP
                                );
                              }
                            }
                          }
                        },
                      ),
                      const CustomQRScannerOverlay(overlayColour: Colors.white)
                    ],
                  )
              ),
              Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(top: 30.0),
                    child: Container(
                      width: MediaQuery.sizeOf(context).width * 0.3,
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage('assets/images/logo.png'),
                              fit: BoxFit.fitWidth
                          )
                      ),
                    ),
                  )
              ),
            ],
          ),
        ),
      ),
    );
  }
}