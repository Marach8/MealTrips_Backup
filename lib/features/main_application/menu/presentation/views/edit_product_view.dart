import 'package:mealtrips_vendor_v2/features/post_auth/presentation/widgets/combo_form.dart';
import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEditProductScreen extends HookConsumerWidget {
  final ProductModel productModel;
  const MealTripsEditProductScreen({super.key, required this.productModel});

  @override
  Widget build(context, ref) {
    final productNameController =
        useTextEditingController(text: productModel.name);
    final productDescController =
        useTextEditingController(text: productModel.description);
    final priceController =
        useTextEditingController(text: productModel.price.toString());

    final isLoading = ref.watch(menuProvider) is AsyncLoading;

    final validator = Validator();
    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: MealTripsAppBarWithBackArrow(
            titleText: '${MealTripsOtherStrings.EDIT} product',
            additionalTask: () =>
                MealTripsHelperFunctions.resetProvidersInTheUploadProductView(
                    ref),
            leadingWidth: 25,
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Consumer(builder: (_, ref, __) {
                        final imageFile = ref.watch(globalImageFileProvider(
                            MealTripsOtherStrings.UPLOAD_IMAGE));
                        return MealTripsCustomContainer(
                            radius: 6,
                            clipBehavior: Clip.hardEdge,
                            width: 178.w,
                            height: 169.h,
                            color: MealTripsColors.uploadProductBgColor,
                            child: imageFile == null
                                ? MealTripsImageLoaderWidget(
                                    imagePath: productModel.images?.first ?? '',
                                    boxFit: BoxFit.cover,
                                  )
                                : FittedBox(
                                    fit: BoxFit.cover,
                                    child: Image.file(imageFile)));
                      }),
                    ),
                    Gap(10.h),
                    Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () async =>
                            await MealTripsHelperFunctions.pickImage(context),
                        child: MealTripsCustomContainer(
                            radius: 6,
                            width: 178.w,
                            height: 48.h,
                            alignment: Alignment.center,
                            color: MealTripsColors.uploadProductBgColor,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const MealTripsImageLoaderWidget(
                                  imagePath: MealTripsImageStrings.UPLOAD_ICON,
                                ),
                                Gap(10.w),
                                Text(
                                  MealTripsOtherStrings.UPLOAD_IMAGE,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium
                                      ?.copyWith(
                                          fontSize: MealTripsFontSizes.size14),
                                )
                              ],
                            )),
                      ),
                    ),
                    Gap(30.h),
                    const MealTripsTextFieldHeaderText(
                        text: MealTripsOtherStrings.PRODUCT_NAME),
                    MealTripsTextFieldWidget(
                      controller: productNameController,
                      hintText: MealTripsOtherStrings.SAMPLE_PRODUCT_NAME,
                      validator: (text) => validator.validateField(
                        textString: text,
                      ),
                    ),
                    Gap(40.h),
                    const MealtripsProductCategoriesWidget1(),
                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(
                        text: MealTripsOtherStrings.DESCRIPTION),
                    MealTripsTextFieldWidget(
                      maxLines: 5,
                      controller: productDescController,
                      hintText: MealTripsOtherStrings.SAMPLE_MEAL_DESC,
                      validator: (text) => validator.validateField(
                        textString: text,
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(MealTripsOtherStrings.MAX_500_CHAR,
                          style: Theme.of(context)
                              .textTheme
                              .labelLarge
                              ?.copyWith(
                                  fontWeight: MealTripsFontWeights.regular)),
                    ),
                    Gap(20.h),
                    const MealTripsTextFieldHeaderText(
                        text: MealTripsOtherStrings.PRICE),
                    MealTripsTextFieldWidget(
                      contentPadding: EdgeInsets.zero,
                      prefixIcon: MealTripsCustomContainer(
                        padding: const EdgeInsets.fromLTRB(20, 13, 20, 13),
                        margin: const EdgeInsets.only(right: 10),
                        color: MealTripsColors.uploadProductBgColor,
                        child: const MealTripsImageLoaderWidget(
                          imagePath: MealTripsImageStrings.NAIRA_ICON,
                        ),
                      ),
                      keyBoardType: TextInputType.number,
                      controller: priceController,
                      hintText: MealTripsOtherStrings.SAMPLE_PRICE,
                      validator: validator.validatePrice,
                    ),
                    const Gap(15),
                    if (productModel.type?.toLowerCase() == 'combo') ...[
                      const ComboForm(),
                    ] else ...[
                      Consumer(builder: (_, ref, __) {
                        return MealTripsAnimatedAlignWidget(
                          condition: true,
                          startAlignment: Alignment.centerRight,
                          endAlignment: const Alignment(4, 0),
                          child: GestureDetector(
                            onTap: () async {
                              final toppings = ref
                                  .read(menuProvider.notifier)
                                  .getVendorToppings;
                              if (toppings == null || toppings.isEmpty) {
                                await showSuccessOrFailureNotification(
                                    response: GenericResponseModel(
                                        isSuccessful: false,
                                        responseMessage: MealTripsOtherStrings
                                            .NO_AVAILABLE_TOPPINGS));
                              } else {
                                if (context.mounted) {
                                  context.pushNamed(
                                      MealTripsRoutes.VENDOR_TOPPINGS,
                                      extra: toppings);
                                }
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add_circle_outline_rounded,
                                  size: 20,
                                  color: MealTripsColors.darkGreenBgColor,
                                ),
                                Text(
                                  MealTripsOtherStrings.ADD_TOPPINGS,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                          color:
                                              MealTripsColors.darkGreenBgColor),
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                    ],
                    const Gap(150),
                  ],
                ),
              ),
            ),
          ),
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
                onPressed: () async {
                  final categoryData = ref.read(globalObjectProvider(
                      MealTripsOtherStrings.SELECT_PRODUCT_CAT));
                  final productType = ref.read(globalStringProvider(
                      MealTripsOtherStrings.SELECT_PRODUCT_TYPE));
                  final pickedImage = ref.read(globalImageFileProvider(
                      MealTripsOtherStrings.UPLOAD_IMAGE));

                  if (MealTripsHelperFunctions.formIsValidated(formKey)) {
                    // if(pickedImage != null){
                    final listOfItems = ref.read(globalObjectProvider(
                        MealTripsOtherStrings.TOPPINGS)) as List?;
                    List<ToppingModel> selectedToppings = [
                      ...(listOfItems ?? [])
                    ];
                    final toppings = selectedToppings
                        .map((selectedTopping) => selectedTopping.id ?? '')
                        .toList();
                    if (productType.isNotEmpty && categoryData != null) {
                      final response = await ref
                          .read(menuProvider.notifier)
                          .editAProduct(
                              pickedImage: pickedImage,
                              price: priceController.text.trim(),
                              productDesc: productDescController.text.trim(),
                              productName: productNameController.text.trim(),
                              productId: productModel.id ?? '',
                              toppings: productType.toLowerCase() == 'combo'
                                  ? null
                                  : toppings,
                              combos: productType.toLowerCase() == 'combo'
                                  ? ref.read(comboProvider).items
                                  : null,
                              imagePath: productModel.images?.first ?? '');
                      if (!response.isSuccessful!) {
                        showSuccessOrFailureNotification(response: response);
                      } else if (context.mounted) {
                        productDescController.clear();
                        productNameController.clear();
                        priceController.clear();
                        context.pop();
                      }
                    } else {
                      showSuccessOrFailureNotification(
                          response: GenericResponseModel(
                              isSuccessful: false,
                              responseMessage: MealTripsOtherStrings
                                  .CHOOSE_TYPE_ND_CATEGORY));
                    }
                  }
                },
                showLoading: isLoading,
                buttonTitle: '${MealTripsOtherStrings.EDIT} product'),
          ),
        ),
      ),
    );
  }
}
