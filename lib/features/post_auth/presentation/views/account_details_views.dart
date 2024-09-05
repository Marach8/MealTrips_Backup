
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessAcctDetailsScreen extends HookConsumerWidget {
  const MealTripsBusinessAcctDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final acctNoController = useTextEditingController();
    final acctNameController = useTextEditingController();
    final bankNameController = useTextEditingController();

    final loginState = ref.watch(loginProvider);
    final isLoading = loginState is AsyncLoading;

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
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NO),
                    MealTripsTextFieldWidget(
                      controller: acctNoController,
                      hintText: '0075911835',
                      validator: (text) => validator.validateField(textString: text,),
                    ),

                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BANK_NAME),
                    MealTripsTextFieldWidget(
                      controller: acctNameController,
                      hintText: 'First Bank',
                      validator: (text) => validator.validateField(textString: text,),
                    ),

                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.ACCT_NAME),
                    MealTripsTextFieldWidget(
                      controller: bankNameController,
                      hintText: 'First Bank',
                      validator: (text) => validator.validateField(textString: text,),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        bottomSheet: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: () async{
                context.goNamed(
                  MealTripsRouteStrings.VENDOR_SUCCESS,
                  extra: [
                    MealTripsOtherStrings.BIZ_DETAILS_UPDATED,
                    MealTripsOtherStrings.CONGRATS_UPLOAD_FIRST_PRODUCT,
                    MealTripsOtherStrings.UPLOAD_PRODUCT,
                    MealTripsRouteStrings.UPLOAD_1ST_PRODUCT
                  ]
                );
                // if(MealTripsHelperFunctions.formIsValidated(formKey)){
                //   await ref.read(loginProvider.notifier).loginUser(
                //     email: bizNameController.text.trim(),
                //     password: passwrdController.text.trim(),
                //     context: context
                //   );
                // }
              },
              buttonTitle: MealTripsOtherStrings.SAVE_DETAILS,
            ),
            const Gap(10),
            MealTripsOutlinedButtonWidget(
              margin: const EdgeInsets.symmetric(horizontal: 15),
              onPressed: () async{},
              borderColor: MealTripsColors.darkGreenBgColor,
              buttonTitle: MealTripsOtherStrings.CONTACT_SUPPORT,
            ),
          ],
        ),
      ),
    );
  }
}