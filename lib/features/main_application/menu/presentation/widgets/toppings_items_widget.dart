import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsToppingItemsWidget extends ConsumerWidget {
  const MealTripsToppingItemsWidget({
    super.key,
  });

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.VENDOR_TOPPINGS));
    //This is just to call the build method to get the latest toppings on line 22
    ref.watch(globalBooleanProvider(MealTripsOtherStrings.FREE_TOPPING));

    if(isLoading ?? false){
      return Center(
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.vendorSideBgColor,
        ),
      );
    }

    final toppingData = ref.read(menuProvider.notifier).getVendorToppings;
    if(toppingData == null || (toppingData.data?.toppings ?? []).isEmpty){
      return MealTripsRefreshWidget(
        onRefresh: () async{
          final response = await ref.read(menuProvider.notifier).getToppings();
          if(context.mounted && !response.isSuccessful!){
            await showSuccessOrFailureNotification(context: context, response: response);
          }
        }
      );
    }
    
    return Column(
      children: (toppingData.data?.toppings ?? []).map(
        (topping) {
          return Consumer(
            builder: (_, ref, __) {
              final id = '${topping.id}${MealTripsOtherStrings.TOPPINGS}';
              final isLoading = ref.watch(globalBooleanProvider(id)) ?? false;

              if(isLoading){
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    child: MealTripsLoadingIndicatorWidget(
                      color: MealTripsColors.vendorSideBgColor,
                      size: 20,
                    ),
                  ),
                );
              }

              return Dismissible(
                key: ValueKey(topping.id),
                background: MealTripsCustomContainer(
                  radius: 5.r,
                  color: MealTripsColors.redColor,
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Iconsax.trash, color: MealTripsColors.white),
                      Icon(Iconsax.trash, color: MealTripsColors.white),
                    ],
                  ),
                ),
                onDismissed: (_) async{
                  final response = await ref.read(menuProvider.notifier).deleteATopping(topping.id ?? '');
                  if(context.mounted){
                    await showSuccessOrFailureNotification(context: context, response: response);
                  }
                },
                confirmDismiss: (_) async => await showConfirmDeletionDialog(
                  context: context,
                  itemToDelete: topping.name ?? ''
                ),
                child: MealTripsMenuItemWidget(
                  isTopping: true,
                  id: topping.id ?? '',
                  name: topping.name ?? '',
                  price: (topping.price ?? 0).toString(),
                  desc: topping.description ?? '',
                  imagePath: topping.images?.first ?? '',
                  isFree: topping.isFree,
                ),
              );
            }
          );
        }
      ).toList()
    );
  }
}
