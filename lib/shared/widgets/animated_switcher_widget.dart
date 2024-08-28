import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAnimatedSwitcherWidget extends StatelessWidget {
  final Widget child;
  final int? duration;
  const MealTripsAnimatedSwitcherWidget({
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