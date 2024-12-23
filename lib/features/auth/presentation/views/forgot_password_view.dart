import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsForgotPasswordScreen extends HookConsumerWidget {
  const MealTripsForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final forgotPasswordState = ref.watch(forgotPasswordProvider);
    final isLoading = forgotPasswordState is AsyncLoading;

    final validator = Validator();
    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: AbsorbPointer(
        absorbing: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
            text: MealTripsOtherStrings.RESET_PSWRD,            
          ),
          
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      MealTripsOtherStrings.FORGOT_PSWRD,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: MealTripsFontWeights.bold,
                        color: MealTripsColors.darkGreen
                      ),
                    ),
                    Text(
                      MealTripsOtherStrings.ENTER_EMAIL_TO_PROCEED,
                      maxLines: 10,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MealTripsColors.lightDark
                      ),
                    ),
                    Gap(25.h),
                        
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.VENDOR_EMAIL),
                    MealTripsTextFieldWidget(
                      controller: emailController,
                      validator: (text) => validator.validateField(textString: text),
                      hintText: MealTripsOtherStrings.SAMPLE_EMAIL,
                    ),
                  ],
                ),
              ),
            ),
          ),
        
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: () async{
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  final response = await ref.read(forgotPasswordProvider.notifier).sendForgotPasswordVerificationCode(
                    email: emailController.text
                  );
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                  else if(context.mounted){
                    context.pushNamed(
                      MealTripsRoutes.CHECK_UR_MAIL,
                      extra: emailController.text
                    );
                  }
                }
              },
              buttonTitle: MealTripsOtherStrings.CONTINUE,
            ),
          ),
        ),
      ),
    );
  }
}