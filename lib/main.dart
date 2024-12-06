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
        GetPage(name: "/home", page: () => const HomePage()),
      ],
    );
  }
}
