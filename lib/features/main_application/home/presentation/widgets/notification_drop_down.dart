import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationDropDownWidget extends StatelessWidget {
  const MealTripsNotificationDropDownWidget({super.key});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final selectedValue = ref.read(globalStringProvider(MealTripsOtherStrings.NOTIFICATIONS));

    return PopupMenuButton<String>(      
      enabled: true, elevation: 0,
      color: MealTripsColors.darkGreenBgColor,
      offset: const Offset(-15, 45),
      padding: EdgeInsets.zero,
      onSelected: (item) async{
        MealTripsHelperFunctions.setAProvider(
          context: context, value: item,
          provider: globalStringProvider(MealTripsOtherStrings.NOTIFICATIONS)
        );
      },
      icon: const Icon(Icons.more_vert_rounded),
      itemBuilder: (_) => [
        MealTripsOtherStrings.MARK_ALL_AS_READ,
        MealTripsOtherStrings.SELECT_MSGS,
        MealTripsOtherStrings.CLEAR_MSGS
      ].map(
        (item){
          final isSelected = ref.read(globalBooleanProvider(MealTripsOtherStrings.SELECT_MSGS)) ?? false;
          return PopupMenuItem<String>(
            height: 40,
            onTap: (){
              if(item == MealTripsOtherStrings.SELECT_MSGS){
                MealTripsHelperFunctions.toggleABooleanProvider(
                  provider: globalBooleanProvider(MealTripsOtherStrings.SELECT_MSGS),
                  context: context
                );
              }
            },
            padding: const EdgeInsets.only(left: 20),
            value: item,
            child: Row(
              children: [
                Text(
                  item,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: MealTripsColors.white,
                    fontWeight: MealTripsFontWeights.bold
                  ),
                ),
                const Gap(10),
                item == MealTripsOtherStrings.SELECT_MSGS && isSelected ? Icon(
                  Icons.check_rounded,
                  color: MealTripsColors.white
                ) : const SizedBox.shrink()
              ],
            )
          );
        }
      ).toList()
    );
  }
}