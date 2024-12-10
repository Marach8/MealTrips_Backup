import 'package:mealtrips_vendor_v2/global_export.dart';

class MealtripsCustomStringsSelectionFieldWidget extends StatelessWidget {
  const MealtripsCustomStringsSelectionFieldWidget({super.key});

  @override
  Widget build(context) {
    final providerIdentity = StringIdentityProvider.of(context)?.providerIdentity ?? '';
    return MealTripsCustomContainer(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      color: MealTripsColors.dimWhite.withOpacity(0.3),
      height: 45.h, radius: 6.r,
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

          Consumer(
            builder: (_, ref, __){
              final dropDownOpened = ref.watch(globalBooleanProvider(providerIdentity)) ?? true;

              return MealTripsAnimatedCrossFadeWidget(
                condition: dropDownOpened,
                firstChild: const Icon(Icons.keyboard_arrow_down_outlined, size: 25),
                secondChild: const Icon(Icons.keyboard_arrow_up_outlined, size: 25),
              );
            },
          )
        ],
      ),
    );
  }
}