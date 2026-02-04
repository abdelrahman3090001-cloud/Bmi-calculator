import 'package:flutter/material.dart';
class GenderBox extends StatelessWidget {
  final String title;
   final IconData icon;
  const GenderBox({super.key,required this.title,required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
            color: Color(0xff333244),
            borderRadius: BorderRadius.circular(12)
        ),
        child:Column(
          children:[
            Icon(icon,size: 100,),
            Text(title),
          ],
        ),
      ),
    );
  }


}

