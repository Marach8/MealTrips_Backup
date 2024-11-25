import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsElevatedButtonWidget extends StatelessWidget {
  final bool? showLoading;
  final String buttonTitle;
  final VoidCallback onPressed;
  final Color? buttonBgColor, loadingIndicatorColor,
  buttonFgColor;
  final Widget? child;

  const MealTripsElevatedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.showLoading,
    this.loadingIndicatorColor,
    this.child
  });

  @override
  Widget build(context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonBgColor,
        foregroundColor: buttonFgColor,
        fixedSize: Size(MealTripsHelperFunctions.getScreenWidth(context), 45.r)
      ),
      onPressed: onPressed,
      child: MealTripsTwoWidgetsScalingAnimatedSwitcher(
        condition: (showLoading ?? false),
        secondChild: MealTripsLoadingIndicatorWidget(
          color: loadingIndicatorColor ?? MealTripsColors.white
        ),
        firstChild: child ?? Text(buttonTitle),
      )
    );
  }
}
