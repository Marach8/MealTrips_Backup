import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCircleAvatar extends StatelessWidget {
  final double diameter;
  final Color? color;
  final Widget? child;

  const MealTripsCircleAvatar({
    super.key,
    required this.diameter,
    this.color,
    this.child
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      height: diameter,
      width: diameter,
      color: color,
      boxShape: BoxShape.circle,
      child: child ?? const SizedBox.shrink(),
    );
  }
}