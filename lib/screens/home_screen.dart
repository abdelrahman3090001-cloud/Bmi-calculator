import 'package:bmi/widgets/custom_app_bar.dart';
import 'package:bmi/widgets/gender_box.dart';
import 'package:flutter/material.dart';
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:CustomAppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
        children: [
          //gender row
          Row(
            children:[
              GenderBox(title:'Male',icon: Icons.male,),
              SizedBox(width:10,),
              GenderBox(title: 'Female',icon: Icons.female,)
            ],
          ),
          SizedBox(height: 25,),
          // hright container
          Container(
            width: double.infinity,
            height: 189,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color:Color(0xff333244)
            ),
            child: Column(
              children: [
                Text("Height",style: TextStyle(
                  fontSize: 20,
                  color: Colors.white
                ),),
                Text.rich(TextSpan(
                  children: [
                    TextSpan(
                      text: "150",
                          style:TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          )
                    ),
                     TextSpan(
                       text: "cm",
                         style:TextStyle(
                           fontSize: 15,
                           fontWeight:FontWeight.w500,
                           color:Colors.white
                     )
                     )
                  ]
                )),
                Slider(
                  min: 0,
                  max: 300,
                  activeColor:Color(0xffE83067)
                  ,value:150,onChanged:(value) {
                  print(value);
                  },inactiveColor:Colors.white,)
              ],
            ),
          ),
          SizedBox(height: 29,),
          //age row
          Row(
            children: [
              Expanded(
             child: Container(
                padding: EdgeInsets.only(top:15,bottom:21),
                width: 155,
                decoration:BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Color(0xff333244)
                ),
                child: Column(
                  children:[
                    Text("weight",style: TextStyle(
                        fontSize: 20,
                        color: Colors.white
                    ),),
                    SizedBox(height: 5,),
                    Text("20",style: TextStyle(
                        fontSize:40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),),
                    SizedBox(height: 21,),
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                      children:[
                        FloatingActionButton.small(onPressed:(){},
                          backgroundColor: Color(0xff8B8C9E),
                         shape: RoundedRectangleBorder(
                          borderRadius:BorderRadius.circular(100)
                        ),
                          child: Icon(Icons.remove,color:Colors.white
                        ),
                        ),
                        FloatingActionButton.small(onPressed:(){},
                          backgroundColor: Color(0xff8B8C9E),
                          shape: RoundedRectangleBorder(
                              borderRadius:BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.add,color:Colors.white
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),
              ),
              SizedBox(width: 9,),
              Expanded(
              child:Container(

                padding: EdgeInsets.only(top:15,bottom:21),
                width: 155,
                decoration:BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Color(0xff333244)
                ),
                child: Column (
                  children:[
                    Text("Age",style: TextStyle(
                        fontSize: 20,
                        color: Colors.white
                    ),),
                    SizedBox(height: 5,),
                    Text("20",style: TextStyle(
                        fontSize:40,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),),
                    SizedBox(height: 21,),
                    Row(
                      mainAxisAlignment:MainAxisAlignment.spaceAround,
                      children:[
                        FloatingActionButton.small(onPressed:(){},
                          backgroundColor: Color(0xff8B8C9E),
                          shape: RoundedRectangleBorder(
                              borderRadius:BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.remove,color:Colors.white
                          ),
                        ),
                        FloatingActionButton.small(onPressed:(){},
                          backgroundColor: Color(0xff8B8C9E),
                          shape: RoundedRectangleBorder(
                              borderRadius:BorderRadius.circular(100)
                          ),
                          child: Icon(Icons.add,color:Colors.white
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              )
              ),

            ],
          ),
        ],
        ),
      ),
    );
  }
}