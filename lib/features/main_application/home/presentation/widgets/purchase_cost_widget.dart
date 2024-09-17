import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPurchaseCostWidget extends StatelessWidget {
  const MealTripsPurchaseCostWidget({
    super.key,
    required this.pendingOrder,
  });

  final MealTripsPendingOrderModel pendingOrder;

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
                'N18,500.00',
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
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const MealTripsCustomContainer(
                height: 24, width: 24,
                boxShape: BoxShape.circle,
                child: MealTripsImageLoaderWidget(
                  imagePath: MealTripsImageStrings.ONBOARDING_IMG_B,
                ),
              ),
              Gap(5.h),
              Text(
                pendingOrder.customerName,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: MealTripsFontWeights.bold
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}