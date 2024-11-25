import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsComboAndSingleItemsWidget extends ConsumerWidget {
  final bool showCombos;
  const MealTripsComboAndSingleItemsWidget({
    super.key,
    this.showCombos = false
  });

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_PRODUCT));
    //This is just to call the build method and get the latest products on line 24 after deletion
    ref.watch(globalBooleanProvider(MealTripsRequestUrlStrings.DELETE_PRODUCT));
    
    if(isLoading ?? false){
      return Center(
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.brandPurple,
        ),
      );
    }

    final productsData = ref.read(menuProvider.notifier).getVendorProducts;
    if(productsData == null){
      return  MealTripsRefreshWidget(
        onRefresh: () async{
          final response = await ref.read(menuProvider.notifier).getAllProducts();
          if(!response.isSuccessful!){
            showSuccessOrFailureNotification(response: response);
          }
        }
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

    if((productsToShow ?? []).isEmpty){
      return MealTripsProductsEmptyStateWidget(
        item: showCombos ? MealTripsOtherStrings.COMBO : MealTripsOtherStrings.SINGLE
      );
    }

    return Column(
      children: (productsToShow ?? []).map(
        (product) {
          return Consumer(
            builder: (_, ref, __) {
              final id = '${product.id}${MealTripsRequestUrlStrings.DELETE_PRODUCT}';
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

              return Padding(
                padding: EdgeInsets.only(bottom: 20.h),
                child: Dismissible(
                  key: ValueKey(product.id),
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
                  onDismissed: (_)async{
                    final response = await ref.read(menuProvider.notifier).deleteAProduct(product.id ?? '');
                    if(!response.isSuccessful!){
                      showSuccessOrFailureNotification(response: response);
                    }
                  },
                  confirmDismiss: (_) async => await showConfirmDeletionDialog(
                    context: context,
                    itemToDelete: product.name ?? ''
                  ),
                  child: MealTripsMenuItemWidget(
                    id: product.id ?? '',
                    name: product.name ?? '',
                    price: (product.price ?? 0).toString(),
                    desc: product.description ?? '',
                    imagePath: product.images?.first ?? '',
                    productType: product.type,
                    category: product.category
                  ),
                ),
              );
            }
          );
        }
      ).toList()
    );
  }
}
