import 'package:flutter/material.dart';
import 'package:menu/core/utils/Screen_Size.dart';

class CategoryContainer extends StatelessWidget {

  const CategoryContainer({super.key, required this.txt, required this.isselected, required this.onTap});
  final String txt;
  final bool isselected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(decoration: BoxDecoration(
        color: isselected?Colors.grey: Colors.orangeAccent,
        borderRadius: BorderRadius.circular(15),
      ),
        padding: EdgeInsets.symmetric(horizontal: 10,vertical: 15),
        child: Text(
          txt,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: ScreenSize.hight * 0.025,
          ), // TextStyle
        ),
      ),
    );
  }
}
