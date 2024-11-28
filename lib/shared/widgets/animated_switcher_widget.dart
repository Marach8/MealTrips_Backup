import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMultipleWidgetsAnimatedSwitcher extends StatelessWidget {
  final Widget child;
  final int? duration;
  const MealTripsMultipleWidgetsAnimatedSwitcher({
    super.key,
    required this.child,
    this.duration
  });

  @override
  Widget build(context) {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: duration ?? 500),
      reverseDuration: Duration(milliseconds: duration ?? 500),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeOut,
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: child
        );
      },
      child: child
    );
  }
}




class MealTripsTwoWidgetsScalingAnimatedSwitcher extends StatelessWidget {
  final Widget firstChild, secondChild;
  final bool condition;
  final int? duration;
  const MealTripsTwoWidgetsScalingAnimatedSwitcher({
    super.key,
    required this.firstChild,
    required this.secondChild,
    required this.condition,
    this.duration
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Duration(milliseconds: duration ?? 500),
      reverseDuration: Duration(milliseconds: duration ?? 500),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: animation,
          child: child
        );
      },
      child: condition ? secondChild : firstChild
    );
  }
}




class MealTripsFadingAnimatedSwitcherWidget extends StatelessWidget {
  final Widget firstChild, secondChild;
  final bool condition;
  final int? duration;
  const MealTripsFadingAnimatedSwitcherWidget({
    super.key,
    required this.firstChild,
    required this.secondChild,
    required this.condition,
    this.duration
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: Duration(seconds: duration ?? 2),
      reverseDuration: Duration(seconds: duration ?? 2),
      switchInCurve: Curves.easeIn,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: child
        );
      },
      child: condition ? secondChild : firstChild
    );
  }
}
