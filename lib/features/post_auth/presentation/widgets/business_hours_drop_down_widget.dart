import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessHoursDropDown extends ConsumerWidget {
  final String providerIdentity;
  const MealTripsBusinessHoursDropDown({
    super.key,
    required this.providerIdentity
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dropDownOpened = ref.watch(globalBooleanProvider(providerIdentity)) ?? true;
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
      icon: MealTripsAnimatedCrossFadeWidget(
        condition: dropDownOpened,
        firstChild: const Icon(Icons.keyboard_arrow_down_outlined, size: 25),
        secondChild: const Icon(Icons.keyboard_arrow_up_outlined, size: 25),
      ),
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
      ).toList()
    );
  }
}