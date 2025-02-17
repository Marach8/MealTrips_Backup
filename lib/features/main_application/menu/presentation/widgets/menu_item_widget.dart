import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMenuItemWidget extends StatelessWidget {
  final String imagePath, name, desc, price, id;
  final bool isTopping;
  final int? isFree;
  final String? productType;
  final CategoryData? category;
  final List<ComboItem>? combos;
  const MealTripsMenuItemWidget(
      {super.key,
      required this.imagePath,
      required this.name,
      required this.desc,
      required this.price,
      required this.id,
      this.productType,
      this.isFree,
      this.category,
      this.combos,
      this.isTopping = false});

  @override
  Widget build(context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MealTripsCustomContainer(
          clipBehavior: Clip.hardEdge,
          radius: 5,
          height: 65.h,
          width: 65.h,
          color: MealTripsColors.darkGreenBgColor,
          child: MealTripsImageLoaderWidget(
            imagePath: imagePath,
            boxFit: BoxFit.cover,
          ),
        ),
        Gap(10.h),
        Expanded(
          child: SizedBox(
            height: 65.h,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: MealTripsFontSizes.size14,
                      color: MealTripsColors.lightBlack1),
                ),
                Text(desc,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: MealTripsFontSizes.size12,
                          color: MealTripsColors.lightDark3,
                        )),
                (isTopping && (isFree == 1))
                    ? MealTripsCustomContainer(
                        border: Border.all(color: MealTripsColors.brandrange),
                        radius: 2,
                        padding: const EdgeInsets.all(0.5),
                        child: Text(MealTripsOtherStrings.FREE,
                            style: Theme.of(context)
                                .textTheme
                                .displayLarge
                                ?.copyWith(
                                    fontSize: MealTripsFontSizes.size14,
                                    color: MealTripsColors.brandOrange)),
                      )
                    : Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const MealTripsImageLoaderWidget(
                            imagePath: MealTripsImageStrings.NAIRA_ICON_ORANGE,
                            height: 14,
                          ),
                          Text(price.formatPrice(),
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge
                                  ?.copyWith(
                                      fontSize: MealTripsFontSizes.size14,
                                      color: MealTripsColors.brandrange)),
                        ],
                      ),
              ],
            ),
          ),
        ),
        Gap(10.w),
        SizedBox(
          height: 65.h,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Consumer(builder: (_, ref, __) {
                final isLoading = ref.watch(globalBooleanProvider(id)) ?? false;

                int? switchState;
                bool isActive;

                if (isTopping) {
                  final toppingsData =
                      ref.read(menuProvider.notifier).getVendorToppings;
                  final toggledTopping =
                      toppingsData?.firstWhere((topping) => topping.id == id);
                  switchState = toggledTopping?.isActive;
                } else {
                  final productsData =
                      ref.read(menuProvider.notifier).getVendorProducts;
                  final toggledProduct =
                      productsData?.firstWhere((product) => product.id == id);
                  switchState = toggledProduct?.isActive;
                }

                switchState == 1 ? isActive = true : isActive = false;

                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: isLoading,
                  duration: 500,
                  secondChild: Padding(
                    padding: const EdgeInsets.all(10),
                    child: MealTripsLoadingIndicatorWidget(
                      size: 15.r,
                      color: MealTripsColors.brandGreen,
                    ),
                  ),
                  firstChild: MealTripsCustomSwitchWidget(
                    value: isTopping ? isActive : isActive,
                    onChanged: (value) async {
                      GenericResponseModel? response;
                      //We are dealing with toppings
                      if (isTopping) {
                        response = await ref
                            .read(menuProvider.notifier)
                            .activateOrDeactivateTopping(id);
                      }
                      //We are dealing with products
                      else {
                        if (value) {
                          response = await ref
                              .read(menuProvider.notifier)
                              .activateAProduct(id);
                        } else {
                          response = await ref
                              .read(menuProvider.notifier)
                              .deActivateAProduct(id);
                        }
                      }

                      if (!response.isSuccessful!) {
                        showSuccessOrFailureNotification(response: response);
                      }
                    },
                  ),
                );
              }),
              const Spacer(),
              GestureDetector(
                onTap: () {
                  if (isTopping) {
                    MealTripsHelperFunctions.setAProvider(
                        provider: globalStringProvider(
                            MealTripsOtherStrings.FREE_TOPPING),
                        value: isFree == 1 ? 'True' : 'False',
                        context: context);
                    context.pushNamed(MealTripsRoutes.EDIT_TOPPINGS,
                        extra: ToppingModel(
                            name: name,
                            price: int.tryParse(price),
                            description: desc,
                            images: [imagePath],
                            id: id,
                            isFree: isFree));
                  } else {
                    final ref = MealTripsHelperFunctions.getRef(context);
                    final categories = ref
                        .read(businesDetailsProvider.notifier)
                        .getActiveCategories;
                    if ((categories ?? []).isEmpty) {
                      ref
                          .read(businesDetailsProvider.notifier)
                          .fetchProductCategories();
                    }

                    MealTripsHelperFunctions.setAProvider(
                        provider: globalStringProvider(
                            MealTripsOtherStrings.SELECT_PRODUCT_TYPE),
                        value: productType,
                        context: context);
                    MealTripsHelperFunctions.setAProvider(
                        provider: globalObjectProvider(
                            MealTripsOtherStrings.SELECT_PRODUCT_CAT),
                        value: category,
                        context: context);
                    MealTripsHelperFunctions.setAProvider(
                        provider: globalStringProvider(
                            MealTripsOtherStrings.SELECT_PRODUCT_CAT),
                        value: category?.categoryName,
                        context: context);
                    if (productType?.toLowerCase() == 'combo') {
                      ref.read(comboProvider).populateItems(combos ?? []);
                    }

                    ref.invalidate(
                        globalObjectProvider(MealTripsOtherStrings.TOPPINGS));
                    context.pushNamed(MealTripsRoutes.EDIT_PRODUCT,
                        extra: ProductModel(
                            name: name,
                            price: int.tryParse(price),
                            description: desc,
                            images: [imagePath],
                            type: productType,
                            id: id,
                            category: category));
                  }
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 5),
                  child: Text(
                    MealTripsOtherStrings.EDIT,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: MealTripsColors.lightBlue),
                  ),
                ),
              )
            ],
          ),
        )
      ],
    );
  }
}
