import 'package:mealtrips_vendor_v2/global_export.dart';

class MealtripsProductCategoriesWidget1 extends StatelessWidget {
  const MealtripsProductCategoriesWidget1({
    super.key,
  });

  @override
  Widget build(context) {
    return Consumer(
      builder: (_, ref2, __) {
        int index = 0;                            
        final isFetchingCats = ref2.watch(globalBooleanProvider(MealTripsOtherStrings.FETCH_CATS)) ?? false;
        final categories = ref2.read(businesDetailsProvider.notifier).getActiveCategories;
    
        if(isFetchingCats){index = 1;}
    
        else if((categories ?? []).isEmpty){index = 2;}
              
        return MealTripsMultipleWidgetsAnimatedSwitcher(
          child: index == 1 ? Align(
            key: const ValueKey(1),
            alignment: Alignment.center,
            child: MealTripsLoadingIndicatorWidget(
              color: MealTripsColors.brandPurple,
            ),
          ) : index == 2 ? MealTripsRefreshWidget(
            key: const ValueKey(2),
            onRefresh: () async{
              final response = await ref2.read(businesDetailsProvider.notifier).fetchProductCategories();
              if(!response.isSuccessful!){
                showSuccessOrFailureNotification(response: response);
              }
            }
          ) : Column(
            key: const ValueKey(3),
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRODUCT_CATEGORY),
              MealTripsCategoriesDropDownWidget(
                providerIdentity: MealTripsOtherStrings.SELECT_PRODUCT_CAT,
                populatingList: categories ?? [],
                child: const MealtripsCategoriesSelectionFieldWidget(),
              ),
              // MealtripsCategoriesSelectionFieldWidget(
              //   populatingData: categories ?? [],
              //   providerIdentity: MealTripsOtherStrings.SELECT_PRODUCT_CAT,
              // ),
            ],
          )
        );
      }
    );
  }
}





class MealTripsProductCategoriesWidget2 extends StatelessWidget {
  const MealTripsProductCategoriesWidget2({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, ref2, __) {
        int index = 0;                            
        final isFetchingCats = ref2.watch(globalBooleanProvider(MealTripsOtherStrings.FETCH_CATS)) ?? false;
        final categories = ref2.read(businesDetailsProvider.notifier).getActiveCategories;
    
        if(isFetchingCats){index = 1;}
    
        else if((categories ?? []).isEmpty){index = 2;}
    
        return MealTripsMultipleWidgetsAnimatedSwitcher(
          child: index == 1 ? Align(
            key: const ValueKey(1),
            alignment: Alignment.center,
            child: MealTripsLoadingIndicatorWidget(
              color: MealTripsColors.brandPurple,
            ),
          ) : index == 2 ? MealTripsRefreshWidget(
            key: const ValueKey(2),
            onRefresh: () async{
              final response = await ref2.read(businesDetailsProvider.notifier).fetchProductCategories();
              if(!response.isSuccessful!){
                showSuccessOrFailureNotification(response: response);
              }
            }
          ) : const Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRODUCT_CATEGORY),
              MealTripsShowSelectedCategoriesWidget(),
            ],
          )
        );
      }
    );
  }
}
