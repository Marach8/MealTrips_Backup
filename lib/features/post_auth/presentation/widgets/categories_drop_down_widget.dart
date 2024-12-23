import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCategoriesDropDownWidget extends ConsumerWidget {
  final String providerIdentity;
  final List<CategoryData> populatingList;
  final Offset? offset;
  final Widget child;

  const MealTripsCategoriesDropDownWidget({
    super.key,
    required this.providerIdentity,
    required this.populatingList,
    required this.child,
    this.offset
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MealTripsHelperFunctions.getScreenWidth(context);

    return PopupMenuButton<CategoryData>(
      enabled: true, elevation: 0,
      color: MealTripsColors.darkGreenBgColor,
      onOpened: () => MealTripsHelperFunctions.setAProvider(
        context: context, value: false,
        provider: globalBooleanProvider(providerIdentity)
      ),
      onCanceled: () => MealTripsHelperFunctions.setAProvider(
        context: context, value: true,
        provider: globalBooleanProvider(providerIdentity)
      ),
      offset: offset ?? Offset(screenWidth * 0.001, 45),
      padding: EdgeInsets.zero,
      onSelected: (item) async{
        //For the dropdown icon
        MealTripsHelperFunctions.setAProvider(
          context: context, value: true,
          provider: globalBooleanProvider(providerIdentity)
        );
        //For the item that will be selected which will be displayed
        MealTripsHelperFunctions.setAProvider(
          context: context, value: item,
          provider: globalObjectProvider(providerIdentity)
        );

        MealTripsHelperFunctions.setAProvider(
          context: context, value: item.categoryName,
          provider: globalStringProvider(providerIdentity)
        );
      },
      
      itemBuilder: (_) => populatingList.map(
        (item) => PopupMenuItem<CategoryData>(
          height: 40,
          padding: const EdgeInsets.only(left: 20),
          value: item,
          child: Text(
            item.categoryName ?? '',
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