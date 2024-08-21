import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:pinput/pinput.dart';
import '../../../../shared/utils/constants/colors.dart';
import '../../../../shared/utils/constants/fontweights.dart';

class MealTripsOTPFieldsWidget extends StatelessWidget {
  const MealTripsOTPFieldsWidget({
    super.key,
    this.validator,
    this.errorText
  });

  final String? Function(String?)? validator;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    return Pinput(
      separatorBuilder: (_) => Gap(22.w),
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      animationDuration: const Duration(milliseconds: 200),
      pinAnimationType: PinAnimationType.slide,
      validator: validator,
      errorText: errorText,
      errorTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: MealTripsFontWeights.bold
      ),
      defaultPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5).r,
          color: MealTripsColors.dimWhite.withOpacity(0.3),
        ),
        height: 54.h,
        width: 70.w
      ),
      focusedPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5).r,
          color: MealTripsColors.dimWhite.withOpacity(0.3),
          border: Border.all(color: MealTripsColors.dimWhite)
        ),
        height: 54.h,
        width: 70.w
      ),
      errorPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(5).r,
          color: MealTripsColors.materialBannerFailureBgColor,
          border: Border.all(color: MealTripsColors.redColor)
        ),
        height: 54.h,
        width: 70.w
      ),
    );
  }
}