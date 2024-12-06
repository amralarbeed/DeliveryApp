import 'package:flutter/material.dart';
import 'package:delivery_app/constants.dart';

class StoreDetails extends StatelessWidget {
  final String name;

  StoreDetails({
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: AppBarColor,
      ),
    );
  }
}
