import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrderDeliveredSuccessScreen extends StatelessWidget {
  final String orderAmount;
  const MealTripsOrderDeliveredSuccessScreen({
    super.key,
    required this.orderAmount
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      brightness: Brightness.light,
      bgColor: MealTripsColors.vendorSideBgColor,
      child: Scaffold(
        backgroundColor: MealTripsColors.vendorSideBgColor,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const MealTripsImageLoaderWidget(
                    imagePath: MealTripsImageStrings.CUTLERY_ICON,
                  ),
                  Gap(40.h),
                  Text(
                    maxLines: 3,
                    MealTripsOtherStrings.ORDER_DELIVERED,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  Gap(10.h),

                  MealTripsMultipleTextsRichText(
                    textAlign: TextAlign.center,
                    items: {
                      MealTripsOtherStrings.ORDER_DELIVERED_SUCCESSFULLY: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: MealTripsColors.white,
                        fontSize: MealTripsFontSizes.size14
                      ),
                      MealTripsOtherStrings.N + orderAmount: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: MealTripsColors.white,
                        fontSize: MealTripsFontSizes.size16,
                        fontWeight: MealTripsFontWeights.black
                      ),
                      MealTripsOtherStrings.ADDED_2_UR_WALLET: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: MealTripsColors.white,
                        fontSize: MealTripsFontSizes.size14
                      ),
                    }
                  ),
                ],
              ),
            ),
          )
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: MealTripsElevatedButtonWidget(
            onPressed: (){
              final ref = MealTripsHelperFunctions.getRef(context);
              ref.read(homeDetailsProvider.notifier).fetchAllOrders();
              context.pushNamed(MealTripsRoutes.HOME);
            },
            buttonBgColor: MealTripsColors.white,
            buttonFgColor: MealTripsColors.vendorSideBgColor,
            buttonTitle: MealTripsOtherStrings.GO_BACK_HOME
          ),
        ),
      ),
    );
  }
}