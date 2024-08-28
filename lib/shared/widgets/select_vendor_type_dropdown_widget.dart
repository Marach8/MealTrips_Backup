import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTypeSelectionDropDown extends ConsumerWidget {
  const MealTripsTypeSelectionDropDown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dropDownOpened = ref.watch(globalBooleanProvider(MealTripsOtherStrings.SELECT_TYPE)) ?? true;    

    return PopupMenuButton<String>(
      enabled: true,
      elevation: 0,
      onOpened: () => MealTripsHelperFunctions.setAProvider(
        context: context,
        value: false,
        provider: globalBooleanProvider(MealTripsOtherStrings.SELECT_TYPE)
      ),
      onCanceled: () => MealTripsHelperFunctions.setAProvider(
        context: context,
        value: true,
        provider: globalBooleanProvider(MealTripsOtherStrings.SELECT_TYPE)
      ),
      offset: const Offset(0, 45),
      onSelected: (selectedSearchChoice) => MealTripsHelperFunctions.setAProvider(
        context: context,
        value: selectedSearchChoice,
        provider: globalStringProvider(MealTripsOtherStrings.SELECT_TYPE)
      ),
      icon: MealTripsAnimatedCrossFadeWidget(
        condition: dropDownOpened,
        firstChild: const Icon(Icons.keyboard_arrow_down_outlined, size: 25),
        secondChild: const Icon(Icons.keyboard_arrow_up_outlined, size: 25),
      ),
      itemBuilder: (_) => VendorTypeEnum.values.map(
        (searchChoice) => PopupMenuItem<String>(
          height: 40,
          value: searchChoice.name.capitalize,
          child: Text(
            searchChoice.name,
            style: Theme.of(context).textTheme.bodyMedium,
          )
        )
      ).toList()
    );
  }
}