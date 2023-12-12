import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_login_view.dart';
import 'package:officeplus/src/components/custom_button.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/theme.dart';

import '../components/custom_text_field.dart';
import '../home/home_view.dart';
import '../models/user.dart';

class AuthTokenView extends StatefulWidget {
  final User user;

  const AuthTokenView({
    super.key,
    required this.user,
    required this.authController,
    required this.settingsController
  });

  // Controllers
  final AuthController authController;
  final SettingsController settingsController;

  @override
  State<AuthTokenView> createState() => _AuthTokenState();
}

class _AuthTokenState extends State<AuthTokenView> {
  final tokenController = TextEditingController();
  int _retryCount = 0;

  void incrementRetryCount() {
    setState(() {
      _retryCount = _retryCount + 1;
    });
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        body: SingleChildScrollView(
          child: SafeArea(child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Spacing
              const SizedBox(height: 50.0),

              // Header Text
              Container(
                  alignment: Alignment.topLeft,
                  margin: const EdgeInsets.only(top: 20.0, right: 60.0, left: 60.0, bottom: 60.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Spacing
                      const SizedBox(height: 40.0),

                      const Text(
                        'Verify Token',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 32.0,
                            fontWeight: FontWeight.w600
                        ),
                      ),

                      // Spacing
                      const SizedBox(height: 10.0),

                      Text(
                        'Please enter the OTP code you received on your mobile device',
                        style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 18.0,
                            fontWeight: FontWeight.w500
                        ),
                      ),

                      // Spacing
                      const SizedBox(height: 30.0),

                      CustomTextField(
                          controller: tokenController,
                          label: 'OTP Token',
                          hint: 'Enter the OTP sent to your device',
                          hideText: false
                      ),

                      // Login Button
                      CustomButton(
                        text: 'Verify Account',
                        onTap: () {
                          if (_retryCount > 5) {
                            Fluttertoast.showToast(
                                msg: "Failed to verify token, returning to login",
                                backgroundColor: Colors.black54,
                                textColor: Colors.white,
                                fontSize: 14.0,
                                gravity: ToastGravity.TOP
                            );

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                  AuthLoginView(
                                    authController: widget.authController,
                                    settingsController: widget.settingsController
                                  )
                              )
                            );
                          }

                          Fluttertoast.showToast(
                              msg: "Verifying token, please wait!",
                              backgroundColor: Colors.black54,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              gravity: ToastGravity.TOP
                          );

                          String token = tokenController.text;

                          widget.authController.verifyOtp(widget.user.id!, token).then((success) {
                            if (success == null) {
                              Fluttertoast.showToast(
                                  msg: "Failed to contact verification server!",
                                  backgroundColor: Colors.black54,
                                  textColor: Colors.white,
                                  fontSize: 14.0,
                                  gravity: ToastGravity.TOP
                              );
                              return;
                            }

                            if (!success) {
                              incrementRetryCount();
                              Fluttertoast.showToast(
                                  msg: "Incorrect OTP, please recheck the message!",
                                  backgroundColor: Colors.black54,
                                  textColor: Colors.white,
                                  fontSize: 14.0,
                                  gravity: ToastGravity.TOP
                              );
                              return;
                            }

                            if (success) {
                              widget.authController.login(widget.user.phone!, widget.user.password!).then((auth) {
                                Fluttertoast.showToast(
                                    msg: "Verified successfully, Logging in!",
                                    backgroundColor: Colors.black54,
                                    textColor: Colors.white,
                                    fontSize: 14.0,
                                    gravity: ToastGravity.TOP
                                );
                                Navigator.push(context, MaterialPageRoute(builder: (context) => HomeView(user: auth, settingsController: widget.settingsController)));
                              }).catchError((e) {
                                Fluttertoast.showToast(
                                    msg: "Failed automatic login, please try again!",
                                    backgroundColor: CustomColors.primary,
                                    textColor: Colors.white,
                                    fontSize: 14.0,
                                    gravity: ToastGravity.TOP
                                );
                                Navigator.pop(context);
                              });
                            }
                          }).catchError((e) {
                            Fluttertoast.showToast(
                                msg: "Failed to verify otp!",
                                backgroundColor: CustomColors.primary,
                                textColor: Colors.white,
                                fontSize: 14.0,
                                gravity: ToastGravity.TOP
                            );
                          });
                        },
                      ),

                      // Spacing
                      const SizedBox(height: 20.0),

                      Center(
                        child: RichText(text: TextSpan(
                            text: 'Resend OTP',
                            style: TextStyle(
                                color: CustomColors.primary,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {

                            }
                        )),
                      ),

                      const SizedBox(height: 40.0),
                    ],
                  )
              ),
            ],
          ),
          ),
        )
    );
  }
}