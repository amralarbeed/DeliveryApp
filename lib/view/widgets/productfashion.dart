import 'package:flutter/material.dart';
import 'package:delivery_app/constants.dart';

class ProductFashion extends StatelessWidget {
  final String name;
  final String image;
  final int price;
  final String description;

  ProductFashion({
    required this.name,
    required this.image,
    required this.price,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        backgroundColor: kPrimaryColor,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(image),
              ),
              const SizedBox(
                height: 16,
              ),
              Text(
                name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(
                height: 8.0,
              ),
              Text(
                '\$$price',
                style: const TextStyle(
                  fontSize: 20.0,
                  color: kTextColor,
                ),
              ),
              const SizedBox(
                height: 16.0,
              ),
              Text(description),
            ],
          ),
        ),
      ),
    );
  }
}
