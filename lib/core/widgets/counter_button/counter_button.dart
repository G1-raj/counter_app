import 'package:counter/core/theme/theme.dart';
import 'package:flutter/material.dart';

class CounterButton extends StatelessWidget {
  final double width;
  final double height;
  final Color backgroundColor;
  final IconData icon;
  final VoidCallback? onPress;
  const CounterButton(
    {
      super.key,
      required this.width,
      required this.height,
      required this.backgroundColor,
      required this.icon,
      this.onPress
    }
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height * 0.06,
      width: width * 0.25,
      child: ElevatedButton(
        onPressed: onPress, 
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor
        ),
        child: Icon(
          icon,
          color: AppTheme.whiteColor,
          size: 25,
        )
      ),
    );
  }
}

