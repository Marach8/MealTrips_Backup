import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsToppingItemsWidget extends ConsumerWidget {
  const MealTripsToppingItemsWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.VENDOR_TOPPINGS));
    
    if(isLoading ?? false){
      return Center(
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.vendorSideBgColor,
        ),
      );
    }

    final toppingData = ref.read(menuProvider.notifier).getVendorToppings;
    if(toppingData == null){
      return Center(
        child: GestureDetector(
          onTap: () async{
            final response = await ref.read(menuProvider.notifier).getToppings();
            if(context.mounted && !response.isSuccessful!){
              await showSuccessOrFailureNotification(context: context, response: response);
            }
          },
          child: const Text(MealTripsOtherStrings.REFRESH),
        )
      );
    }
    
    return Column(
      children: (toppingData.data?.toppings ?? []).map(
        (topping) {
          return GestureDetector(
            onTap: () async=>  await ref.read(menuProvider.notifier).getToppings(),
            child: MealTripsMenuItemWidget(
              isTopping: true,
              id: topping.id ?? '',
              name: topping.name ?? '',
              price: topping.price ?? '',
              desc: topping.description ?? '',
              imagePath: topping.image ?? '',
            ),
          );
        }
      ).toList()
    );
  }
}
