import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:officeplus/src/auth/auth_controller.dart';
import 'package:officeplus/src/auth/auth_token_view.dart';
import 'package:officeplus/src/components/custom_button.dart';
import 'package:officeplus/src/components/custom_text_field.dart';
import 'package:officeplus/src/settings/settings_controller.dart';
import 'package:officeplus/src/theme.dart';

import '../models/user.dart';

class AuthRegisterView extends StatelessWidget {
  AuthRegisterView({
    super.key,
    required this.authController,
    required this.settingsController
  });

  // Controllers
  final AuthController authController;
  final SettingsController settingsController;
  final phoneNumberController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();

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
                      'Sign Up',
                      style: TextStyle(
                          color: Colors.black,
                          fontSize: 32.0,
                          fontWeight: FontWeight.w600
                      ),
                    ),

                    // Spacing
                    const SizedBox(height: 10.0),

                    Text(
                      'Let us get your account setup!',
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
                        controller: fullNameController,
                        label: 'Full Name',
                        hint: 'Enter Full Name',
                        hideText: false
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

                    // Spacing
                    const SizedBox(height: 30.0),

                    CustomTextField(
                        controller: emailController,
                        label: 'Email',
                        hint: 'Enter Email Address',
                        hideText: false,
                    ),

                    // Spacing
                    const SizedBox(height: 30.0),

                    // Login Button
                    CustomButton(
                      text: 'Sign Up',
                      onTap: () {
                        Fluttertoast.showToast(
                            msg: "Create account, please wait..",
                            backgroundColor: Colors.black54,
                            textColor: Colors.white,
                            fontSize: 14.0,
                            gravity: ToastGravity.TOP
                        );

                        String name = fullNameController.text;
                        String email = emailController.text;
                        String phone = phoneNumberController.text;
                        String password = passwordController.text;

                        User user = User(
                          name: name,
                          email: email,
                          phone: phone,
                          password: password,
                          type: UserType.member
                        );

                        authController.register(user).then((account) {
                          account.password = user.password;

                          Navigator.push(context, MaterialPageRoute(builder: (context) => AuthTokenView(user: account, authController: authController, settingsController: settingsController)));
                          // authController.login(account.phone!, user.password!).then((auth) {
                          //   Fluttertoast.showToast(
                          //       msg: "Registered successfully, Logging in!",
                          //       backgroundColor: Colors.black54,
                          //       textColor: Colors.white,
                          //       fontSize: 14.0,
                          //       gravity: ToastGravity.TOP
                          //   );
                          //   Navigator.push(context, MaterialPageRoute(builder: (context) => HomeView(user: auth, settingsController: settingsController)));
                          // }).catchError((e) {
                          //   Fluttertoast.showToast(
                          //       msg: "Failed automatic login, please try again!",
                          //       backgroundColor: CustomColors.primary,
                          //       textColor: Colors.white,
                          //       fontSize: 14.0,
                          //       gravity: ToastGravity.TOP
                          //   );
                          //   Navigator.pop(context);
                          // });
                        }).catchError((e) {
                          Fluttertoast.showToast(
                              msg: "Failed to create account!",
                              backgroundColor: CustomColors.primary,
                              textColor: Colors.white,
                              fontSize: 14.0,
                              gravity: ToastGravity.TOP
                          );
                        });
                      },
                    ),

                    // Spacing
                    const SizedBox(height: 40.0),

                    // Forgot or Signup
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Already have an account?',
                          style: TextStyle(
                              color: Colors.grey.shade500,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0
                          ),
                        ),

                        RichText(text: TextSpan(
                          text: 'Sign In',
                          style: TextStyle(
                              color: CustomColors.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 14.0
                          ),
                          recognizer: TapGestureRecognizer()..onTap = () => Navigator.pop(context)
                        ))
                      ],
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