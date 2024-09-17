import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfOrderSummaryWidget extends StatelessWidget {
  const MealTripsRowOfOrderSummaryWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          const Icon(Iconsax.tag),
          Gap(10.w),
          Text(
            MealTripsOtherStrings.ORDER_SUMMARY,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: MealTripsColors.brandBlack
            ),
          )
        ],
      ),
    );
  }
}