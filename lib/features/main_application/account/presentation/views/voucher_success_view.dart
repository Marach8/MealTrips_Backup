import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVoucherCreatedSuccessScreen extends StatelessWidget {
  const MealTripsVoucherCreatedSuccessScreen({super.key});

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
                    imagePath: MealTripsImageStrings.VOUCHER_SUCCESS,
                  ),
                  Gap(40.h),
                  Text(
                    maxLines: 3,
                    MealTripsOtherStrings.VOUCHER_CREATED,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: MealTripsColors.white
                    ),
                  ),
                  Gap(10.h),

                  Text(
                    maxLines: 3,
                    MealTripsOtherStrings.UR_VOUCHER_CREATED,
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      color: MealTripsColors.white,
                      fontSize: MealTripsFontSizes.size14
                    ),
                  ),
                ],
              ),
            ),
          )
        ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Row(
            children: [
              Expanded(
                flex: 4,
                child: MealTripsElevatedButtonWidget(
                  onPressed: () => context.goNamed(MealTripsRoutes.HOME),
                  buttonBgColor: MealTripsColors.white,
                  buttonFgColor: MealTripsColors.lightVendorColor,
                  buttonTitle: 'MLT - 12348485878'
                ),
              ),
              Gap(10.w),
              Expanded(
                child: MealTripsElevatedButtonWidget(
                  onPressed: () {},
                  buttonBgColor: MealTripsColors.white,
                  buttonFgColor: MealTripsColors.lightVendorColor,
                  child: const Icon(Iconsax.copy),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}