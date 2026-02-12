import 'package:bmi/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
class ResultScreen extends StatelessWidget {
  final double bmiValue;
  const ResultScreen({super.key,required this.bmiValue,});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
       body:Padding(
         padding: const EdgeInsets.all(16.0),
         child: Column(
           children: [
             Text("Your Result",style: TextStyle(
               color: Colors.white,
               fontSize: 40,
               fontWeight: FontWeight.w700,
             ),),
             SizedBox(height: 20,),
             Container(
               width:double.infinity,
               padding: EdgeInsets.symmetric(vertical: 60),
               decoration: BoxDecoration(
                 borderRadius:BorderRadius.circular(12),
                 color: Color(0xff333244),
               ),
               child:Column(
                 spacing: 20,
                 children: [
                   Text(bmiStatus(),style: TextStyle(
                     fontSize: 20,
                     fontWeight: FontWeight.w700,
                     color: Colors.green,
                   ),),
                   Text(bmiValue.toStringAsFixed(2),style: TextStyle(
                     fontSize: 64,
                     fontWeight: FontWeight.w700,
                     color: Colors.white
                   ),),
                   Text(bmiDescription(),style: TextStyle(
                     color: Colors.white,
                   ),
                     textAlign:TextAlign.center,
                   ),
                 ],
               ) ,
             ),
           ],
         ),
       ),
    );
  }

  String bmiStatus(){
    if(bmiValue<=18.4){
      return"UnderWeight";
    }else if(bmiValue>=18.5&&bmiValue<=24.9){
      return"normal";
    }else if(bmiValue>=25&&bmiValue<=39.9){
      return"OverWeight";
    }else{
      return"Obese";
    }
  }
  String bmiDescription(){
    if (bmiValue <= 18.4) {
      return "Your BMI indicates that you are underweight. You may need to increase your calorie intake.";
    } else if (bmiValue <= 18.4&&bmiValue<= 24.9) {
      return "You have a normal body weight. Keep up the good balance between diet and exercise.";
    } else if (bmiValue<= 24.9&&bmiValue <= 39.9) {
      return "Your BMI shows that you are overweight. Consider improving your eating habits and exercising.";
    } else {
      return "Your BMI falls in the obese range. It's recommended to follow a structured diet and exercise plan.";
    }  }
}
