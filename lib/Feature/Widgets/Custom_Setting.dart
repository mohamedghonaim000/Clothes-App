import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:flutter/material.dart';
class CustomSetting extends StatelessWidget {
  const CustomSetting({super.key , required this.content , required this.iccon});
  final String content;
  final Widget iccon;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          iccon,
          SizedBox(width: 16,),
          Text(content , style: TextStyle(fontSize: 16 , fontWeight: FontWeight.w400),),
          Spacer(),
          Icon(Icons.arrow_forward_ios , color: Mycolor.secondry,)
        ],
      ),
    );
  }
}
