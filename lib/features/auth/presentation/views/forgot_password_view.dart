import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsForgotPasswordScreen extends HookWidget {
  const MealTripsForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final emailController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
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
          padding: const EdgeInsets.symmetric(horizontal: 15),
          onPressed: (){
            context.pushNamed(MealTripsRouteStrings.CHECK_UR_MAIL);
          },
          buttonTitle: MealTripsOtherStrings.RESET_PSWRD,
        ),
      ),
    );
  }
}