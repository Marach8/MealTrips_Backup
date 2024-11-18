import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOutlinedButtonWidget extends StatelessWidget {
  final String buttonTitle;
  final Widget? child;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor, borderColor;
  final EdgeInsetsGeometry? padding, margin;
  final bool? showLoading;

  const MealTripsOutlinedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.child,
    this.padding,
    this.borderColor,
    this.margin,
    this.showLoading
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: buttonBgColor,
        foregroundColor: buttonFgColor,
        fixedSize: Size(MealTripsHelperFunctions.getScreenWidth(context), 40.dg)
      ),
      onPressed: onPressed,
      child: MealTripsTwoWidgetsScalingAnimatedSwitcher(
        condition: (showLoading ?? false),
        secondChild: MealTripsLoadingIndicatorWidget(color: MealTripsColors.darkGreenBgColor),
        firstChild: child ?? Text(
          buttonTitle,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: MealTripsColors.textDark
          ),
        ),
      )
    );
  }
}