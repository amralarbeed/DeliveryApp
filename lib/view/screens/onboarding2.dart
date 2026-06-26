import 'package:delivery_app/view/widgets/boardingwidget.dart';
import 'package:flutter/material.dart';

class Onboarding2 extends StatelessWidget {
  const Onboarding2({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BoardingWidget(
        imagePath: 'assets/images/new_year2.jpg',
        titleText: 'Welcome',
        subtitleText: 'Discover what you want easily',
        nextRoute: '/join',
        buttontext: 'Skip',
      ),
    );
  }
}
