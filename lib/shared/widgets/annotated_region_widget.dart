import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/exports.dart';

class MealTripsAnnotatedRegionWidget extends StatelessWidget {
  final Widget child;

  const MealTripsAnnotatedRegionWidget({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: MealTripsColors.white,
        statusBarColor: MealTripsColors.white,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarIconBrightness: Brightness.dark
      ),
      child: child
    );
  }
}