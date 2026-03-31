import 'package:flutter/material.dart';
import 'package:menu/models/menu_model.dart';
import 'package:menu/widgets/Meal_Widjet.dart';

import '../core/utils/Screen_Size.dart';
import '../widgets/Category_Container.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  static const String routename = 'Homescreen';

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  TextEditingController textEditingController=.new();
  List<String> Category = ['Pizza', 'Burger', 'Shawerma','grilled', 'Pasta', 'Soup'];
  List<List<MenuModel>> meals=[pizzaList,burgerList,shawermaList,grilledList,pastaList,soupList,];
  int selectedindex=0;
  String selectedCategory = 'Pizza';
  String name="menu";


  @override
  Widget build(BuildContext context) {
    ScreenSize.init(context);
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            "assets/bg.jpg",
            height: ScreenSize.hight * 0.5,
            width: ScreenSize.width,
            fit: BoxFit.fill,
          ),
          Container(
            margin: EdgeInsets.only(top: ScreenSize.hight * 0.40),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(ScreenSize.hight * 0.05),
              ),
            ),
            child: Column(
              children: [
                SizedBox(height: ScreenSize.hight*0.03,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: ScreenSize.hight * 0.035,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        showDialog(context: context, builder: (context)=>
                        AlertDialog(title:
                        Text(
                          "change name",
                          style: TextStyle(
                            color: Colors.orange,
                            fontSize: ScreenSize.hight * 0.03,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                          content :TextField(
                              controller: textEditingController,
                          ),
                          actions: [
                            ElevatedButton(onPressed: (){
                              setState(() {

                                name= textEditingController.text;
                              });
                              Navigator.pop(context);
                            },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.orange
                              ),
                              child: Text(
                              "edit",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: ScreenSize.hight * 0.035,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            ),ElevatedButton(onPressed: (){
                              setState(() {

                              });
                              Navigator.pop(context);
                            },
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange
                              ),
                              child: Text(
                                "cancel",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: ScreenSize.hight * 0.035,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),

                            )
                          ]
                          ,)
                        );
                      },
                      icon: Icon(
                        Icons.edit,
                        size: ScreenSize.hight * 0.035,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: ScreenSize.hight*0.01,),
                SizedBox(
                  width: ScreenSize.width,
                  height: ScreenSize.hight * 0.07,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) => CategoryContainer(
                      onTap: () {
                        selectedindex=index;
                        selectedCategory = Category[index];
                        setState(() {});
                      },
                      txt: Category[index],
                      isselected: Category[index] == selectedCategory,
                    ),
                    separatorBuilder: (context, index) =>
                        SizedBox(width: ScreenSize.width * 0.03),
                    itemCount: Category.length,
                  ),
                ),
                SizedBox(height: ScreenSize.hight*0.01,),
                Expanded(

                  child: GridView.builder(
                  padding: EdgeInsets.symmetric(
                    vertical: ScreenSize.hight*0.01,
                    horizontal: ScreenSize.width*0.008
                  ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisSpacing: ScreenSize.width*0.005,
                      mainAxisSpacing: ScreenSize.hight*0.005,
                      crossAxisCount: 2,
                    ),

                    itemBuilder: (context, index) => MealWidjet(
                      imagepath: meals[selectedindex][index].img,
                      name: meals[selectedindex][index].name,
                      price: meals[selectedindex][index].price,
                      weight: meals[selectedindex][index].weight,
                    ),
                    itemCount: pizzaList.length,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: ScreenSize.hight*0.33,
            child: CircleAvatar(radius: ScreenSize.hight*0.05,
            backgroundImage: AssetImage("assets/logo.png"),
            ),
          )
        ],
      ),
    );
  }
}
