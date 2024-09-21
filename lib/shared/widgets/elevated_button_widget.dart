import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsElevatedButtonWidget extends StatelessWidget {
  final bool? showLoading;
  final String buttonTitle;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding, margin;
  final double? height;
  final Widget? child;

  const MealTripsElevatedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.showLoading,
    this.padding,
    this.margin,
    this.height,
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: buttonBgColor,
        foregroundColor: buttonFgColor,
        fixedSize: Size(MealTripsHelperFunctions.getScreenWidth(context), 50)
      ),
      onPressed: onPressed,
      child: showLoading ?? false 
        ? const MealTripsLoadingIndicatorWidget() 
        : child ?? Text(buttonTitle),
    );
  }
}
