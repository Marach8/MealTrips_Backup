import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsQuickActionsViewWidget extends StatelessWidget {
  const MealTripsQuickActionsViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        backgroundColor: MealTripsColors.uploadProductBgColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 40, 15, 15),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MealTripsOtherStrings.QUICK_ACTIONS,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: MealTripsFontSizes.size20
                    ),
                  ),
                  Gap(20.h),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.FORK_ICON,
                    subtitle: MealTripsOtherStrings.ADD_A_MEAL_DESC,
                    title: MealTripsOtherStrings.ADD_A_MEAL,
                  ),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.EYE_IN_BOX_ICON,
                    subtitle: MealTripsOtherStrings.MY_EARNINGS_DESC,
                    title: MealTripsOtherStrings.MY_EARNINGS,
                  ),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.BLUE_RECEIPT,
                    subtitle: MealTripsOtherStrings.MANAGE_MY_PLAN_DESC,
                    title: MealTripsOtherStrings.MANAGE_MY_PLAN,
                  ),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.BICYCLE,
                    subtitle: MealTripsOtherStrings.GET_DISPATCHER_DESC,
                    title: MealTripsOtherStrings.GET_DISPATCHER,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
