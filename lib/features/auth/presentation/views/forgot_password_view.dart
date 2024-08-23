import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsForgotPasswordScreen extends HookWidget {
  const MealTripsForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final emailController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.forgotPaswrd,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MealTripsOtherStrings.forgotPaswrd,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  MealTripsOtherStrings.enterEmailForResetInstructions,
                  maxLines: 10,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                Gap(25.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.email),
                MealTripsTextFieldWidget(
                  controller: emailController,
                  hintText: MealTripsOtherStrings.sampleEmail,
                ),
              ],
            ),
          ),
        ),

        bottomSheet: MealTripsElevatedButtonWidget(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          onPressed: (){
            context.pushNamed(MealTripsRouteStrings.checkYourEmail);
          },
          buttonTitle: MealTripsOtherStrings.resetPassword,
        ),
      ),
    );
  }
}