import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVoucherWidget extends StatelessWidget {
  final CouponData couponData;
  const MealTripsVoucherWidget({
    super.key,
    required this.couponData
  });

  @override
  Widget build(context) {
    final date = DateFormat('MMMM dd, yyyy').format(DateTime.tryParse(couponData.expiryDate ?? '') ?? DateTime.now());
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Consumer(
              builder: (_, ref, __) {
                final newText = MealTripsOtherStrings.ENABLE_VOUCHER + (couponData.uuid ?? '');
                final enable = ref.watch(globalBooleanProvider(newText)) ?? false;

                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: enable,
                  firstChild: Text(
                    key: UniqueKey(),
                    MealTripsOtherStrings.ENABLE_VOUCHER,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: MealTripsFontSizes.size16,
                    ),                    
                  ),
                  secondChild: Text(
                    key: UniqueKey(),
                    MealTripsOtherStrings.REVOKE_VOUCHER,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontSize: MealTripsFontSizes.size16,
                    ),                    
                  ),
                );
              }
            ),
            const Spacer(),
            Consumer(
              builder: (_, ref, __) {
                final isLoading = ref.watch(globalBooleanProvider(couponData.uuid ?? '')) ?? false;

                int? switchState;
                bool isActive;

                final vouchers = ref.read(accountProvider.notifier).getVendorCoupons;
                final toggledCoupon = vouchers?.data?.data?.firstWhere(
                  (voucher) => voucher.id == couponData.id
                );
                switchState = toggledCoupon?.isActive;
                switchState == 1 ? isActive = true : isActive = false;

                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: isLoading, duration: 500,
                  secondChild: Padding(
                    padding: EdgeInsets.all(10.r),
                    child: MealTripsLoadingIndicatorWidget(
                      size: 20.r, color: MealTripsColors.vendorSideBgColor,
                    ),
                  ),
                  firstChild: MealTripsCustomSwitchWidget(
                    value: isActive,
                    onChanged: (value) async{
                      final response = await ref.read(accountProvider.notifier)
                        .activateOrDeactivateVoucher(
                          voucherId: couponData.id ?? 0,
                          uuid: couponData.uuid ?? ''
                        );
                      if(!response.isSuccessful!){
                        showSuccessOrFailureNotification(response: response);
                      }
                    },
                  ),
                );
              }
            ),
          ],
        ),
        Gap(5.h),
        
        MealTripsCustomContainer(
          radius: 6.r,
          color: MealTripsColors.vendorSideBgColor,
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.all(15.r),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            couponData.name ?? '',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size20
                            ),                    
                          ),
                          Text(
                            couponData.description ?? '',
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size14
                            ),                    
                          ),
                        ],
                      ),
                    ),
                    const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.COUPON_ICON)
                  ],
                ),
              ),
              
              Gap(30.h),
        
              MealTripsCustomContainer(
                radius: 6.r,
                padding: EdgeInsets.all(15.r),
                color: MealTripsColors.lightVendorColor,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          MealTripsOtherStrings.VALID_UNTIL,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                        Text(
                          date,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                      ],
                    ),
                    Gap(20.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          MealTripsOtherStrings.USAGE,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                        Text(
                          (couponData.usage ?? 0).toString(),
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                      ],
                    ),
                    Gap(10.w),
                    
                    Expanded(
                      child: Consumer(
                        builder: (_, ref, __) {
                          final isLoading = ref.watch(businesDetailsProvider) is AsyncLoading;
                          return MealTripsElevatedButtonWidget(
                            showLoading: isLoading,
                            loadingIndicatorColor: MealTripsColors.vendorSideBgColor,
                            onPressed: () async{                              
                              MealTripsHelperFunctions.initializeVoucherEditFields(
                                ref: ref, couponData: couponData
                              );
                              final cats = ref.read(businesDetailsProvider.notifier).getActiveCategories;
                              if((cats ?? []).isEmpty){
                                ref.read(businesDetailsProvider.notifier).fetchProductCategories();
                              }
                              context.pushNamed(
                                MealTripsRoutes.EDIT_VOUCHER,
                                extra: couponData
                              );
                            },
                            buttonTitle: MealTripsOtherStrings.EDIT,
                            buttonBgColor: MealTripsColors.white,
                            buttonFgColor: MealTripsColors.vendorSideBgColor,
                          );
                        }
                      ),
                    ),
                    Gap(5.w),

                    Expanded(
                      child: Consumer(
                        builder: (_, ref, __) {
                          final isLoading = ref.watch(
                            globalBooleanProvider((couponData.uuid ?? '') + couponData.id.toString()));
                          
                          return MealTripsElevatedButtonWidget(
                            showLoading: isLoading,
                            loadingIndicatorColor: MealTripsColors.vendorSideBgColor,
                            onPressed: ()async{
                              final shouldDelete = await showConfirmDeletionDialog(
                                context: context,
                                itemToDelete: couponData.name ?? ''
                              );
                              if(shouldDelete ?? false){
                                final response = await ref.read(accountProvider.notifier).deleteVoucher(
                                  voucherId: couponData.id ?? 0, uuid: couponData.uuid ?? ''
                                );

                                if(!response.isSuccessful!){
                                  showSuccessOrFailureNotification(response: response);
                                }
                              }
                            },
                            buttonTitle: MealTripsOtherStrings.DELETE,
                            buttonBgColor: MealTripsColors.white,
                            buttonFgColor: MealTripsColors.vendorSideBgColor,
                          );
                        }
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        const Gap(10)
      ],
    );
  }
}
