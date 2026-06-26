import 'package:delivery_app/view/screens/fashion_store.dart';
import 'package:flutter/material.dart';
import 'package:delivery_app/constants.dart';

class Stores extends StatelessWidget {
  final storeList = [
    {
      'name': 'Fashion Store',
      'image': 'assets/images/stores/store1.png',
    },
    {
      'name': 'Book Store',
      'image': 'assets/images/stores/store2.png',
    },
    {
      'name': 'Furniture Store',
      'image': 'assets/images/stores/store3.png',
    },
    {
      'name': 'Perfume Store',
      'image': 'assets/images/stores/store4.png',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: storeList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.70),
        itemBuilder: (BuildContext context, int index) {
          return RecentSingleStore(
            store_name: storeList[index]['name'],
            store_image: storeList[index]['image'],
          );
        });
  }
}

class RecentSingleStore extends StatefulWidget {
  final store_name;
  final store_image;

  RecentSingleStore({
    this.store_name,
    this.store_image,
  });
  @override
  _RecentSingleStoreState createState() => _RecentSingleStoreState();
}

class _RecentSingleStoreState extends State<RecentSingleStore> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => FashionStore(
              name: widget.store_name,
            ),
          ),
        );
      },
      child: Column(
        children: [
          Container(
            height: 180,
            width: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: kPrimaryColor,
            ),
            child: Image.asset(widget.store_image),
          ),
          ListTile(
            title: Text(widget.store_name),
          ),
        ],
      ),
    );
  }
}
