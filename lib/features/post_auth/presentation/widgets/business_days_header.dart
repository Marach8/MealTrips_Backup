import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessDayHeader extends ConsumerWidget {
  final String dayOfWeek;
  const MealTripsBusinessDayHeader({
    super.key,
    required this.dayOfWeek,e
  });

  @override
  Widget build(context, ref) {
    final isChecked = ref.watch(globalBooleanProvider(dayOfWeek)) ?? false;

    return GestureDetector(
      onTap: (){    
        //If we are tapping on the All day checkbox        
        if(dayOfWeek == MealTripsOtherStrings.ALL_DAY){
          //The All day checkbox controls the toggling of the other checkboxes
          MealTripsHelperFunctions.toggleABooleanProvider(
            context: context,
            provider: globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS)
          );

          //Anytime we check All day, uncheck the other days
          MealTripsHelperFunctions.unselectOtherWeekDays(ref);
          //Also, toggle the All day checkbox
          MealTripsHelperFunctions.toggleABooleanProvider(
            context: context,
            provider: globalBooleanProvider(dayOfWeek)
          );
        }
        //If we are tapping on any of the other checkboxes
        else{
          final disableWeekDays = ref.read(globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_DAYS_ND_HOURS)) ?? false;
          if(!disableWeekDays){
            MealTripsHelperFunctions.toggleABooleanProvider(
              context: context,
              provider: globalBooleanProvider(dayOfWeek)
            );
          }
        }
      },
      child: Row(
        children: [
          MealTripsCustomContainer(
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
          const Gap(10),
          MealTripsTextFieldHeaderText(text: dayOfWeek),
        ],
      ),
    );
  }
}