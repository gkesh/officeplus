import 'package:flutter/material.dart';
import 'package:officeplus/src/components/custom_app_bar.dart';
import 'package:officeplus/src/components/custom_maintenance.dart';

import 'settings_controller.dart';

/// Displays the various settings that can be customized by the user.
///
/// When a user changes a setting, the SettingsController is updated and
/// Widgets that listen to the SettingsController are rebuilt.
class SettingsView extends StatelessWidget {
  const SettingsView({super.key, required this.controller});

  static const routeName = '/settings';

  final SettingsController controller;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Settings",
        onBack: () => Navigator.pop(context),
        elevation: 0.0,
      ),
      body: const Padding(
        padding: EdgeInsets.all(25.0),
        child: CustomMaintenance(
          name: "Settings Page",
        )
      ),
    );
  }
}
