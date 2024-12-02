import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainMenuViewWidget extends StatelessWidget {
  const MealTripsMainMenuViewWidget({super.key});

  @override
  Widget build(context) {
    final businessType = VendorStatusProvider.of(context)?.bizType;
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
                  MealTripsOtherStrings.PRODUCT_MENU,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: MealTripsColors.textDark
                  ),
                ),

                const Spacer(),
                MealTripsCloseOrOpenShopWidget(bizType: businessType?.capitalize ?? '')
              ],
            ),
          ),

          Consumer(
            builder: (_, ref, __) {
              final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER)) ?? false;
              final vendorProfile = ref.read(homeDetailsProvider.notifier).getVendorProfile;
              final data = vendorProfile?.data;
              final imageFile = ref.watch(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));

              return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                condition: !isLoading,
                firstChild: Align(
                  alignment: Alignment.center,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 50, bottom: 50),
                    child: MealTripsLoadingIndicatorWidget(
                      color: MealTripsColors.brandGreen,
                    ),
                  ),
                ),
                secondChild: MealTripsCustomContainer(
                  radius: 10.r, height: 200.h,
                  clipBehavior: Clip.hardEdge,
                  width: MealTripsHelperFunctions.getScreenWidth(context),
                  color: MealTripsColors.uploadProductBgColor,
                  child: imageFile == null ? MealTripsImageLoaderWidget(
                    imagePath: data?.photo ?? '',
                    boxFit: BoxFit.cover,
                  )
                    : FittedBox(fit: BoxFit.cover, child: Image.file(imageFile))
                ),
              );
            }
          ),

          Padding(
            padding: EdgeInsets.all(15.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer(
                  builder: (_, ref, __) {
                    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                    final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

                    if(isLoading ?? false){
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: MealTripsLoadingIndicatorWidget(
                          color: MealTripsColors.brandPurple
                        ),
                      );
                    }
                
                    if(vendorData == null){
                      return  MealTripsRefreshWidget(
                        onRefresh: () async{
                          final response = await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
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
                            color: MealTripsColors.lightDark2
                          ),
                        ),
                        Gap(5.h),
                    
                        Text(
                          address ?? '',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MealTripsColors.lightDark3
                          )
                        ),
                        Gap(5.h),
                      ],
                    );
                  }
                ),

                const MealTripsVendorAvailabilityWidget(),
                Gap(30.h),

                Text(
                  '${MealTripsOtherStrings.SINGLE}s',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                    color: MealTripsColors.lightDark2
                  )
                ),
                Gap(20.h),
                const MealTripsComboAndSingleItemsWidget(),

                Gap(20.h),
                Text(
                  MealTripsOtherStrings.COMBO,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                    color: MealTripsColors.lightDark2
                  )
                ),
                Gap(20.h),
                const MealTripsComboAndSingleItemsWidget(showCombos: true),

                Gap(20.h),
                isRestaurant ? Text(
                  MealTripsOtherStrings.TOPPINGS,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size16,
                    color: MealTripsColors.lightDark2
                  )
                ) : const SizedBox.shrink(),
                Gap(20.h),
                isRestaurant ? const MealTripsToppingItemsWidget() : const SizedBox.shrink(),
              ],
            ),
          )
        ],
      ),
    );
  }
}
