import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsAnimatedSwitcherWidget extends StatelessWidget {
  final Widget child;
  const MealTripsAnimatedSwitcherWidget({
    super.key,
    required this.child
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(seconds: 2),
      reverseDuration: const Duration(seconds: 2),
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