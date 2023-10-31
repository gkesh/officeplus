import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class CustomCircleProgress extends StatelessWidget {
  final double radius;
  final double lineWidth;
  final double percent;
  final Color progressColor;
  final Color backgroundColor;
  final double centerFontSize;
  final String text;

  const CustomCircleProgress({
   super.key,
   required this.percent,
   required this.text,
   required this.progressColor,
   this.backgroundColor = Colors.blueGrey,
   this.radius = 35.0,
   this.lineWidth = 10.0,
   this.centerFontSize = 24.0
  });

  @override
  Widget build(BuildContext context) {
    return CircularPercentIndicator(
      radius: radius,
      lineWidth: lineWidth,
      percent: percent,
      progressColor: progressColor,
      backgroundColor: backgroundColor.withOpacity(0.25),
      circularStrokeCap: CircularStrokeCap.round,
      center: Text(
        text,
        style: TextStyle(
            fontSize: centerFontSize,
            fontWeight: FontWeight.w900
        ),
      ),
    );
  }

}