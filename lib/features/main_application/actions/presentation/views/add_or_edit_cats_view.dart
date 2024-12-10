import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAddOrEditCategoryView extends HookConsumerWidget {
  final CategoryData? catData;
  const MealTripsAddOrEditCategoryView({super.key, this.catData});

  @override
  Widget build(context, ref) {
    final catNameCntrlr = useTextEditingController(text: catData?.categoryName);
    final catDescCntrlr = useTextEditingController(text: catData?.categoryDescription);
    final catDiscountCntrlr = useTextEditingController(text: (catData?.discount ?? 0).toString());

    final isLoading = ref.watch(actionsProvider) is AsyncLoading;

    final validator = Validator();
    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(
          titleText: MealTripsOtherStrings.CATEGORIES,
        ),

        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MealTripsOtherStrings.ADD_NEW_CAT,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: MealTripsFontWeights.bold,
                    color: MealTripsColors.darkGreen
                  ),
                ),
                Gap(5.h),
                Text(
                  MealTripsOtherStrings.MY_CATS_DESC,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.veryLightWhite
                  ),
                ),
            
                Gap(30.h),
            
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CAT_NAME),
                MealTripsTextFieldWidget(
                  controller: catNameCntrlr,
                  hintText: MealTripsOtherStrings.ENTER_A_CAT_NAME,
                  validator: (text) => validator.validateField(textString: text),
                ),
                Gap(20.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CAT_DESC),
                MealTripsTextFieldWidget(
                  controller: catDescCntrlr,
                  hintText: MealTripsOtherStrings.CAT_DESC_DESC,
                  validator: (text) => validator.validateField(textString: text),
                ),
                Gap(20.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CAT_DISCOUNT),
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
                  controller: catDiscountCntrlr,
                  hintText: MealTripsOtherStrings.SAMPLE_PRICE,
                  // validator: (text) => validator.validateInteger(text),
                ),
                Gap(20.h),

                catData == null ? const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.IS_ACTIVE) 
                  : const SizedBox.shrink(),
                catData == null ? const MealTripsCustomStringsDropDownWidget(
                  providerIdentity: MealTripsOtherStrings.IS_ACTIVE_DESC,
                  populatingList: ['True', 'False'],
                  child: MealtripsCustomStringsSelectionFieldWidget()
                ) : const SizedBox.shrink(),
                const Gap(100),
              ],
            ),
          ),
        ),

        bottomSheet: Padding(
          padding: const EdgeInsets.fromLTRB(15, 10, 15, 10),
          child: MealTripsElevatedButtonWidget(
            showLoading: isLoading,
            onPressed: () async{
              GenericResponseModel? response = GenericResponseModel(isSuccessful: false, responseMessage: '');
              if(MealTripsHelperFunctions.formIsValidated(formKey)){
                final boolString = ref.read(globalStringProvider(MealTripsOtherStrings.IS_ACTIVE_DESC));
                if(catData == null){
                  if(boolString.isNotEmpty){
                    response = await ref.read(actionsProvider.notifier).addNewCategory(
                      name: catNameCntrlr.text.trim(),
                      desc: catDescCntrlr.text.trim(),
                      discount: catDiscountCntrlr.text.trim(),
                      isActive: bool.tryParse(boolString.toLowerCase())
                    );                  
                  }
                  else{
                    showSuccessOrFailureNotification(
                      response: GenericResponseModel(
                        isSuccessful: false,
                        responseMessage: MealTripsOtherStrings.SELECT_IS_ACTIVE
                      )
                    );
                  }
                }
                else{
                  response = await ref.read(actionsProvider.notifier).editACategory(
                    name: catNameCntrlr.text.trim(),
                    desc: catDescCntrlr.text.trim(),
                    discount: catDiscountCntrlr.text.trim(),
                    catUid: catData?.uuid ?? ''
                  ); 
                }

                showSuccessOrFailureNotification(response: response);
                if(response.isSuccessful!){
                  catDescCntrlr.clear();
                  catNameCntrlr.clear();
                  catDiscountCntrlr.clear();
                  ref.invalidate(globalStringProvider(MealTripsOtherStrings.IS_ACTIVE_DESC));
                }

                if(context.mounted && catData != null){context.pop();}
              }
            },
            buttonTitle: catData == null ? MealTripsOtherStrings.ADD_CAT : MealTripsOtherStrings.EDIT_CAT
          ),
        ),
      ),
    );
  }
}