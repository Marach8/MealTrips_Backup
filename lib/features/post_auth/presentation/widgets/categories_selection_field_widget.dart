import 'package:mealtrips_vendor_v2/global_export.dart';

class MealtripsCategoriesSelectionFieldWidget extends StatelessWidget {
  final String providerIdentity;
  final List<CategoryData> populatingData;
  const MealtripsCategoriesSelectionFieldWidget({
    super.key,
    required this.providerIdentity,
    required this.populatingData
  });

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: MealTripsColors.dimWhite.withOpacity(0.3),
      height: 45,
      radius: 6.r,
      border: Border.all(
        color: MealTripsColors.lightBlack,
        width: 0.2
      ),
      width: MealTripsHelperFunctions.getScreenWidth(context),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Consumer(
            builder: (_, ref, __) {
              final selectedState = ref.watch(globalStringProvider(providerIdentity));
              final selectedStateIsEmpty = selectedState == MealTripsOtherStrings.EMPTY_STRING;
              return Text(
                selectedStateIsEmpty ? providerIdentity : selectedState,
                style: selectedStateIsEmpty 
                ? Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.veryLightWhite,
                )
                : Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.brandBlack,
                )
              );
            }
          ),
          MealTripsCategoriesDropDownWidget(
            providerIdentity: providerIdentity,
            populatingList: populatingData,
          ),
        ],
      ),
    );
  }
}