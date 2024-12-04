import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPurchaseCostWidget extends StatelessWidget {
  const MealTripsPurchaseCostWidget({super.key, required this.order});
  final Order order;

  @override
  Widget build(BuildContext context) {
    final paymentMade = order.paymentMethod != null;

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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MealTripsImageLoaderWidget(
                    imagePath: MealTripsImageStrings.BLACK_NAIRA_ICON,
                    height: 18.h,
                  ),
                  Text(
                    order.total.toString().formatPrice(),
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: MealTripsFontSizes.size20
                    ),
                  ),
                ],
              ),
              Gap(10.h),
              MealTripsCustomContainer(
                radius: 20,
                color: paymentMade ? MealTripsColors.greenColor.withOpacity(0.1) 
                  : MealTripsColors.vendorSideBgColor.withOpacity(0.1),
                padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                child: Text(
                  paymentMade ? MealTripsOtherStrings.PAYMENT_CONFIRMED : MealTripsOtherStrings.PAYMENT_PENDING,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: paymentMade ?  MealTripsColors.greenColor : MealTripsColors.brandrange
                  ),
                ),
              )
            ],
          ),
          Gap(10.h),
          MealTripsRowOfNameOfCustomer(customerName: order.user?.firstname ?? '')
        ],
      ),
    );
  }
}
