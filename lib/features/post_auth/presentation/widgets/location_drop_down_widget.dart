import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBanksAndLocationDropDown extends ConsumerWidget {
  final List<dynamic> populatingData;
  final String providerIdentity;
  final Widget child;
  final Offset? offset;
  const MealTripsBanksAndLocationDropDown({
    super.key,
    required this.populatingData,
    required this.providerIdentity,
    required this.child,
    this.offset
  });

  @override
  Widget build(context, ref) {
    final screenWidth = MealTripsHelperFunctions.getScreenWidth(context);

    return PopupMenuButton<dynamic>(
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
      onSelected: (dynamicItem) async{
        //For the dropdown icon
        MealTripsHelperFunctions.setAProvider(
          context: context, value: true,
          provider: globalBooleanProvider(providerIdentity)
        );
        //For the object selected
        MealTripsHelperFunctions.setAProvider(
          context: context, value: dynamicItem,
          provider: globalObjectProvider(providerIdentity)
        );
        // for the name of the object selected that will be displayed
        MealTripsHelperFunctions.setAProvider(
          context: context, value: dynamicItem.name ?? MealTripsOtherStrings.EMPTY_STRING,
          provider: globalStringProvider(providerIdentity)
        );
    
        await MealTripsHelperFunctions.executeFnctnAccordingly(
          context: context,
          locationData: dynamicItem
        );
      },
      child: StringIdentityProvider(
        providerIdentity: providerIdentity,
        child: child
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




class StringIdentityProvider extends InheritedWidget{
  final String providerIdentity;

  const StringIdentityProvider({
    super.key, 
    required super.child,
    required this.providerIdentity,
  });

  static StringIdentityProvider? of(BuildContext context)
    => context.dependOnInheritedWidgetOfExactType<StringIdentityProvider>();

  
  @override
  bool updateShouldNotify(covariant StringIdentityProvider oldWidget)
    => oldWidget.providerIdentity != providerIdentity;
}