import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsComboAndSingleItemsWidget extends ConsumerWidget {
  final bool showCombos;
  const MealTripsComboAndSingleItemsWidget({
    super.key,
    this.showCombos = false
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_PRODUCT));
    
    if(isLoading ?? false){
      return Center(
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.vendorSideBgColor,
        ),
      );
    }

    final productsData = ref.read(menuProvider.notifier).getVendorProducts;
    if(productsData == null){
      return Center(
        child: GestureDetector(
          onTap: () async{
            final response = await ref.read(menuProvider.notifier).getAllProducts();
            if(context.mounted && !response.isSuccessful!){
              await showSuccessOrFailureNotification(context: context, response: response);
            }
          },
          child: const Text(MealTripsOtherStrings.REFRESH),
        )
      );
    }

    final productsToShow = productsData.data?.data?.where(
      (product){
        if(showCombos){
          return product.type == MealTripsOtherStrings.COMBO.toLowerCase();
        }
        else{
          return product.type == MealTripsOtherStrings.SINGLE.toLowerCase();
        }
      }
    ).toList();

    return Column(
      children: (productsToShow ?? []).map(
        (product) {
          return MealTripsMenuItemWidget(
            id: product.id ?? '',
            name: product.name ?? '',
            price: (product.price ?? 0).toString(),
            desc: product.description ?? '',
            imagePath: product.images?.first ?? '',
          );
        }
      ).toList()
    );
  }
}
