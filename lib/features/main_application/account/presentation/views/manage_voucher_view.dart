import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsManageVoucherScreen extends StatelessWidget {
  const MealTripsManageVoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.MANAGE_VOUCHER),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 2 * kBottomNavigationBarHeight),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const MealTripsVoucherWidget(),
              Gap(20.h),

              const MealTripsVoucherWidget()
            ],
          ),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: MealTripsElevatedButtonWidget(
            onPressed: () => context.pushNamed(MealTripsRoutes.CREATE_VOUCHER),
            buttonTitle: MealTripsOtherStrings.CREATE_NEW_VOUCHER,
          ),
        ),
      ),
    );
  }
}

