import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsChangePasswordScreen extends HookConsumerWidget {
  final String userEmail, code;
  const MealTripsChangePasswordScreen({
    super.key,
    required this.userEmail,
    required this.code
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final confirmPswrdController = useTextEditingController();
    final passwrdController = useTextEditingController();

    const newPswrd = MealTripsOtherStrings.PASSWORD + MealTripsOtherStrings.CHANGE_PSWRD;
    const newConfirmPswrd = MealTripsOtherStrings.CONFIRM_PSWRD + MealTripsOtherStrings.CHANGE_PSWRD;

    final validator = Validator();
    final formKey = GlobalKey<FormState>();

    final resetPasswordState = ref.watch(resetPasswordProvider);
    final isLoading = resetPasswordState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: AbsorbPointer(
        absorbing: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
            text: MealTripsOtherStrings.CHANGE_PSWRD,
          ),
          
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PASSWORD),
                    Consumer(
                      builder: (_, ref, __) {
                        final hidePassword = ref.watch(globalBooleanProvider(newPswrd)) ?? true;
                        return MealTripsTextFieldWidget(
                          controller: passwrdController,
                          obscureText: hidePassword,
                          validator: (text) => validator.validateField(
                            textString: text,
                            specialPasswordCheck: true
                          ),
                          hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                          suffixIcon: const MealTripsTextFieldVisibilityWidget(suffixIdentity: newPswrd,)
                        );
                      }
                    ),
                    
                    Gap(20.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CONFIRM_PSWRD),
                    Consumer(
                      builder: (_, ref, __) {
                        final hidePassword = ref.watch(globalBooleanProvider(newConfirmPswrd)) ?? true;
                        return MealTripsTextFieldWidget(
                          controller: confirmPswrdController ,
                          obscureText: hidePassword,
                          validator: (text) => validator.validateField(textString: text),
                          hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                          suffixIcon: const MealTripsTextFieldVisibilityWidget(suffixIdentity: newConfirmPswrd)
                        );
                      }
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
                  final response = await ref.read(resetPasswordProvider.notifier).resetPassword(
                    email: userEmail,
                    code: code,
                    password: passwrdController.text,
                    confirmPassword: confirmPswrdController.text,
                  );
            
                  if(context.mounted){
                    await showSuccessOrFailureNotification(context: context, response: response);
                    if(context.mounted && response.isSuccessful!){
                      context.pushNamed(MealTripsRoutes.RESET_PSWRD_SUCCESS);
                    }
                  }
                }
              },
              buttonTitle: MealTripsOtherStrings.RESET_PSWRD,
            ),
          ),
        ),
      ),
    );
  }
}