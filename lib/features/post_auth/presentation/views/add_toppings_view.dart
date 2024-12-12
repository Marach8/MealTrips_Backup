import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAddToppingsScreen extends StatelessWidget {
  final ToppingsResponseModel toppings;
  const MealTripsAddToppingsScreen({super.key, required this.toppings});

  @override
  Widget build(context) {    
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.ADD_TOPPINGS,
          leadingWidth: 25,
        ),
        
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: (toppings.data?.toppings ?? []).map(
              (topping) => MealTripsAddToppingsWidget(topping: topping)
            ).toList(),
          ),
        ),

        bottomNavigationBar: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: MealTripsElevatedButtonWidget(
            onPressed: () => context.pop(),
            buttonTitle: MealTripsOtherStrings.DONE,
          ),
        ),
      ),
    );
  }
}



class MealTripsAddToppingsWidget extends StatelessWidget {
  final ToppingModel topping;
  const MealTripsAddToppingsWidget({super.key, required this.topping});

  @override
  Widget build(BuildContext context) {
    return MealTripsCustomContainer(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      radius: 8,
      border: Border.all(
        width: 0.1,
        color: MealTripsColors.darkGreenBgColor
      ),
      child: Row(
        children: [
          MealTripsCustomContainer(
            clipBehavior: Clip.hardEdge,
            radius: 5, height: 64.h, width: 64.h,
            color: MealTripsColors.darkGreenBgColor,
            child: MealTripsImageLoaderWidget(
              imagePath: topping.images?.first ?? '', boxFit: BoxFit.fill,
            ),
          ),
          Gap(10.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  topping.name ?? '',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size14
                  ),
                ),
                const Gap(5),
                Text(
                  topping.description ?? '',
                  style: Theme.of(context).textTheme.bodySmall
                ),
                const Gap(5),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const MealTripsImageLoaderWidget(
                      imagePath: MealTripsImageStrings.NAIRA_ICON_BRAND_GREEN,
                      height: 14, boxFit: BoxFit.scaleDown,
                    ),
                    Text(
                      (topping.price ?? 0).toString().formatPrice(),
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: MealTripsFontSizes.size14,
                        color: MealTripsColors.darkGreenBgColor
                      )
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Gap(10),

          GestureDetector(
            onTap: ()async{              
              MealTripsHelperFunctions.toggleABooleanProvider(
                provider: globalBooleanProvider(topping.images?.first ?? ''),
                context: context
              );
              
              if(context.mounted){
                MealTripsHelperFunctions.selectOrUnselectToppingToBeAddedToAProduct(
                  context: context, topping: topping
                );
              }
            },
            child: MealTripsCustomContainer(
              padding: const EdgeInsets.fromLTRB(15, 5, 15, 5),
              radius: 20,
              color: MealTripsColors.darkGreenBgColor,
              child: Consumer(
                builder: (_, ref, __) {
                  final isSelected = ref.watch(globalBooleanProvider(topping.images?.first ?? '')) ?? false;
                  return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                    condition: isSelected, duration: 500,
                    secondChild: Icon(
                      Icons.check_circle_outline_rounded,
                      color: MealTripsColors.white,
                    ),
                    firstChild: Text(
                      MealTripsOtherStrings.ADD,
                      style: Theme.of(context).textTheme.bodyLarge
                    ),
                  );
                }
              ),
            ),
          )
        ],
      ),
    );
  }
}