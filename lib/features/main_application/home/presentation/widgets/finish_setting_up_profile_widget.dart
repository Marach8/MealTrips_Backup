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
          Padding(
            padding: const EdgeInsets.fromLTRB(30, 20, 30, 0),
            child: Consumer(
              builder: (_, ref, __) {
                const homeUpdate = MealTripsOtherStrings.HOME + MealTripsOtherStrings.UPDATE_PROFILE;
                final isLoading = ref.watch(globalBooleanProvider(homeUpdate));
                return MealTripsElevatedButtonWidget(
                  showLoading: isLoading,
                  onPressed: ()async{
                    ref.read(homeDetailsProvider.notifier).gotToUpdateProfileScreen().then(
                      (response) async{
                        await Future.delayed(const Duration(milliseconds: 900));
                        if(context.mounted && !response.isSuccessful!){
                          await showSuccessOrFailureNotification(context: context, response: response);
                        }
                        else if(context.mounted){
                          context.pushNamed(MealTripsRoutes.EDIT_PROFILE);
                        }
                      }
                    );
                  },
                  buttonTitle: MealTripsOtherStrings.UPDATE_PROFILE,
                );
              }
            ),
          )
        ],
      ),
    );
  }
}