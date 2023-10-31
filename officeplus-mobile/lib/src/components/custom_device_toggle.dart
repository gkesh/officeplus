import 'package:flutter/material.dart';
import 'package:officeplus/src/custom_colors.dart';
import 'package:officeplus/src/models/device.dart';

class CustomDeviceToggle extends StatelessWidget {
  final Device device;

  const CustomDeviceToggle({
    super.key,
    required this.device
  });

  IconData getIcon () {
    if (device.type == DeviceType.light) {
      return device.status! ? Icons.light_outlined : Icons.light_rounded;
    } else {
      return device.status! ? Icons.lock_outline_rounded : Icons.lock_open_rounded;
    }
  }

  String getText () {
    if (device.type == DeviceType.light) {
      return device.status! ? "On" : "Off";
    } else {
      return device.status! ? "Locked": "Unlocked";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.0),
          color: device.status! ? CustomColors.primary.withOpacity(0.1) : Colors.blueGrey.shade50,
          boxShadow: [
            BoxShadow(
              offset: const Offset(12, 11),
              blurRadius: 26,
              color: (device.status! ? CustomColors.primary : Colors.blueGrey.shade500).withOpacity(0.1),
            )
          ]
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              getIcon(),
              size: 32.0,
              color: device.status! ? CustomColors.primary : Colors.blueGrey.shade700,
            ),
            const SizedBox(height: 5.0),
            Text(
              getText(),
              style: TextStyle(
                fontSize: 12.0,
                fontWeight: FontWeight.w900,
                color: device.status! ? CustomColors.primary: Colors.blueGrey
              ),
            )
          ],
        ),
      ),
    );
  }
}