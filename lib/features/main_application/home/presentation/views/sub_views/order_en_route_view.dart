
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrderEnroute extends StatelessWidget {
  final String orderAmount;
  const MealTripsOrderEnroute({
    super.key,
    required this.orderAmount
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(15, 100, 15, 0),
          child: Column(
            children: [
              const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.DELIVERY_ENROUTE_ICON),
              Gap(50.h),
              Text(
                MealTripsOtherStrings.ORDER_ENROUTE,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: MealTripsFontSizes.size20
                ),
              ),
              Gap(15.h),
              GestureDetector(
                onTap: (){context.pushNamed(MealTripsRoutes.ORDER_DELIVERED);},
                child: MealTripsMultipleTextsRichText(
                  items: {
                    MealTripsOtherStrings.WHEN_ORDER_GETS_2_CUSTOMER: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontSize: MealTripsFontSizes.size14
                    ),
                    orderAmount: Theme.of(context).textTheme.labelSmall!.copyWith(
                      fontWeight: MealTripsFontWeights.bold,
                      fontSize: MealTripsFontSizes.size14
                    ),
                  }
                ),
              ),
            ],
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