import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsRefreshWidget extends StatelessWidget {
  final VoidCallback onRefresh;
  const MealTripsRefreshWidget({
    super.key,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: onRefresh,
        child: const Icon(Iconsax.refresh)
      ),
    );
  }
}