import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsElevatedButtonWidget extends StatelessWidget {
  final bool? showLoading;
  final String buttonTitle;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding, margin;

  const MealTripsElevatedButtonWidget({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    this.buttonBgColor,
    this.buttonFgColor,
    this.showLoading,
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
        child: showLoading ?? false 
          ? const MealTripsLoadingIndicatorWidget() 
          : Text(buttonTitle),
      ),
    );
  }
}



//This is specially for the onboarding, for the animation of the text
//widget on the button

class MealTripsElevatedButtonWidgetWithAnimation extends StatelessWidget {
  final String buttonTitle;
  final VoidCallback onPressed;
  final Color? buttonBgColor,
  buttonFgColor;
  final EdgeInsetsGeometry? padding, margin;
  final bool removeAnimation;

  const MealTripsElevatedButtonWidgetWithAnimation({
    super.key,
    this.buttonTitle = MealTripsOtherStrings.EMPTY_STRING,
    required this.onPressed,
    required this.removeAnimation,
    this.buttonBgColor,
    this.buttonFgColor,
    this.padding,
    this.margin,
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
        child:removeAnimation ? Text(buttonTitle,) : 
          MealTripsAnimatedSwitcherWidget(
            duration: 1,
            child: Text(buttonTitle, key: UniqueKey(),)
          )
      ),
    );
  }
}