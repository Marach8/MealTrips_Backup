import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVoucherWidget extends StatelessWidget {
  const MealTripsVoucherWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Text(
              MealTripsOtherStrings.REVOKE_VOUCHER,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontSize: MealTripsFontSizes.size16,
              ),                    
            ),
            const Spacer(),
            MealTripsCustomSwitchWidget(
              value: true,
              // id: MealTripsOtherStrings.REVOKE_VOUCHER,
              onChanged: (value){},
            )
          ],
        ),
        Gap(5.h),
        
        MealTripsCustomContainer(
          radius: 6.r,
          color: MealTripsColors.vendorSideBgColor,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'N500 off',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size20
                          ),                    
                        ),
                        Text(
                          'Next rated N500 off orders',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                      ],
                    ),
                    const Spacer(),
                    const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.COUPON_ICON)
                  ],
                ),
              ),
              
              Gap(30.h),
        
              MealTripsCustomContainer(
                radius: 6.r,
                padding: const EdgeInsets.all(15),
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
                          'August 1, 2024',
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
                          '1',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                      ],
                    ),
                    Gap(10.w),
                    Expanded(
                      child: MealTripsElevatedButtonWidget(
                        onPressed: (){},
                        buttonTitle: MealTripsOtherStrings.EDIT,
                        buttonBgColor: MealTripsColors.white,
                        buttonFgColor: MealTripsColors.vendorSideBgColor,
                      ),
                    ),
                    Gap(5.w),
                    Expanded(
                      child: MealTripsElevatedButtonWidget(
                        onPressed: (){},
                        buttonTitle: MealTripsOtherStrings.DELETE,
                        buttonBgColor: MealTripsColors.white,
                        buttonFgColor: MealTripsColors.vendorSideBgColor,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
