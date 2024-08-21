import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/helpers/helper_functions/helper_functions.dart';


class MealTripsElevatedButtonWidget extends StatelessWidget {
  final String buttonTitle;
  final Widget? child;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding, margin;

  const MealTripsElevatedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.emptyString,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.child,
    this.padding,
    this.margin
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 15),
      height: 52.h,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonBgColor,
          foregroundColor: buttonFgColor
        ),
        onPressed: onPressed,
        child: child ?? Text(buttonTitle),
      ),
    );
  }
}