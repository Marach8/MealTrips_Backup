import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessAcctDetailsScreen extends HookConsumerWidget {
  const MealTripsBusinessAcctDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final acctNoController = useTextEditingController();
    final acctNameController = useTextEditingController();

    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsBusinessDetailsAppbar(),
        
        body: MealTripsAbsorbPointerWidget(
          shouldAbsorb: isLoading,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 3,
                      MealTripsOtherStrings.ACCT_DETAILS,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    Gap(10.h),

                    Text(
                      MealTripsOtherStrings.PROVIDE_ACCT_DETAILS,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),

                    Gap(40.h),
                    
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BANK_NAME),
                    Consumer(
                      builder: (_, ref, __) {
                        final banksData = ref.read(businesDetailsProvider.notifier).getBanksData ?? [];
                        return MealTripsBanksAndLocationDropDown(
                          populatingData: banksData,
                          providerIdentity: MealTripsOtherStrings.SELECT_BANK,
                          child: const MealtripsBanksAndLocationSelectionFieldWidget(),
                        );
                      //   return MealtripsBanksAndLocationSelectionFieldWidget(
                      //     dropDownPopulatingData: banksData,
                      //     providerIdentity: MealTripsOtherStrings.SELECT_BANK,
                      //   );
                      }
                    ),

                    Gap(40.h),
                    
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NAME),
                    MealTripsTextFieldWidget(
                      controller: acctNameController,
                      hintText: 'Ajah Emmanuel Nnanna',
                      validator: (text) => validator.validateField(textString: text,),
                    ),
              
                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NO),
                    MealTripsTextFieldWidget(
                      keyBoardType: TextInputType.number,
                      controller: acctNoController,
                      hintText: '0075911835',
                      validator: validator.validateBankAcctNo
                    ),
                    const Gap(2*kBottomNavigationBarHeight)
                  ],
                ),
              ),
            ),
          ),
        ),

        bottomSheet: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MealTripsElevatedButtonWidget(
                showLoading: isLoading,
                onPressed: () async{
                  final bankData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK));
                  
                  if(MealTripsHelperFunctions.formIsValidated(formKey) && bankData != null){
                    final response = await ref.read(businesDetailsProvider.notifier).completeVendorProfile(
                      accountName: acctNameController.text.trim(),
                      accountNumber: acctNoController.text.trim(),
                      stage: 3
                    );
                    if(!response.isSuccessful!){
                      showSuccessOrFailureNotification(response: response);
                    }
                    else if(context.mounted){
                      await showAccountUnderReviewDialog(context);
                      final businessType = await ref.read(robinStorageProvider).get(
                        MealTripsOtherStrings.BIZ_TYPE,
                      ) as String?;
                      if(context.mounted){
                        context.goNamed(
                          MealTripsRoutes.HOME,
                          extra: businessType
                        );
                      }
                    }
                  }
                  
                  else{
                    if(context.mounted){
                      await showSuccessOrFailureNotification(
                        response: GenericResponseModel(
                          isSuccessful: false,
                          responseMessage: MealTripsOtherStrings.FILL_REQUIRED_INFO
                        )
                      );
                    }
                  }
                },
                buttonTitle: MealTripsOtherStrings.SAVE_DETAILS,
              ),
              const Gap(5),
              MealTripsOutlinedButtonWidget(
                onPressed: () async{},
                borderColor: MealTripsColors.darkGreenBgColor,
                buttonTitle: MealTripsOtherStrings.CONTACT_SUPPORT,
              ),
            ],
          ),
        ),
      ),
    );
  }
}