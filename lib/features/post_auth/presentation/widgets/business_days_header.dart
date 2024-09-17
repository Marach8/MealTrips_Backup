import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessDayHeader extends ConsumerWidget {
  final String dayOfWeek;
  final bool isTheChief;
  const MealTripsBusinessDayHeader({
    super.key,
    required this.dayOfWeek,
    this.isTheChief = false
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isChecked = ref.watch(globalBooleanProvider(dayOfWeek)) ?? false;

    return Row(
      children: [
        GestureDetector(
          onTap: (){
            final disableWeekDays = ref.read(globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS)) ?? false;
            
            if(dayOfWeek == MealTripsOtherStrings.ALL_DAY){
              //The All day checkbox controls this provider
              MealTripsHelperFunctions.toggleABooleanProvider(
                context: context,
                provider: globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS)
              );

              //Anytime we check All day, uncheck the other days
              MealTripsHelperFunctions.unselectOtherWeekDays(context);
            }

            if(disableWeekDays){
              //If we disable weekdays, we still want to toggle the All day
              if(isTheChief){
                MealTripsHelperFunctions.toggleABooleanProvider(
                  context: context,
                  provider: globalBooleanProvider(dayOfWeek)
                );
              }
            }
            else{
              MealTripsHelperFunctions.toggleABooleanProvider(
                context: context,
                provider: globalBooleanProvider(dayOfWeek)
              );
            }
          },
          child: MealTripsCustomContainer(
            color: isChecked ? MealTripsColors.vendorSideBgColor : MealTripsColors.transparent,
            height: 18, width: 18, radius: 3,
            border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
            child: isChecked ? FittedBox(
              fit: BoxFit.scaleDown,
              child: Icon(
                Icons.check,
                color: isChecked ? MealTripsColors.white : null,
              )
            ) : const SizedBox.shrink()
          ),
        ),
        const Gap(10),
        MealTripsTextFieldHeaderText(text: dayOfWeek),
      ],
    );
  }
}