import 'package:flutter/material.dart';
class GenderBox extends StatelessWidget {
  final String title;
   final IconData icon;
   final Function()?onTap;
  final Color? color;
  const GenderBox({super.key,required this.title,required this.icon,
    required this.onTap,required this.color});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:InkWell(
        onTap:onTap,
      child:Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color:color,
        ),
        child:Column(
          children:[
            Icon(icon,size: 100,),
            Text(title),
          ],
        ),
      ),
      )
    );
  }


}

