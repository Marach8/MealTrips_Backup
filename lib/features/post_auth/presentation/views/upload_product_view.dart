import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsUploadMealsScreen extends HookConsumerWidget {
  final String businessType;
  const MealTripsUploadMealsScreen({
    super.key,
    required this.businessType
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productNameController = useTextEditingController();
    final productDescController = useTextEditingController();
    final priceController = useTextEditingController();

    final includeToppings = businessType == MealTripsOtherStrings.RESTAURANT;

    final categoriesData = ref.read(businesDetailsProvider.notifier).getProductsData ?? [];

    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    final validator = Validator();
    final formKey = GlobalKey<FormState>();
    
    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrow(
            titleText: MealTripsOtherStrings.UPLOAD_PRODUCT,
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
                      child: Consumer(
                        builder: (_, ref, __) {
                          final imageFile = ref.watch(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));
                          return MealTripsCustomContainer(
                            radius: 6,
                            clipBehavior: Clip.hardEdge,
                            width: 178, height: 169,
                            color: MealTripsColors.uploadProductBgColor,
                            child: imageFile == null ? const SizedBox()
                              : FittedBox( fit: BoxFit.fill, child: Image.file(imageFile)
                              )
                          );
                        }
                      ),
                    ),
                    Gap(10.h),
                      
                    Align(
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () async => await MealTripsHelperFunctions.pickImage(context),
                        child: MealTripsCustomContainer(
                          radius: 6,
                          width: 178, height: 48,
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
                                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontSize: MealTripsFontSizes.size14
                                ),
                              )
                            ],
                          )
                        ),
                      ),
                    ),
                      
                    Gap(30.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRODUCT_NAME),
                    MealTripsTextFieldWidget(
                      controller: productNameController,
                      hintText: MealTripsOtherStrings.SAMPLE_PRODUCT_NAME,
                      validator: (text) => validator.validateField(textString: text,),
                    ),
                      
                    Consumer(
                      builder: (_, ref, __) {
                        final uploadAsTopping = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING));
                        final hideAddToppings = includeToppings && !(uploadAsTopping ?? false);

                        return MealTripsAnimatedCrossFadeWidget(
                          condition: hideAddToppings,
                          secondChild: const SizedBox.shrink(),
                          firstChild: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Gap(40.h),
                              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRODUCT_CATEGORY),
                              MealtripsCategoriesSelectionFieldWidget(
                                populatingData: categoriesData,
                                providerIdentity: MealTripsOtherStrings.SELECT_PRODUCT_CAT,
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                      
                    Gap(40.h),
                      
                    Consumer(
                      builder: (_, ref, __) {
                        final uploadAsTopping = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING));
                        final hideAddToppings = includeToppings && !(uploadAsTopping ?? false);

                        return MealTripsAnimatedCrossFadeWidget(
                          condition: hideAddToppings,
                          secondChild: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.IS_TOPPING_FREE),
                              MealtripsCustomStringsSelectionFieldWidget(
                                populatingData: ['True', 'False'],
                                providerIdentity: MealTripsOtherStrings.FREE_TOPPING,
                              ),
                            ],
                          ),
                          firstChild: const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRODUCT_TYPE),
                              MealtripsCustomStringsSelectionFieldWidget(
                                populatingData: ['Single', 'Combo'],
                                providerIdentity: MealTripsOtherStrings.SELECT_PRODUCT_TYPE,
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                    
                      
                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.DESCRIPTION),
                    MealTripsTextFieldWidget(
                      maxLines: 5,
                     // maxLength: 500,
                      controller: productDescController,
                      hintText: MealTripsOtherStrings.SAMPLE_MEAL_DESC,
                      validator: (text) => validator.validateField(textString: text,),
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        MealTripsOtherStrings.MAX_500_CHAR,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: MealTripsFontWeights.regular
                        )
                      ),
                    ),
                      
                    Gap(20.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PRICE),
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

                    Gap(25.h),
                      
                    includeToppings ? Text(
                      MealTripsOtherStrings.UPLOAD_MEAL_AS_TOPPING,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: MealTripsColors.black
                      ),
                    ) : const SizedBox.shrink(),
                    Gap(10.h),
                    includeToppings ? const MealTripsRowOfCheckBoxAndText(
                      identity: MealTripsOtherStrings.UPLOAD_AS_TOPPING,
                    ) : const SizedBox.shrink(),
                    
                      
                    Consumer(
                      builder: (_, ref, __) {
                        final uploadAsTopping = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING));
                        final showAddToppings = includeToppings && !(uploadAsTopping ?? false);

                        return MealTripsAnimatedAlignWidget(
                          condition: showAddToppings,
                          startAlignment: Alignment.centerRight,
                          endAlignment: const Alignment(4, 0),
                          child:GestureDetector(
                            onTap: ()async{
                              final toppings = ref.read(menuProvider.notifier).getVendorToppings;
                              if(toppings == null){
                                await showSuccessOrFailureNotification(
                                  context: context,
                                  response: GenericResponseModel(
                                    isSuccessful: false,
                                    responseMessage: MealTripsOtherStrings.NO_AVAILABLE_TOPPINGS
                                  )
                                );
                              }
                              else{
                                if(context.mounted){
                                  context.pushNamed(
                                    MealTripsRoutes.VENDOR_TOPPINGS, 
                                    extra: toppings
                                  );
                                }
                              }
                            },
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add_circle_outline_rounded, size: 20,
                                  color: MealTripsColors.darkGreenBgColor,
                                ),
                                Text(
                                  MealTripsOtherStrings.ADD_TOPPINGS,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: MealTripsColors.darkGreenBgColor
                                  ),
                                )
                              ],
                            ),
                          ),
                        );
                      }
                    ),
                    const Gap(200),
                  ],
                ),
              ),
            ),
          ),
        
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
              onPressed: () async{
                final uploadAsTopping = ref.read(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_AS_TOPPING));
                final categoryData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT));
                final productType = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_TYPE));
                final pickedImage = ref.read(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));
                final isFree = ref.read(globalStringProvider(MealTripsOtherStrings.FREE_TOPPING));

                final isComingFromMainApp = await ref.read(robinStorageProvider).getObject(
                  MealTripsRoutes.UPLOAD_PRODUCT,
                ) as bool?;
                
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  if(pickedImage != null){
                    if(uploadAsTopping ?? false){
                      //Vendor wants to upload a topping
                      if(isFree.isNotEmpty){
                        final response = await ref.read(businesDetailsProvider.notifier).addATopping(
                          pickedImage: pickedImage,
                          productName: productNameController.text.trim(),
                          productDesc: productDescController.text.trim(),
                          isFree: isFree,
                          price: priceController.text.trim(),
                        );
                        if(context.mounted){
                          await showSuccessOrFailureNotification(context: context, response: response);
                          if(response.isSuccessful! && context.mounted){
                            productDescController.clear();
                            productNameController.clear();
                            priceController.clear();

                            if(!(isComingFromMainApp ?? false)){
                              context.goNamed(MealTripsRoutes.HOME);
                            }
                          }
                        }
                      }
                      else{
                        if(context.mounted){
                          await showSuccessOrFailureNotification(
                            context: context,
                            response: GenericResponseModel(
                              isSuccessful: false,
                              responseMessage: MealTripsOtherStrings.CHOOSE_IF_FREE
                            )
                          );
                        }
                      }
                    }
                    
                    //Vendor wants to upload a meal
                    else{
                      if(productType.isNotEmpty && categoryData != null){
                        final response = await ref.read(businesDetailsProvider.notifier).addAProduct(
                          pickedImage: pickedImage,
                          price: priceController.text.trim(),
                          productDesc: productDescController.text.trim(),
                          productName: productNameController.text.trim(),
                        );

                        if(context.mounted){
                          await showSuccessOrFailureNotification(context: context, response: response);
                          if(response.isSuccessful! && context.mounted){
                            productDescController.clear();
                            productNameController.clear();
                            priceController.clear();

                            if(!(isComingFromMainApp ?? false)){
                              context.goNamed(MealTripsRoutes.HOME);
                            }
                          }
                        }
                      } 
                      else{
                        if(context.mounted){
                          await showSuccessOrFailureNotification(
                            context: context,
                            response: GenericResponseModel(
                              isSuccessful: false,
                              responseMessage: MealTripsOtherStrings.CHOOSE_TYPE_ND_CATEGORY
                            )
                          );
                        }
                      }                       
                    }                    
                  }
                  
                  else{
                    if(context.mounted){
                      await showSuccessOrFailureNotification(
                        context: context,
                        response: GenericResponseModel(
                          isSuccessful: false,
                          responseMessage: MealTripsOtherStrings.CHOOSE_IMAGE_2_UPLOAD
                        )
                      );
                    }
                  }
                }
              },
              showLoading: isLoading,
              buttonTitle: MealTripsOtherStrings.POST_PRODUCT,
            ),
          ),
        ),
      ),
    );
  }
}
