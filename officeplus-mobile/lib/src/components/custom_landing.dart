import 'package:flutter/material.dart';
import 'package:officeplus/src/theme.dart';

class CustomLanding extends StatelessWidget {
  const CustomLanding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                margin: const EdgeInsets.all(20.0),
                width: MediaQuery.sizeOf(context).width * 0.25,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage('assets/images/logo.png'),
                        fit: BoxFit.contain
                    )
                ),
              ),

              const SizedBox(height: 80.0),

              CircularProgressIndicator(
                color: CustomColors.primary
              )
            ],
          ),
        ),
      ),
    );
  }

}