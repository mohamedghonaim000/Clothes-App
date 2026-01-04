import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:flutter/material.dart';
class ProductItem extends StatelessWidget {
  final String image;
  final String name;
  final double price;

  const ProductItem({super.key, required this.image, required this.name, required this.price});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Image.network(image , width: 161 , height: 150,),
        Text(name,  maxLines: 1 , overflow: TextOverflow.ellipsis , style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        Text("$price",style: TextStyle(color: Mycolor.secondry)),
        SizedBox(height: 12,)
      ],
    );
  }
}
