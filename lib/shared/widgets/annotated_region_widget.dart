import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/exports.dart';

class MealTripsAnnotatedRegionWidget extends StatelessWidget {
  final Widget child;
  final Brightness? brightness;
  final Color? bgColor;

  const MealTripsAnnotatedRegionWidget({
    super.key,
    required this.child,
    this.bgColor,
    this.brightness
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: bgColor ?? MealTripsColors.white,
        statusBarColor: bgColor ?? MealTripsColors.white,
        statusBarIconBrightness: brightness ?? Brightness.dark,
        systemNavigationBarIconBrightness: brightness ?? Brightness.dark
      ),
      child: child
    );
  }
}