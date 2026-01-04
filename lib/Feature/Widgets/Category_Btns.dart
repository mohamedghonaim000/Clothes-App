import 'package:clothes/Core/Resources/MyColor.dart';
import 'package:flutter/material.dart';

class CategoryBtns extends StatefulWidget {
  const CategoryBtns({super.key , required this.CategoryList});
  final List<String> CategoryList;

  @override
  State<CategoryBtns> createState() => _CategoriesTabsState();
}

class _CategoriesTabsState extends State<CategoryBtns> {
  int selectedIndex = 0;



  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: widget.CategoryList.length,
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemBuilder: (context, index) {
          return ChoiceChip(
            label: Text(widget.CategoryList[index]),
            selected: selectedIndex == index,
            onSelected: (value) {
              setState(() {
                selectedIndex = index;
              });
            },
            selectedColor: Mycolor.primaryColor,
            backgroundColor: Colors.white,
            labelStyle: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: selectedIndex == index ? Colors.white : Colors.black,
            ),
            showCheckmark: false,
            shape: StadiumBorder(
              side: BorderSide(
                color: selectedIndex == index
                    ? Mycolor.primaryColor
                    : Mycolor.secondry,
              ),
            ),
          );
        },
      ),
    );
  }
}
