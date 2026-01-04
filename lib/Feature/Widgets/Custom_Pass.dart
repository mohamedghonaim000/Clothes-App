import 'package:clothes/Core/Resources/App_Field.dart';
import 'package:flutter/material.dart';
class CustomPass extends StatefulWidget {
  const CustomPass({super.key , required this.hintText , this.controller });
  final String hintText;
  final TextEditingController? controller;

  @override
  State<CustomPass> createState() => _CustomPassState();
}

class _CustomPassState extends State<CustomPass> {
  bool isHidden = true;
  @override
  Widget build(BuildContext context) {
    return AppField(
      obsecureText: isHidden,
      controller: widget.controller,
      hintText: widget.hintText,
      endIcon: InkWell(
          onTap: (){
            setState(() {
              isHidden =! isHidden;
            });
          },
          child: isHidden?
          Icon(Icons.visibility_off):Icon(Icons.visibility)),

    );
  }
}
