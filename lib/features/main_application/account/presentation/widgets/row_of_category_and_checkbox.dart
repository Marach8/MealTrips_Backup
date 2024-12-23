import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfCategoryAndCheckBox extends ConsumerWidget {
  final String categoryName;
  const MealTripsRowOfCategoryAndCheckBox({
    super.key,
    required this.categoryName,
  });

  @override
  Widget build(context, ref) {
    final isChecked = ref.watch(globalBooleanProvider(categoryName)) ?? false;

    return GestureDetector(
      onTap: (){    
        //If we are tapping on the All checkbox        
        if(categoryName == MealTripsOtherStrings.ALL){
          //The All checkbox controls the toggling of the other checkboxes
          MealTripsHelperFunctions.toggleABooleanProvider(
            context: context,
            provider: globalBooleanProvider(MealTripsOtherStrings.VOUCHER_NAME)
          );

          //Anytime we check All, uncheck the other categories
          MealTripsHelperFunctions.unselectOtherCategories(ref);
          //Also, toggle the All checkbox
          MealTripsHelperFunctions.toggleABooleanProvider(
            context: context,
            provider: globalBooleanProvider(categoryName)
          );
        }
        //If we are tapping on any of the other checkboxes
        else{
          final disableOtherCategories = ref.read(globalBooleanProvider(MealTripsOtherStrings.VOUCHER_NAME)) ?? false;
          if(!disableOtherCategories){
            MealTripsHelperFunctions.toggleABooleanProvider(
              context: context,
              provider: globalBooleanProvider(categoryName)
            );
          }
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            MealTripsCustomContainer(
              color: isChecked ? MealTripsColors.white : MealTripsColors.transparent,
              height: 18, width: 18, radius: 3,
              border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
              child: isChecked ? FittedBox(
                fit: BoxFit.scaleDown,
                child: Icon(
                  Icons.check,
                  color: isChecked ? MealTripsColors.darkGreenBgColor : null,
                )
              ) : const SizedBox.shrink()
            ), 
            const Gap(10),
            Text(
              categoryName,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: MealTripsColors.white,
                fontWeight: MealTripsFontWeights.bold
              ),
            ),         
          ],
        ),
      ),
    );
  }
}