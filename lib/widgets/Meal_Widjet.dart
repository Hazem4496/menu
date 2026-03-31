import 'package:flutter/material.dart';
import 'package:menu/core/utils/Screen_Size.dart';

class MealWidjet extends StatelessWidget {
  const MealWidjet({super.key, required this.imagepath, required this.name, required this.price, required this.weight});
  final String imagepath;
  final String name;
  final String weight;
  final String price;


  @override
  Widget build(BuildContext context) {
    return
      Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: DecorationImage(
            image: AssetImage(imagepath),
            fit: BoxFit.fill,
          ),
        ),
        height: ScreenSize.hight * 0.22,
        width: ScreenSize.width * 0.47,
        child: Container(
          margin: EdgeInsets.only(top: ScreenSize.hight * 0.10),
          color: Colors.black.withOpacity(0.5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                name,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenSize.hight * 0.025,
                  fontWeight: FontWeight.w700,
                ),
              ),Text(
                weight,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenSize.hight * 0.02,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10,vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(10),
                ),
                child:Text(
                  price,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: ScreenSize.hight * 0.02,
                    fontWeight: FontWeight.w400,
                  ),
                ) ,
              )
            ],
          ),
        ),
      );
  }
}
