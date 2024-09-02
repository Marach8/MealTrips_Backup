import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOutlinedButtonWidget extends StatelessWidget {
  final String buttonTitle;
  final Widget? child;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor, borderColor;
  final EdgeInsetsGeometry? padding;

  const MealTripsOutlinedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.child,
    this.padding,
    this.borderColor
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      radius: 6,
      border: Border.all(color: borderColor ?? MealTripsColors.white),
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