import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsSignInScreen extends HookWidget {
  const MealTripsSignInScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final emailController = useTextEditingController();
    final passwrdController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.signIn,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MealTripsOtherStrings.welcomeBack,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                MealTripsTwoTextRichTextWidget(
                  text1: MealTripsOtherStrings.dontHaveAcct,
                  text2: MealTripsOtherStrings.createANewAcct,
                  text2OnTap: (){
                    context.pushNamed(MealTripsRouteStrings.signUp);
                  },
                  textStyle1: Theme.of(context).textTheme.bodyMedium,
                  textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.selectedIndicatorColor
                  ),
                ),

                Gap(40.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.email),
                MealTripsTextFieldWidget(
                  controller: emailController,
                  hintText: MealTripsOtherStrings.sampleEmail,
                ),
                Gap(20.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.password),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.password)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: passwrdController,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.samplePassword,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.password)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.password).notifier).state = !currentState;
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
                  buttonTitle: MealTripsOtherStrings.login,
                ),
                const Gap(5),
                MealTripsOutlinedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){
                    context.pushNamed(MealTripsRouteStrings.verifyLocation);
                  },
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      MealTripsImageLoaderWidget(
                        imagePath: MealTripsImageStrings.googleIcon
                      ),
                      Gap(10),
                      Text(MealTripsOtherStrings.continueWithGoogle)
                    ],
                  ),
                ),
                Gap(30.h),
                GestureDetector(
                  onTap: (){
                    context.pushNamed(MealTripsRouteStrings.forgotPswrd);
                  },
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      MealTripsOtherStrings.forgotPaswrd,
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