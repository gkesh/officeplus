import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_login_view.dart';
import 'package:officeplus/src/auth/auth_service.dart';
import 'package:officeplus/src/components/custom_button.dart';

import '../components/custom_app_bar.dart';
import '../components/custom_maintenance.dart';

import '../theme.dart';
import './settings_controller.dart';

/// Displays the various settings that can be customized by the user.
///
/// When a user changes a setting, the SettingsController is updated and
/// Widgets that listen to the SettingsController are rebuilt.
class SettingsView extends StatelessWidget {
  SettingsView({
    super.key,
    required this.controller
  });

  static const routeName = '/settings';

  final SettingsController controller;
  final AuthController authController =  AuthController(AuthService());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        title: "Settings",
        onBack: () => Navigator.pop(context),
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CustomMaintenance(
              name: "Settings Page",
            ),
            CustomButton(
              text: "Sign Out",
              onTap: () {
                authController.logout().then((value) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => AuthLoginView(authController: authController, settingsController: controller)));
                }).catchError((e) {
                  Fluttertoast.showToast(
                      msg: "Failed to login user!",
                      backgroundColor: CustomColors.primary,
                      textColor: Colors.white,
                      fontSize: 14.0,
                      gravity: ToastGravity.TOP
                  );
                });
              },
            )
          ],
        )
      ),
    );
  }
}
