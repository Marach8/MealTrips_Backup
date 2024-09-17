import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsContainerWithVendorBalance extends StatelessWidget {
  const MealTripsContainerWithVendorBalance({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      height: 190, radius: 8,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      color: MealTripsColors.vendorSideBgColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            MealTripsOtherStrings.WALLET_BALANCE,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.dimWhite
            ),
          ),
          const Gap(10),
          Text(
            'N200,400.00',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: MealTripsColors.white,
              fontSize: MealTripsFontSizes.size24
            ),
          ),
    
          const Gap(30),
    
          MealTripsCustomContainer(
            margin: const EdgeInsets.fromLTRB(40, 0, 40, 20),
            width: double.infinity,
            child: MealTripsElevatedButtonWidget(
              onPressed: (){},
              height: 40,
              margin: const EdgeInsets.fromLTRB(30, 0, 30, 25),
              buttonTitle: MealTripsOtherStrings.WITHDRAW,
              buttonBgColor: MealTripsColors.white,
              buttonFgColor: MealTripsColors.brandBlack,
            ),
          ),
        ],
      ),
    );
  }
}