import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCreateNewVoucherScreen extends HookWidget {
  const MealTripsCreateNewVoucherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final nameCntlr = useTextEditingController();
    final descCntrl = useTextEditingController();
    final valueCntrl = useTextEditingController();
    final usageCntrl = useTextEditingController();
    final expiryDateCntrl = useTextEditingController();

    final validator = Validator();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.CREATE_VOUCHER,),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(15),
          physics: const BouncingScrollPhysics(),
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
              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.VALUE),
              MealTripsTextFieldWidget(
                controller: valueCntrl,
                validator: (value) => validator.validateField(textString: value),
                hintText: MealTripsOtherStrings.SAMPLE_VALUE,
              ),

              Gap(20.h),
              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.USAGE),
              MealTripsTextFieldWidget(
                controller: usageCntrl,
                validator: (value) => validator.validateInteger(value),
                hintText: MealTripsOtherStrings.SAMPLE_USAGE,
              ),

              Gap(20.h),
              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.EXPIRY_DATE),
              MealTripsTextFieldWidget(
                controller: expiryDateCntrl,
                validator: (value) => validator.validateField(textString: value),
                hintText: MealTripsOtherStrings.EMPTY_STRING,
                prefixIcon: const Icon(Iconsax.calendar),
              ),

              Gap(20.h),
              Text(
                MealTripsOtherStrings.ELIGIBILITY,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.brandBlack,
                ),
              ),

              Gap(10.h),
              Consumer(
                builder: (_, ref, __) {
                  final groupValue = ref.watch(globalIntProvider(MealTripsOtherStrings.BIZ_TYPE));                        
                  MealTripsHelperFunctions.setBusinessType(
                    context: context,
                    businessType: MealTripsOtherStrings.RESTAURANT
                  );
                  
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: listOfBizTypes.asMap().entries.map(
                      (bizType){
                        final isSelected = bizType.key == groupValue;
                        return GestureDetector(
                          onTap: (){
                            ref.read(
                              globalIntProvider(MealTripsOtherStrings.BIZ_TYPE).notifier
                            ).state = bizType.key;
    
                            MealTripsHelperFunctions.setBusinessType(
                              context: context,
                              businessType: bizType.value
                            );
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              MealTripsCustomContainer(
                                boxShape: BoxShape.circle,
                                height: 15, width: 15,
                                padding: const EdgeInsets.all(3),
                                border: Border.all(
                                  color: isSelected ? MealTripsColors.vendorSideBgColor
                                    : MealTripsColors.radioBttnColor,
                                  strokeAlign: 3
                                ),
                                color: isSelected ? MealTripsColors.vendorSideBgColor
                                  : MealTripsColors.radioBttnColor,
                                child: const SizedBox.shrink(),
                              ),
                              const Gap(5),
                              Text(
                                bizType.value,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: MealTripsColors.brandBlack,
                                ),
                              )
                            ],
                          ),
                        );
                      }
                    ).toList()
                  );
                }
              ),
            ],
          ),
        ),
        bottomSheet: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: MealTripsElevatedButtonWidget(
            onPressed: () => context.pushNamed(MealTripsRoutes.VOUCHER_SUCCESS),
            buttonTitle: MealTripsOtherStrings.CREATE_VOUCHER,
          ),
        ),
      ),
    );
  }
}