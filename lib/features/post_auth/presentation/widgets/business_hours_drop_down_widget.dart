import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessHoursDropDown extends ConsumerWidget {
  final String providerIdentity;
  final Widget child;
  const MealTripsBusinessHoursDropDown({
    super.key,
    required this.providerIdentity,
    required this.child
  });

  @override
  Widget build(context, ref) {    
    final listOfTime = List.generate(
      24,
      (index){
        final time = index.toString().padLeft(2, MealTripsOtherStrings.ZERO_STRING) + MealTripsOtherStrings.TIME_SUFFIX;
        return time;
      }
    );

    return PopupMenuButton<String>(
      enabled: true,
      elevation: 0,
      color: MealTripsColors.darkGreenBgColor,
      onOpened: () => MealTripsHelperFunctions.setAProvider(
        context: context,
        value: false,
        provider: globalBooleanProvider(providerIdentity)
      ),
      onCanceled: () => MealTripsHelperFunctions.setAProvider(
        context: context,
        value: true,
        provider: globalBooleanProvider(providerIdentity)
      ),
      offset: const Offset(0, 45),
      padding: EdgeInsets.zero,
      onSelected: (time) async{
        //For the dropdown icon
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: true,
          provider: globalBooleanProvider(providerIdentity)
        );
        //For the time that will be selected which will be displayed
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: time,
          provider: globalStringProvider(providerIdentity)
        );
      },
      
      itemBuilder: (_) => listOfTime.map(
        (time) => PopupMenuItem<String>(
          height: 40,
          padding: const EdgeInsets.only(left: 20),
          value: time,
          child: Text(
            time,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.white,
              fontWeight: MealTripsFontWeights.bold
            ),
          )
        )
      ).toList(),
      child: StringIdentityProvider(
        providerIdentity: providerIdentity,
        child: child,
      ),
    );
  }
}