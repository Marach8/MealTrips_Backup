import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPersonalDetailsTabVIew extends StatelessWidget {
  final GlobalKey<FormState> globalKey;
  const MealTripsPersonalDetailsTabVIew({
    super.key,
    required this.globalKey
  });

  @override
  Widget build(BuildContext context) {
    const personalDetails = MealTripsOtherStrings.PERSONAL_DETAILS;
    final validator = Validator();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Form(
        key: globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.VENDOR_ELIPSE),
                Gap(10.w),
                Text(
                  MealTripsOtherStrings.REMOVE,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: MealTripsColors.brandBlack,
                  ),
                ),
                Gap(10.w),
                Text(
                  MealTripsOtherStrings.UPDATE,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: MealTripsColors.vendorSideBgColor,
                    fontWeight: MealTripsFontWeights.bold
                  ),
                ),
              ],
            ),
            
            Gap(20.h),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.FIRST_NAME),
                      MealTripsTextFieldWidget(
                        validator: (value) => validator.validateField(textString: value),
                        controller: TextEditingController(),
                        onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                          provider: globalStringProvider(personalDetails + MealTripsOtherStrings.FIRST_NAME),
                          context: context, value: value
                        ),
                        hintText: MealTripsOtherStrings.SAMPLE_FIRST_NAME
                      ),
                    ],
                  ),
                ),

                Gap(20.w),

                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.LAST_NAME),
                      MealTripsTextFieldWidget(
                        controller: TextEditingController(),
                        validator: (value) => validator.validateField(textString: value),
                        hintText: MealTripsOtherStrings.SAMPLE_LAST_NAME,
                        onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                          provider: globalStringProvider(personalDetails + MealTripsOtherStrings.LAST_NAME),
                          context: context, value: value
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),

            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.USERNAME),
            MealTripsTextFieldWidget(
              controller: TextEditingController(),
              validator: (value) => validator.validateField(textString: value),
              hintText: MealTripsOtherStrings.SAMPLE_USERNAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(personalDetails + MealTripsOtherStrings.USERNAME),
                context: context, value: value
              ),
            ),
                          
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PHONE),
            MealTripsTextFieldWidget(
              contentPadding: EdgeInsets.zero,
              controller: TextEditingController(),
              validator: (value) => validator.validateField(
                textString: value,
                specialNumberCheck: true
              ),
              keyBoardType: TextInputType.number,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(personalDetails + MealTripsOtherStrings.PHONE),
                context: context, value: value
              ),
              prefixIcon: IntrinsicWidth(
                child: AnimatedContainer(
                  height: 43,
                  duration: const Duration(milliseconds: 500),
                  alignment: Alignment.center,
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  margin: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: MealTripsColors.darkGreenBgColor.withOpacity(0.1),
                    borderRadius: BorderRadius.only(
                      bottomLeft: const Radius.circular(3.94).r,
                      topLeft: const Radius.circular(3.94).r,
                    )
                  ),
                  child: Text(
                    '+234',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: MealTripsColors.brandBlack
                    ),
                  ),
                ),
              ),
              hintText: MealTripsOtherStrings.SAMPLE_PHONE_NO,
            ),
        
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NO),
            MealTripsTextFieldWidget(
              controller: TextEditingController(),
              validator: (value) => validator.validateBankAcctNo(value),
              hintText: MealTripsOtherStrings.SAMPLE_PHONE_NO,
              keyBoardType: TextInputType.number,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(personalDetails + MealTripsOtherStrings.ACCT_NO),
                context: context, value: value
              ),
            ),
                          
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BANK_NAME),
            Consumer(
              builder: (_, ref, __) {
                final banksData = ref.read(businesDetailsProvider.notifier).getBanksData ?? [];
                return MealtripsSelectionFieldWidget(
                  dropDownPopulatingData: banksData,
                  providerIdentity: MealTripsOtherStrings.SELECT_BANK,
                );
              }
            ),
                          
            Gap(20.h),
            const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NAME),
            MealTripsTextFieldWidget(
              controller: TextEditingController(),
              validator: (value) => validator.validateField(textString: value),
              hintText: MealTripsOtherStrings.SAMPLE_FULL_NAME,
              onSaved: (value) => MealTripsHelperFunctions.setAProvider(
                provider: globalStringProvider(personalDetails + MealTripsOtherStrings.ACCT_NAME),
                context: context, value: value
              ),
            ),
            Gap(100.h),
          ],
        ),
      ),
    );
  }
}