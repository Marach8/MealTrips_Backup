import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsRefreshWidget extends StatelessWidget {
  final VoidCallback onRefresh;
  final Color? color;
  const MealTripsRefreshWidget({
    super.key,
    required this.onRefresh,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onRefresh,
        child: Icon(Iconsax.refresh, color: color)
      ),
    );
  }
}