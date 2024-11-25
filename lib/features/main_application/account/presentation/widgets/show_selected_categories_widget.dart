import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsShowSelectedCategoriesWidget extends StatelessWidget {
  const MealTripsShowSelectedCategoriesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      onTap: () => MealTripsHelperFunctions.toggleABooleanProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.SELECT_CATEGORIES_4_VOUCHER),
        context: context
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: MealTripsColors.dimWhite.withOpacity(0.3),
      height: 45.h, radius: 6.r,
      border: Border.all(
        color: MealTripsColors.lightBlack,
        width: 0.2
      ),
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: Consumer(
        builder: (_, ref, __){
          final listOfSelectedCats = ref.watch(
            globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS)) as List?;
          final isEmpty = listOfSelectedCats == null || listOfSelectedCats.isEmpty;
    
          return Text(
            maxLines: 2,
            isEmpty ? MealTripsOtherStrings.SELECT_CATEGORIES_4_VOUCHER
              : listOfSelectedCats.join(', '),
            style: isEmpty 
            ? Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.veryLightWhite
            )
            : Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.brandBlack,
            )
          );
        },
      ),
    );
  }
}

