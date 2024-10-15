import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCategoriesDropDownWidget extends ConsumerWidget {
  final String providerIdentity;
  final List<CategoryData> populatingList;
  final Offset? offset;

  const MealTripsCategoriesDropDownWidget({
    super.key,
    required this.providerIdentity,
    required this.populatingList,
    this.offset
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dropDownOpened = ref.watch(globalBooleanProvider(providerIdentity)) ?? true;

    return PopupMenuButton<CategoryData>(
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
      offset: offset ?? const Offset(10, 45),
      padding: EdgeInsets.zero,
      onSelected: (item) async{
        //For the dropdown icon
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: true,
          provider: globalBooleanProvider(providerIdentity)
        );
        //For the time that will be selected which will be displayed
        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: item,
          provider: globalObjectProvider(providerIdentity)
        );

        MealTripsHelperFunctions.setAProvider(
          context: context,
          value: item.categoryName,
          provider: globalStringProvider(providerIdentity)
        );
      },
      icon: MealTripsAnimatedCrossFadeWidget(
        condition: dropDownOpened,
        firstChild: const Icon(Icons.keyboard_arrow_down_outlined, size: 25),
        secondChild: const Icon(Icons.keyboard_arrow_up_outlined, size: 25),
      ),
      itemBuilder: (_) => populatingList.map(
        (item) => PopupMenuItem<CategoryData>(
          height: 40,
          padding: const EdgeInsets.only(left: 20),
          value: item,
          child: Text(
            item.categoryName,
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