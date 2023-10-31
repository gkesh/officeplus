import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:officeplus/src/components/custom_app_bar.dart';
import 'package:officeplus/src/components/custom_qr_overlay.dart';

class SubscriptionScanView extends StatefulWidget {
  const SubscriptionScanView({ super.key });

  static const routeName = '/';

  @override
  State<SubscriptionScanView> createState() => _SubscriptionScanState();
}

class _SubscriptionScanState extends State<SubscriptionScanView> {
  bool scanComplete = false;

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
          onBack: () => {},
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
                        onDetect: (BarcodeCapture barcodes) {
                          if (!scanComplete) {
                            String code = barcodes.raw ?? '';

                            scanComplete = true;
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