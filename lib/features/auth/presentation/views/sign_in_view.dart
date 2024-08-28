import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsSignInScreen extends HookWidget {
  const MealTripsSignInScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final emailController = useTextEditingController();
    final passwrdController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.SIGN_IN,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MealTripsOtherStrings.WELCOME_BACK,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                MealTripsTwoTextRichTextWidget(
                  text1: MealTripsOtherStrings.DONT_HAVE_ACCT,
                  text2: MealTripsOtherStrings.CREATE_NEW_ACCT,
                  text2OnTap: (){
                    context.pushNamed(MealTripsRouteStrings.SIGN_UP);
                  },
                  textStyle1: Theme.of(context).textTheme.bodyMedium,
                  textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.selectedIndicatorColor
                  ),
                ),

                Gap(40.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.EMAIL),
                MealTripsTextFieldWidget(
                  controller: emailController,
                  hintText: MealTripsOtherStrings.SAMPLE_EMAIL,
                ),
                Gap(20.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PASSWORD),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.PASSWORD)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: passwrdController,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.PASSWORD)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.PASSWORD).notifier).state = !currentState;
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MealTripsAnimatedCrossFadeWidget(
                            condition: hidePassword,
                            secondChild: Icon(
                              Icons.visibility_off, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                            firstChild: const Icon(Icons.visibility, size: 18,),
                          ),
                        ),
                      ),
                    );
                  }
                ),
                
                Gap(250.h),
                MealTripsElevatedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){
                    showMaterialBannerNotification(
                      context: context,
                      isFailure: false,
                      content: 'Invalid email/password combination',
                    );
                  },
                  buttonTitle: MealTripsOtherStrings.LOGIN,
                ),
                const Gap(5),
                MealTripsOutlinedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){
                    context.pushNamed(MealTripsRouteStrings.VERIFY_LOCATION);
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MealTripsImageLoaderWidget(
                        imagePath: MealTripsImageStrings.GOOGLE_ICON
                      ),
                      Gap(10),
                      Text(MealTripsOtherStrings.CONTINUE_WITH_GOOGLE)
                    ],
                  ),
                ),
                Gap(30.h),
                GestureDetector(
                  onTap: (){
                    context.pushNamed(MealTripsRouteStrings.FORGOT_PSWRD);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      MealTripsOtherStrings.FORGOT_PSWRD,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MealTripsColors.selectedIndicatorColor
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}