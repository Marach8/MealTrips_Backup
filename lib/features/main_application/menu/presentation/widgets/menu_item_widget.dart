import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMenuItemWidget extends StatelessWidget {
  final String imagePath, name, desc, price, id;
  final bool isTopping;
  final bool? isFree;
  final String? productType;
  final CategoryModel? category;
  const MealTripsMenuItemWidget({
    super.key,
    required this.imagePath,
    required this.name,
    required this.desc,
    required this.price,
    required this.id,
    this.productType,
    this.isFree,
    this.category,
    this.isTopping = false
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MealTripsCustomContainer(
            clipBehavior: Clip.hardEdge,
            radius: 5, height: 64.h, width: 64.h,
            color: MealTripsColors.darkGreenBgColor,
            child: MealTripsImageLoaderWidget(
              imagePath: imagePath, boxFit: BoxFit.fill,
            ),
          ),
          Gap(10.h),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            name,
                            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size14
                            ),
                          ),
                          Gap(5.h),
                          Text(
                            desc,
                            style: Theme.of(context).textTheme.bodySmall
                          ),
                        ],
                      ),
                    ),
                    Gap(10.h),

                    Consumer(
                      builder: (_, ref, __) {
                        final isLoading = ref.watch(globalBooleanProvider(id)) ?? false;

                        String? switchState;
                        bool isActive;

                        if(isTopping){
                          final toppingsData = ref.read(menuProvider.notifier).getVendorToppings;
                          final toggledTopping = toppingsData?.data?.toppings?.firstWhere(
                            (topping) => topping.id == id
                          );
                          switchState = toggledTopping?.isActive;
                        }
                        else{
                          final productsData = ref.read(menuProvider.notifier).getVendorProducts;
                          final toggledProduct = productsData?.data?.data?.firstWhere(
                            (product) => product.id == id
                          );
                          switchState = toggledProduct?.isActive;
                        }

                        switchState == 1.toString() ? isActive = true : isActive = false;

                        return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                          condition: isLoading, duration: 500,
                          secondChild: Padding(
                            padding: const EdgeInsets.all(10),
                            child: MealTripsLoadingIndicatorWidget(
                              size: 20, color: MealTripsColors.vendorSideBgColor,
                            ),
                          ),
                          firstChild: MealTripsCustomSwitchWidget(
                            value: isTopping ? !isActive : isActive,
                            onChanged: (value) async{
                              GenericResponseModel? response;                            
                              //We are dealing with toppings
                              if(isTopping){
                                response = await ref.read(menuProvider.notifier).activateOrDeactivateTopping(id);
                              }
                              //We are dealing with products
                              else{
                                if(value){
                                  response = await ref.read(menuProvider.notifier).activateAProduct(id);
                                }
                                else{
                                  response = await ref.read(menuProvider.notifier).deActivateAProduct(id);                                  
                                }
                              }
                              
                              if(context.mounted && !response.isSuccessful!){
                                await showSuccessOrFailureNotification(context: context, response: response);
                              }
                            },
                          ),
                        );
                      }
                    ),
                  ],
                ),
      
                Gap(5.h),
            
                Row(
                  children: [
                    Text(
                      MealTripsOtherStrings.N + price,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontSize: MealTripsFontSizes.size14,
                        color: MealTripsColors.brandOrange
                      )
                    ),
                    const Spacer(),
                    MealTripsCustomContainer(
                      onTap: (){
                        if(isTopping){
                          context.pushNamed(
                            MealTripsRoutes.EDIT_TOPPINGS,
                            extra: ToppingModel(
                              name: name,
                              price: price,
                              description: desc,
                              image: imagePath,
                              id: id,
                              isFree: isFree
                            )
                          );
                        } 
                        else{
                          context.pushNamed(
                            MealTripsRoutes.EDIT_PRODUCT,
                            extra: ProductModel(
                              name: name,
                              price: int.tryParse(price),
                              description: desc,
                              images: [imagePath],
                              type: productType,
                              id: id,
                              category: category
                            )
                          );
                        }
                      },
                      radius: 2, 
                      border: Border.all(
                        width: 0.2,
                        color: MealTripsColors.darkGreenBgColor
                      ),
                      padding: const EdgeInsets.only(right: 5, left: 5),
                      child: Text(
                        MealTripsOtherStrings.EDIT,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}