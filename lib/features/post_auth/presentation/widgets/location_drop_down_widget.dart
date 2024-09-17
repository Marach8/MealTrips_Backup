import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsLocationDropDown extends ConsumerWidget {
  final List<dynamic> populatingData;
  final String providerIdentity;
  const MealTripsLocationDropDown({
    super.key,
    required this.populatingData,
    required this.providerIdentity
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dropDownOpened = ref.watch(globalBooleanProvider(providerIdentity)) ?? true;    

    return PopupMenuButton<dynamic>(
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
      onSelected: (dynamicItem) async{
        //For the dropdown icon
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: true,
          provider: globalBooleanProvider(providerIdentity)
        );
        //For the object selected
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: dynamicItem,
          provider: globalObjectProvider(providerIdentity)
        );
        // for the name of the object selected that will be displayed
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: dynamicItem.name ?? MealTripsOtherStrings.EMPTY_STRING,
          provider: globalStringProvider(providerIdentity)
        );

        await MealTripsHelperFunctions.executeFnctnAccordingly(
          context: context,
          locationData: dynamicItem
        );
      },
      icon: MealTripsAnimatedCrossFadeWidget(
        condition: dropDownOpened,
        firstChild: const Icon(Icons.keyboard_arrow_down_outlined, size: 25),
        secondChild: const Icon(Icons.keyboard_arrow_up_outlined, size: 25),
      ),
      itemBuilder: (_) => populatingData.map(
        (dynamicItem) => PopupMenuItem<dynamic>(
          height: 40,
          padding: const EdgeInsets.only(left: 20),
          value: dynamicItem,
          child: Text(
            dynamicItem.name ?? MealTripsOtherStrings.EMPTY_STRING,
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