import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_register_view.dart';
import 'package:officeplus/src/components/custom_button.dart';
import 'package:officeplus/src/components/custom_text_field.dart';
import 'package:officeplus/src/home/home_view.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/theme.dart';

class AuthLoginView extends StatelessWidget {
  AuthLoginView({
    super.key,
    required this.authController,
    required this.settingsController
  });

  static const routeName = '/login';

  // Controllers
  final AuthController authController;
  final SettingsController settingsController;
  final phoneNumberController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Spacing
              const SizedBox(height: 50.0),

              // Logo
              Container(
                margin: const EdgeInsets.all(20.0),
                constraints: const BoxConstraints.expand(height: 80.0),
                width: MediaQuery.sizeOf(context).width * 0.4,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/images/logo.png'),
                        fit: BoxFit.contain
                    )
                ),
              ),

              // Header Text
              Container(
                  alignment: Alignment.topLeft,
                  margin: const EdgeInsets.all(60.0),
                  width: MediaQuery.sizeOf(context).width,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Sign In',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 32.0,
                            fontWeight: FontWeight.w600
                        ),
                      ),

                      // Spacing
                      const SizedBox(height: 10.0),

                      Text(
                        'Hi there! Nice to see you again.',
                        style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 18.0,
                            fontWeight: FontWeight.w500
                        ),
                      ),

                      // Spacing
                      const SizedBox(height: 30.0),

                      // Phone Number Field
                      CustomTextField(
                          controller: phoneNumberController,
                          label: 'Phone Number',
                          hint: 'Enter Phone Number',
                          hideText: false
                      ),

                      // Spacing
                      const SizedBox(height: 30.0),

                      // Password Field
                      CustomTextField(
                          controller: passwordController,
                          label: 'Password',
                          hint: 'Password',
                          hideText: true
                      ),

                      // Login Button
                      CustomButton(
                        text: 'Sign In',
                        onTap: () {
                          Fluttertoast.showToast(
                              msg: "Attempting login, please wait..",
                              backgroundColor: Colors.black54,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              gravity: ToastGravity.TOP
                          );

                          String phone = phoneNumberController.text;
                          String password = passwordController.text;

                          if (phone != "" && password != "") {
                            authController.login(phone, password).then((user) {
                              Navigator.push(context, MaterialPageRoute(builder: (context) => HomeView(user: user, settingsController: settingsController)));
                            }).catchError((e) {
                              Fluttertoast.showToast(
                                  msg: "Failed to login user!",
                                  backgroundColor: CustomColors.primary,
                                  textColor: Colors.white,
                                  fontSize: 14.0,
                                  gravity: ToastGravity.TOP
                              );
                            });
                          } else {
                            Fluttertoast.showToast(
                                msg: "Username/Password cannot be empty!",
                                backgroundColor: CustomColors.primary,
                                textColor: Colors.white,
                                fontSize: 14.0,
                                gravity: ToastGravity.TOP
                            );
                          }
                        },
                      ),

                      // Spacing
                      const SizedBox(height: 40.0),

                      // Forgot or Signup
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Forgot Password?',
                            style: TextStyle(
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0
                            ),
                          ),

                          RichText(text: TextSpan(
                              text: 'Sign Up',
                              style: TextStyle(
                                  color: CustomColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.0
                              ),
                              recognizer: TapGestureRecognizer()..onTap = () => Navigator.push(context, MaterialPageRoute(builder: (context) => AuthRegisterView(authController: authController, settingsController: settingsController,)))
                          ))
                        ],
                      )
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