import 'package:counter/core/theme/theme.dart';
import 'package:flutter/material.dart';

class CounterCircle extends StatelessWidget {
  final int counter;
  final double width;
  final double height;
  const CounterCircle(
    {
      super.key,
      required this.counter,
      required this.width,
      required this.height
    }
  );

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25.0),
      child: Material(
        elevation: 4,
        child: Container(
          height: height * 0.25,
          width: width * 0.65,
          decoration: BoxDecoration(
            color: AppTheme.whiteColor,
            borderRadius: BorderRadius.circular(25.0),
          ),

          child: Center(
            child: Text(
              "$counter",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
                fontSize: width * 0.2
              ),
            ),
          ),
        ),
      ),
    );
  }
}