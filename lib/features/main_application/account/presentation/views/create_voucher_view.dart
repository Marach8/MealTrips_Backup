import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCreateNewVoucherScreen extends HookConsumerWidget {
  const MealTripsCreateNewVoucherScreen({super.key});

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(accountProvider) is AsyncLoading;

    final nameCntlr = useTextEditingController();
    final descCntrl = useTextEditingController();
    final couponCodeCntrl = useTextEditingController();
    final usersEmailCntrl = useTextEditingController();
    final usageCntrl = useTextEditingController();
    final amountCntrl = useTextEditingController();
    final expiryDateCntrl = useTextEditingController();
    
    final data = ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
    final categoriesData = List<CategoryData>.from(data);
    if(categoriesData.length != 12){
      categoriesData.insert(
        0,
        CategoryData(
          id: 0, uuid: '', isActive: true,
          categoryName: MealTripsOtherStrings.ALL,
          categoryDescription: '',
        )
      );
    }

    usersEmailCntrl.addListener(
      (){
        if(usersEmailCntrl.text.isEmpty){
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ADD));
        }
        else{
          MealTripsHelperFunctions.setAProvider(
            provider: globalBooleanProvider(MealTripsOtherStrings.ADD),
            value: true, widgetRef: ref
          );
        }
      }
    );

    final validator = Validator();
    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: MealTripsAppBarWithBackArrow(
            titleText: MealTripsOtherStrings.CREATE_VOUCHER,
            additionalTask: (){
              MealTripsHelperFunctions.resetProvidersUsedInCreatingVoucher(ref);
              ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.SELECT_CATEGORIES_4_VOUCHER));
              for(CategoryData i in categoriesData){
                ref.invalidate(globalBooleanProvider(i.categoryName ?? ''));
              }
            }            
          ),
        
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(15),
            physics: const BouncingScrollPhysics(),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MealTripsOtherStrings.CREATE_VOUCHER,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: MealTripsFontWeights.bold
                    ),
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.VOUCHER_NAME),
                  MealTripsTextFieldWidget(
                    controller: nameCntlr,
                    validator: (value) => validator.validateField(textString: value),
                    hintText: MealTripsOtherStrings.SAMPLE_VOUCHER_NAME
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.DESCRIPTION),
                  MealTripsTextFieldWidget(
                    controller: descCntrl,
                    validator: (value) => validator.validateField(textString: value),
                    hintText: MealTripsOtherStrings.DESCRIPTION,
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.COUPON_OPTION),
                  MealTripsCustomStringsDropDownWidget(
                    providerIdentity: MealTripsOtherStrings.COUPON_OPTION,
                    populatingList: listOfCouponOptions,
                    child: const MealtripsCustomStringsSelectionFieldWidget()
                  ),
              
                  Consumer(
                    builder: (_, ref, __) {
                      final selectedCouponOption = ref.watch(
                        globalStringProvider(MealTripsOtherStrings.COUPON_OPTION));
                      final showCouponCodeField = selectedCouponOption == MealTripsOtherStrings.MANUAL;
              
                      return MealTripsAnimatedCrossFadeWidget(
                        condition: showCouponCodeField,
                        secondChild: const SizedBox.shrink(),
                        firstChild: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Gap(20.h),
                            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.COUPON_CODE),
                            Visibility(
                              visible: showCouponCodeField,
                              child: MealTripsTextFieldWidget(
                                controller: couponCodeCntrl,
                                validator: (value) => validator.validateField(textString: value),
                                hintText: MealTripsOtherStrings.SAMPLE_COUPON_CODE,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  ),
              
                  Gap(20.h),
                  Gap(20.h),
                  const MealTripsProductCategoriesWidget2(),
                  const Align(
                    alignment: Alignment.centerRight,
                    child: MealTripsSelectCategoriesWidget(),
                  ),
        
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ELIGIBLE_USERS),
                  MealTripsCustomStringsDropDownWidget(
                    providerIdentity: MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS,
                    populatingList: listOfEligibleUsers,
                    child: const MealtripsCustomStringsSelectionFieldWidget()
                  ),
              
                  Consumer(
                    builder: (_, ref, __) {
                      final selectedUsersOption = ref.watch(
                        globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS));
                      final showUsersEmailField = selectedUsersOption == MealTripsOtherStrings.INDIVIDUALS;
                      
                      final listOfEmails = ref.watch(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL)) as List?;
                      final shouldValidateField = (listOfEmails ?? []).isEmpty;
              
                      return MealTripsAnimatedCrossFadeWidget(
                        condition: showUsersEmailField,
                        secondChild: const SizedBox.shrink(),
                        firstChild: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Gap(20.h),
                            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.USERS_EMAIL),
                            Visibility(
                              visible: showUsersEmailField,
                              child: MealTripsTextFieldWidget(
                                controller: usersEmailCntrl,
                                validator: shouldValidateField ? (value) => validator.validateField(
                                  specialEmailCheck: true,
                                  textString: value
                                ) :  null,
                                hintText: MealTripsOtherStrings.INDIVIDUAL_EMAIL,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                  ),
                  
                  Align(
                    alignment: Alignment.centerRight,
                    child: MealTripsRowOfCounterAddAndClearAllBtnsWidget(usersEmailCntrl: usersEmailCntrl),
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.USAGE),
                  MealTripsTextFieldWidget(
                    controller: usageCntrl,
                    keyBoardType: TextInputType.number,
                    validator: (value) => validator.validateInteger(value),
                    hintText: MealTripsOtherStrings.SAMPLE_USAGE,
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.AMOUNT_TYPE),
                  MealTripsCustomStringsDropDownWidget(
                    providerIdentity: MealTripsOtherStrings.FIXED,
                    populatingList: listOfAmountType,
                    child: const MealtripsCustomStringsSelectionFieldWidget()
                  ),

                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.AMOUNT),
                  Consumer(
                    builder: (_, ref, __) {
                      final selectedAmountType = ref.watch(
                        globalStringProvider(MealTripsOtherStrings.FIXED));
                      final isFixed = selectedAmountType.isEmpty || 
                        selectedAmountType == MealTripsOtherStrings.FIXED;
                      
                      return MealTripsTextFieldWidget(
                        controller: amountCntrl,
                        keyBoardType: TextInputType.number,
                        validator: (value) => validator.validateInteger(value),
                        hintText: isFixed ? 'E.g 700 (N100 to N10,000)' : 'E.g 45 (5% to 100%)'
                      );
                    }
                  ),
              
                  Gap(20.h),
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.EXPIRY_DATE),
                  Consumer(
                    builder: (_, ref, __) {
                      final pickedDate = ref.watch(globalStringProvider(MealTripsOtherStrings.EXPIRY_DATE));
                      if(pickedDate.isNotEmpty){
                        expiryDateCntrl.text = pickedDate;
                      }

                      return MealTripsTextFieldWidget(
                        controller: expiryDateCntrl,
                        validator: (value) => validator.validateExpiryDate(value ?? ''),
                        hintText: 'E.g. 2024-10-12 23:59:50',
                        prefixIcon: GestureDetector(
                          onTap: () => MealTripsHelperFunctions.selectDateTime(context),
                          child: const Padding(
                            padding: EdgeInsets.only(left: 10, right: 10),
                            child: Icon(Iconsax.calendar),
                          ),
                        ),
                      );
                    }
                  ),
                  const Gap(100),
                ],
              ),
            ),
          ),
        
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: ()async{
                final selectedCategoryNames = ref.read(globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS)) as List?;
                final selectedCouponOption = ref.read(globalStringProvider(MealTripsOtherStrings.COUPON_OPTION));
                final autoCoupon = selectedCouponOption == MealTripsOtherStrings.AUTOMATIC;
                final pickedDate = ref.read(globalStringProvider(MealTripsOtherStrings.EXPIRY_DATE));
                
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  if((selectedCategoryNames ?? []).isNotEmpty){
                    final response = await ref.read(accountProvider.notifier).createVoucher(
                      name: nameCntlr.text.trim(),
                      desc: descCntrl.text.trim(),
                      usage: usageCntrl.text.trim(),
                      amount: amountCntrl.text.trim(),
                      expiryDate: expiryDateCntrl.text.trim(),
                      couponCode: autoCoupon ? null : couponCodeCntrl.text.trim()
                    );
                    
                    if(context.mounted && response.isSuccessful!){
                      context.pushNamed(MealTripsRoutes.VOUCHER_SUCCESS);
                    }
                    else{
                      showSuccessOrFailureNotification(response: response);
                    }
                  }

                  else{
                    showSuccessOrFailureNotification(
                      response: GenericResponseModel(
                        isSuccessful: false,
                        responseMessage: MealTripsOtherStrings.MUST_CHOOSE_CATEGORY
                      )
                    );
                  }
                }
              },
              buttonTitle: MealTripsOtherStrings.CREATE_VOUCHER,
            ),
          ),
        ),
      ),
    );
  }
}
