import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utils/constants/strings/other_strings.dart';
import '../utils/helpers/helper_functions/helper_functions.dart';

class MealTripsOutlinedButtonWidget extends StatelessWidget {
  final String buttonTitle;
  final Widget? child;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding;

  const MealTripsOutlinedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.emptyString,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.child,
    this.padding
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 15),
      height: 52.h,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: buttonBgColor,
          foregroundColor: buttonFgColor
        ),
        onPressed: onPressed,
        child: child ?? Text(buttonTitle),
      ),
    );
  }
}