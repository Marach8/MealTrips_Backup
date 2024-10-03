import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainMenuView extends StatelessWidget {
  const MealTripsMainMenuView({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final userData = ref.read(homeDetailsProvider.notifier).getLoggedInUserData;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [          
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                Text(
                  MealTripsOtherStrings.FOOD_MENU,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.brandBlack
                  ),
                ),

                const Spacer(),

                const MealTripsCloseOrOpenShopWidget()
              ],
            ),
          ),


          SizedBox(
            width: MealTripsHelperFunctions.getScreenWidth(context),
            child: const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARDING_RECT)
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userData?.data?.user?.profile?.businessName ?? '',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size24,
                  ),
                ),
                Gap(5.h),

                Text(
                  userData?.data?.user?.address ?? '',
                  style: Theme.of(context).textTheme.bodySmall
                ),
                Gap(5.h),

                const MealTripsVendorAvailableDaysWidget(),

                Gap(30.h),

                Text(
                  MealTripsOtherStrings.SINGLE,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                  )
                ),
                Gap(20.h),
                const MealTripsComboAndSingleItemsWidget(),

                Gap(20.h),
                Text(
                  MealTripsOtherStrings.COMBO,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                  )
                ),
                Gap(20.h),
                const MealTripsComboAndSingleItemsWidget(showCombos: true),

                Gap(20.h),
                Text(
                  MealTripsOtherStrings.TOPPINGS,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                  )
                ),
                Gap(20.h),
                const MealTripsToppingItemsWidget()
              ],
            ),
          )
        ],
      ),
    );
  }
}