import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAbsorbPointerWidget extends ConsumerWidget {
  final Widget child;
  final bool shouldAbsorb;
  const MealTripsAbsorbPointerWidget({
    super.key,
    required this.child,
    required this.shouldAbsorb
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AbsorbPointer(
      absorbing: shouldAbsorb,
      child: child,
    );
  }
}