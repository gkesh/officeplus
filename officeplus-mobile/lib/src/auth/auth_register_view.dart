import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:officeplus/src/components/custom_button.dart';
import 'package:officeplus/src/components/custom_text_field.dart';
import 'package:officeplus/src/custom_colors.dart';

class AuthRegisterView extends StatelessWidget {
  AuthRegisterView({
    super.key
  });

  // Controllers
  final phoneNumberController = TextEditingController();
  final passwordController = TextEditingController();
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();

  void signUp() {}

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

                    // Password Field
                    CustomTextField(
                        controller: emailController,
                        label: 'Email',
                        hint: 'Enter Email Address',
                        hideText: true
                    ),

                    // Spacing
                    const SizedBox(height: 30.0),

                    // Login Button
                    CustomButton(
                      text: 'Sign Un',
                      onTap: signUp,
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