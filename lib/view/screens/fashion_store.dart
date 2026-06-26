import 'package:delivery_app/view/widgets/fashionwidget.dart';
import 'package:delivery_app/view/widgets/search_section.dart';
import 'package:flutter/material.dart';
import 'package:delivery_app/constants.dart';

class FashionStore extends StatelessWidget {
  final String name;

  FashionStore({
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(name),
          backgroundColor: AppBarColor,
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ListView(
              children: [
                const SearchBAr(),
                const SizedBox(
                  height: 20,
                ),
                SizedBox(
                  height: 650,
                  child: FashionWidget(),
                ),
              ],
            ),
          ),
        ));
  }
}
