import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAnimatedCrossFadeWidget extends StatelessWidget {
  final Widget firstChild, secondChild;
  final bool condition;
  final int? duration;
  const MealTripsAnimatedCrossFadeWidget({
    super.key,
    required this.firstChild,
    required this.secondChild,
    required this.condition,
    this.duration
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedCrossFade(
      firstCurve: Curves.easeIn,
      secondCurve: Curves.easeIn,
      sizeCurve: Curves.decelerate,
      duration: Duration(milliseconds: duration ?? 1000),
      reverseDuration: Duration(milliseconds: duration ?? 1000),
      firstChild: firstChild,
      secondChild: secondChild,
      crossFadeState: condition ? CrossFadeState.showFirst : CrossFadeState.showSecond,
    );
  }
}
