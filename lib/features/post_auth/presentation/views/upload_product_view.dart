import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsUploadProductScreen extends HookConsumerWidget {
  final String businessType;
  const MealTripsUploadProductScreen({
    super.key,
    required this.businessType
  });

  @override
  Widget build(context, ref) {
    final productNameController = useTextEditingController();
    final productDescController = useTextEditingController();
    final priceController = useTextEditingController();

    final includeToppings = businessType == MealTripsOtherStrings.RESTAURANT.toLowerCase();

    final categoriesData = ref.read(businesDetailsProvider.notifier).getCategoriesData ?? [];

    final isLoading = ref.watch(businesDetailsProvider) is AsyncLoading;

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
                            width: 178.w, height: 169.h,
                            color: MealTripsColors.uploadProductBgColor,
                            child: imageFile == null ? const SizedBox()
                              : FittedBox(fit: BoxFit.cover, child: Image.file(imageFile))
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
                          width: 178.w, height: 48.h,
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

                        return MealTripsAnimatedCrossFadeWidget(
                          condition:  uploadAsTopping ?? false,
                          firstChild: const SizedBox.shrink(),
                          secondChild: Column(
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

                        return MealTripsAnimatedCrossFadeWidget(
                          condition: uploadAsTopping ?? false,
                          firstChild: const Column(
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
                          secondChild: const Column(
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
                              if(toppings == null || (toppings.data?.toppings ?? []).isEmpty){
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
                    const Gap(150)
                    // Consumer(
                    //   builder: (_, ref, __){
                    //     final listOfItems = ref.watch(globalObjectProvider(MealTripsOtherStrings.TOPPINGS)) as List?;
                    //     final removeGap = listOfItems == null || listOfItems.isEmpty;
                    //     return MealTripsCustomContainer(
                    //       height: removeGap ? 150 : 300,
                    //       child: const SizedBox.shrink(),
                    //     );
                    //   },
                    // )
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
                    
                    //Vendor wants to upload a product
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



// class MealTripsShowSelectedToppingsWidget extends ConsumerWidget {
//   const MealTripsShowSelectedToppingsWidget({super.key});

//   @override
//   Widget build(context, ref) {
//     final listOfItems = ref.watch(globalObjectProvider(MealTripsOtherStrings.TOPPINGS)) as List?;
//     List<ToppingModel> selectedToppings = [...(listOfItems ?? [])];

//     return SingleChildScrollView(
//       physics: const BouncingScrollPhysics(),
//       scrollDirection: Axis.horizontal,
//       child: Row(
//         children: selectedToppings.map(
//           (topping){
//             return Consumer(
//               builder: (_, ref, __) {
//                 final isDeselected = ref.watch(globalBooleanProvider(topping.name ?? '')) ?? false;
//                 return MealTripsAnimatedCrossFadeWidget(
//                   condition: isDeselected,
//                   firstChild: const SizedBox.shrink(),
//                   secondChild: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           MealTripsHelperFunctions.setAProvider(
//                             provider: globalBooleanProvider(topping.name ?? ''),
//                             value: true, widgetRef: ref
//                           );
//                           ref.invalidate(globalBooleanProvider(topping.image ?? ''));
//                         },
//                         child: Icon(Icons.cancel_outlined, color: MealTripsColors.redColor),
//                       ),
//                       MealTripsCustomContainer(
//                         height: 200.h, width: 100.w,
//                         child: Image.network(
//                           topping.image ?? '',
//                           loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
//                             return Center(child: child);
//                           },
//                         )
//                       )
//                     ],
//                   ),
//                 );
//               }
//             );
//           }
//         ).toList()
//       ),
//     );
//   }
// }