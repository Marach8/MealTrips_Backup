import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MealTripsBackArrowWidget extends StatelessWidget {
  final Color? color;
  const MealTripsBackArrowWidget({
    super.key,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () => context.pop(),
        child: Icon(Icons.keyboard_backspace_sharp, color: color),
      ),
    );
  }
}