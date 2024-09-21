import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMultipleWidgetsAnimatedSwitcherWidget extends StatelessWidget {
  final Widget child;
  final int? duration;
  const MealTripsMultipleWidgetsAnimatedSwitcherWidget({
    super.key,
    required this.child,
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
        return ScaleTransition(
          scale: animation,
          child: child
        );
      },
      child: child
    );
  }
}




class MealTripsAnimatedSwitcherWidget extends StatelessWidget {
  final Widget firstChild, secondChild;
  final bool condition;
  final int? duration;
  const MealTripsAnimatedSwitcherWidget({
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
        return ScaleTransition(
          scale: animation,
          child: child
        );
      },
      child: condition ? secondChild : firstChild
    );
  }
}