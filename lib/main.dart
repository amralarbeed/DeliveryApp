import 'package:delivery_app/view/screens/join.dart';
import 'package:delivery_app/view/screens/login.dart';
import 'package:delivery_app/view/screens/onboarding.dart';
import 'package:delivery_app/view/screens/onboarding2.dart';
import 'package:delivery_app/view/screens/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:delivery_app/view/screens/home_page.dart';
import 'package:delivery_app/view/screens/splash.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Splash Screen Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: const Splash(),
      getPages: [
        GetPage(name: "/boarding1", page: () => const Onboarding()),
        GetPage(name: "/boarding2", page: () => const Onboarding2()),
        GetPage(name: "/join", page: () => const Join()),
        GetPage(name: "/signin", page: () => Login()),
        GetPage(name: "/signup", page: () => Register()),
        GetPage(name: "/home", page: () => const HomePage()),
      ],
    );
  }
}
