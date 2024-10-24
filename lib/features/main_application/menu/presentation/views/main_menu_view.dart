import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainMenuView extends StatelessWidget {
  const MealTripsMainMenuView({super.key});

  @override
  Widget build(context) {
    final businessType = VendorStatusProvider.of(context)?.vendorStatus;
    final isRestaurant = businessType?.toLowerCase() == MealTripsOtherStrings.RESTAURANT.toLowerCase();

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
                Consumer(
                  builder: (_, ref, __) {
                    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                    final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

                    if(isLoading ?? false){
                      return MealTripsLoadingIndicatorWidget(
                        color: MealTripsColors.vendorSideBgColor
                      );
                    }
                
                    if(vendorData == null){
                      return  MealTripsRefreshWidget(
                        onRefresh: () async{
                          final response = await ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();
                          if(context.mounted && !response.isSuccessful!){
                            await showSuccessOrFailureNotification(context: context, response: response);
                          }
                        }
                      );
                    }

                    final bizName = vendorData.data?.profile?.businessName;
                    final address = vendorData.data?.address;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          bizName ?? '',
                          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size24,
                          ),
                        ),
                        Gap(5.h),
                    
                        Text(
                          address ?? '',
                          style: Theme.of(context).textTheme.bodySmall
                        ),
                        Gap(5.h),
                      ],
                    );
                  }
                ),

                const MealTripsVendorAvailabilityWidget(),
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
                isRestaurant ? Text(
                  MealTripsOtherStrings.TOPPINGS,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                  )
                ) : const SizedBox.shrink(),
                Gap(20.h),
                isRestaurant ? const MealTripsToppingItemsWidget() : const SizedBox.shrink()
              ],
            ),
          )
        ],
      ),
    );
  }
}