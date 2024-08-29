import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsForgotPasswordScreen extends HookConsumerWidget {
  const MealTripsForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final emailController = useTextEditingController();
    final forgotPasswordState = ref.watch(forgotPasswordProvider);
    final isLoading = forgotPasswordState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: AbsorbPointer(
        absorbing: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
            text: MealTripsOtherStrings.FORGOT_PSWRD,
          ),
          
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MealTripsOtherStrings.FORGOT_PSWRD,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    MealTripsOtherStrings.ENTER_EMAIL_FOR_RESET_INSTRCTN,
                    maxLines: 10,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  Gap(25.h),
          
                  const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.EMAIL),
                  MealTripsTextFieldWidget(
                    controller: emailController,
                    hintText: MealTripsOtherStrings.SAMPLE_EMAIL,
                  ),
                ],
              ),
            ),
          ),
        
          bottomSheet: MealTripsElevatedButtonWidget(
            margin: const EdgeInsets.only(bottom: 10),
            showLoading: isLoading,
            padding: const EdgeInsets.symmetric(horizontal: 15),
            onPressed: () async => await ref.read(forgotPasswordProvider.notifier).sendForgotPasswordVerificationCode(
              context: context,
              email: emailController.text
            ),
            buttonTitle: MealTripsOtherStrings.RESET_PSWRD,
          ),
        ),
      ),
    );
  }
}