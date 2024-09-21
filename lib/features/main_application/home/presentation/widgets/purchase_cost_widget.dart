import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPurchaseCostWidget extends StatelessWidget {
  const MealTripsPurchaseCostWidget({
    super.key,
    required this.pendingOrder,
  });

  final Order pendingOrder;

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
      width: MealTripsHelperFunctions.getScreenWidth(context),
      color: MealTripsColors.uploadProductBgColor.withOpacity(0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            MealTripsOtherStrings.PURCHASE_COST.toUpperCase(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
          Gap(10.h),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                MealTripsOtherStrings.N + (pendingOrder.total ?? 0.toString()),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: MealTripsFontSizes.size20
                ),
              ),
              Gap(10.h),
              MealTripsCustomContainer(
                radius: 20,
                color: MealTripsColors.greenColor.withOpacity(0.1),
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                child: Text(
                  MealTripsOtherStrings.PAYMENT_CONFIRMED,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: MealTripsColors.greenColor
                  ),
                ),
              )
            ],
          ),
          Gap(10.h),
          MealTripsRowOfNameOfCustomer(customerName: pendingOrder.user?.firstname ?? '')
        ],
      ),
    );
  }
}
