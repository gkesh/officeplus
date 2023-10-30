import 'package:flutter/material.dart';

import '../components/custom_app_bar.dart';
import '../models/location.dart';

class LocationSubscriptionView extends StatelessWidget {
  final Location location;

  const LocationSubscriptionView({
    super.key,
    required this.location
  });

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
                child: Container(color: Colors.blueGrey),
              ),
              Expanded(
                  flex: 4,
                  child: Container(color: Colors.green)
              ),
              Expanded(
                  child: Container(color: Colors.deepPurple)
              ),
            ],
          ),
        ),
      ),
    );
  }
}