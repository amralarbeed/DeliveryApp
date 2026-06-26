import 'package:delivery_app/view/widgets/boardingwidget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: <Widget>[
          const BoardingWidget(
            imagePath: 'assets/images/onboarding1.jpg',
            titleText: 'Welcome To Our App',
            subtitleText:
                'Browse new products, and we bring your favorite to your doorstep',
            nextRoute: '/boarding2',
            buttontext: 'Continue',
          ),
          Positioned(
            top: 20,
            right: 4,
            child: TextButton(
              style: TextButton.styleFrom(
                foregroundColor: Colors.black87,
                padding: const EdgeInsets.symmetric(
                    horizontal: 30.0, vertical: 15.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              onPressed: () {
                Get.offNamed('/join');
              },
              child: const Text('Skip'),
            ),
          )
        ],
      ),
    );
  }
}
