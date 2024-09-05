import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsElevatedButtonWidget extends StatelessWidget {
  final bool? showLoading;
  final String buttonTitle;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding, margin;
  final double? height;

  const MealTripsElevatedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.showLoading,
    this.padding,
    this.margin,
    this.height
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      margin: margin,
      padding: padding ?? const EdgeInsets.symmetric(horizontal: 15),
      height: height ?? 52.h,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonBgColor,
          foregroundColor: buttonFgColor
        ),
        onPressed: onPressed,
        child: showLoading ?? false 
          ? const MealTripsLoadingIndicatorWidget() 
          : Text(buttonTitle),
      ),
    );
  }
}
