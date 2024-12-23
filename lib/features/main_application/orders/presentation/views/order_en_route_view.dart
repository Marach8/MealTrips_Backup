import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsOrderEnrouteScreen extends StatelessWidget {
  final String priceOfOrder;
  const MealTripsOrderEnrouteScreen({
    super.key,
    required this.priceOfOrder
  });

  @override
  Widget build(context) {
    marach.log(priceOfOrder);
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(15, kToolbarHeight, 15, 0),
            child: Column(
              children: [
                const MealTripsScalingAnimationWidget(
                  begin: 50, end: 150,
                  child: MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.DELIVERY_ENROUTE_ICON)
                ),
                Gap(50.h),
                Text(
                  MealTripsOtherStrings.ORDER_ENROUTE,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    fontSize: MealTripsFontSizes.size20,
                    color: MealTripsColors.textDark
                  ),
                ),
                Gap(15.h),
                
                MealTripsMultipleTextsRichText(
                  textAlign: TextAlign.center,
                  items: {
                    MealTripsOtherStrings.WHEN_ORDER_GETS_2_CUSTOMER: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: MealTripsColors.darkGrey,
                      fontWeight: MealTripsFontWeights.semiBold
                    ),
                    ' N$priceOfOrder': Theme.of(context).textTheme.displayMedium!.copyWith(
                      color: MealTripsColors.darkGrey,
                      fontSize: MealTripsFontSizes.size14
                    ),
                  }
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: MealTripsElevatedButtonWidget(
            onPressed: () => context.goNamed(MealTripsRoutes.HOME),
            buttonTitle: MealTripsOtherStrings.GO_BACK_HOME,
          ),
        ),
      ),
    );
  }
}