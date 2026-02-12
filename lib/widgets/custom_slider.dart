import 'package:flutter/material.dart';
class CustomSlider extends StatelessWidget {
  final double value;
  final Function(double) onChanged;

  const CustomSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 189,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff333244),
      ),
      child: Column(
        children: [
          Text(
            "Height",
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: value.toStringAsFixed(0),
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                TextSpan(
                  text: " cm",
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Slider(
            min: 100,
            max: 220,
            activeColor: Color(0xffE83067),
            inactiveColor: Colors.white,
            value: value,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
