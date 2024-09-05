import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsFinishSettingUpProfileWidget extends StatelessWidget {
  const MealTripsFinishSettingUpProfileWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      height: 380,
      radius: 15,
      color: MealTripsColors.skyBlue,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            MealTripsOtherStrings.CUSTOMERS_R_WAITING,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: MealTripsColors.darkGreenBgColor
            )
          ),
          const Gap(15),
          Text(
            maxLines: 3,
            textAlign: TextAlign.center,
            MealTripsOtherStrings.FINISH_SETTING_UP,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: MealTripsColors.darkGreenBgColor,
              fontWeight: MealTripsFontWeights.bold
            )
          ),
          MealTripsElevatedButtonWidget(
            margin: const EdgeInsets.fromLTRB(40, 35, 40, 0),
            onPressed: (){},
            buttonTitle: MealTripsOtherStrings.UPDATE_PROFILE,
          )
        ],
      ),
    );
  }
}