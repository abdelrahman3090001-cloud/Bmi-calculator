import 'dart:math';

import 'package:bmi/screens/result_screen.dart';
import 'package:bmi/widgets/custom_app_bar.dart';
import 'package:bmi/widgets/custom_slider.dart';
import 'package:bmi/widgets/gender_box.dart';
import 'package:bmi/widgets/info_container.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale=false;
  bool isFemale=true;
  int height=100;
  int weight=30;
  int age=20;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      body:SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            //gender row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GenderBox(title: 'Male', icon: Icons.male,
                  color:isMale?Colors.red :Color(0xff24263B),
                  onTap:(){
                  setState(() {
                    isMale=true;
                    isFemale=false;
                  });
                print("Male on tap");
                  },
                ),
                SizedBox(width: 10),
                GenderBox(title: 'Female', icon: Icons.female,
                color:isFemale?Colors.red:Color(0xff24263B),
                onTap: (){
                  setState(() {
                    isMale=false;
                    isFemale=true;
                  });
                  print("Female on tap");
                },),
              ],
            ),
            SizedBox(height: 25),
            // hright container
           CustomSlider(
             value: height.toDouble(),
             onChanged: (value) {
               setState(() {
                 height = value.toInt();
               });
             },
           ),
            SizedBox(height: 29),
            //age row
            Row(
              children: [
                InfoContainer(title: "Weight", number: weight,
                increaseOnTap:(){
                  setState(() {
                   weight++;
                  });
                },
                  decreaseOnTap:(){
                  if (weight>30) {
                    setState(() {
                      weight--;
                    });
                  }
                  },
                ),
                SizedBox(width:9 ),
                InfoContainer(title: "Age", number: age,
                increaseOnTap: (){
                  setState(() {
                    age++;
                  });
                },
                  decreaseOnTap: () {
                    if (age > 20) {
                      setState(() {
                        age--;
                      });
                    }
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar:InkWell(
        onTap:(){
          Navigator.push(context, MaterialPageRoute(builder: (context)=>ResultScreen(
            bmiValue:weight/pow((height/100),2),
          )));
        },
        child:Container(
        height: 100,
        alignment: Alignment.center,
          color: Color(0xffE83D67),
        child: Text("Calculate",style: TextStyle(
          color: Colors.white,
          fontSize: 32,
          fontWeight: FontWeight.w600
        ),),
      )
      ) ,
    );
  }
}
