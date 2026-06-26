import 'package:delivery_app/view/widgets/productfashion.dart';
import 'package:flutter/material.dart';
import 'package:delivery_app/constants.dart';

class FashionWidget extends StatelessWidget {
  final productList = [
    {
      'name': 'Hoodie Jacket',
      'image': 'assets/images/hoodie_jacket.png',
      'price': 40,
      'description':
          'Winter jacket for Men , Warm , Comfortable and Breathable to wear.',
    },
    {
      'name': 'Fur Coat',
      'image': 'assets/images/fur_coat_jacket.png',
      'price': 45,
      'description':
          'Winter jacket for Ladies , Warm , Stylish material and can add a touch of luxury to any outfit.',
    },
    {
      'name': 'Adidas Shoes',
      'image': 'assets/images/adidas_shoes.png',
      'price': 50,
      'description':
          'Athletic Shoes , Comfortable and Elegant material that can be used on several occasions.',
    },
    {
      'name': 'Hand Bag',
      'image': 'assets/images/hand_bag.png',
      'price': 30,
      'description':
          'Luxury Hand Bag , High-quality leather with unique designs.',
    },
    {
      'name': 'Blue Shirt',
      'image': 'assets/images/blue_shirt.png',
      'price': 30,
      'description': 'Casual Shirt , Comfortable , Made by cotton.',
    },
  ];
  @override
  Widget build(BuildContext context) {
    return GridView.builder(
        itemCount: productList.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.70),
        itemBuilder: (BuildContext context, int index) {
          return FashionSingleWidget(
            recent_single_prod_description: productList[index]['description'],
            recent_single_prod_name: productList[index]['name'],
            recent_single_prod_image: productList[index]['image'],
            recent_single_prod_price: productList[index]['price'],
          );
        });
  }
}

class FashionSingleWidget extends StatefulWidget {
  final recent_single_prod_name;
  final recent_single_prod_image;
  final recent_single_prod_price;
  final recent_single_prod_description;

  FashionSingleWidget({
    this.recent_single_prod_name,
    this.recent_single_prod_image,
    this.recent_single_prod_price,
    this.recent_single_prod_description,
  });

  @override
  _RecentSingleProductState createState() => _RecentSingleProductState();
}

class _RecentSingleProductState extends State<FashionSingleWidget> {
  bool isLike = false;
  final Color inactiveColor = Colors.black38;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProductFashion(
              name: widget.recent_single_prod_name,
              image: widget.recent_single_prod_image,
              price: widget.recent_single_prod_price,
              description: widget.recent_single_prod_description,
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
            child: Image.asset(widget.recent_single_prod_image),
          ),
          ListTile(
            title: Text(widget.recent_single_prod_name),
            subtitle: Text('\$${widget.recent_single_prod_price}'),
            trailing: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: kPrimaryColor,
                borderRadius: BorderRadius.circular(30),
              ),
              child: IconButton(
                icon: Icon(
                  isLike ? Icons.favorite : Icons.favorite_border_outlined,
                  color: isLike ? Colors.red : inactiveColor,
                  size: 15,
                ),
                onPressed: () {
                  setState(
                    () {
                      isLike = !isLike;
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
