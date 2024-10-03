import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsSignUpScreen extends StatefulHookConsumerWidget {
  const MealTripsSignUpScreen({super.key});

  @override
  ConsumerState<MealTripsSignUpScreen> createState() => _MealTripsSignUpScreenState();
}

class _MealTripsSignUpScreenState extends ConsumerState<MealTripsSignUpScreen> {
  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   showInitialNotification();
  // }

  // void showInitialNotification() {
  //   final labelSmallStyle = Theme.of(context).textTheme.labelSmall!.copyWith(
  //         fontSize: MealTripsFontSizes.size14,
  //       );
  //   final headlineMediumStyle = Theme.of(context).textTheme.headlineMedium!.copyWith(
  //         fontSize: MealTripsFontSizes.size14,
  //       );

  //   Future.delayed(const Duration(seconds: 2)).then(
  //     (_) {
  //       if (mounted) {
  //         showMaterialBannerNotification(
  //           duration: 1000,
  //           context: context,
  //           child: MealTripsMultipleTextsRichText(
  //             items: {
  //               MealTripsOtherStrings.PLS_USE_UR: labelSmallStyle,
  //               MealTripsOtherStrings.LEGAL_NAME: headlineMediumStyle,
  //               MealTripsOtherStrings.OR_NAME_ON_BANK: labelSmallStyle,
  //             },
  //           ),
  //         );
  //       }
  //     }
  //   );
  // }


  @override
  Widget build(BuildContext context) {
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwrdController = useTextEditingController();
    final confirmPassController = useTextEditingController();

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    final signUpState = ref.watch(registrationProvider);
    final googleAuth = ref.watch(googleAuthProvider);
    final isLoading = signUpState is AsyncLoading;
    final isLoading2 = googleAuth is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: SafeArea(
          child: MealTripsAbsorbPointerWidget(
            shouldAbsorb: isLoading || isLoading2,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, kToolbarHeight*0.3, 15, 10),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MealTripsOtherStrings.SIGN_UP,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.brandBlack
                        ),
                      ),
                      Gap(20.h),
                      Text(
                        MealTripsOtherStrings.MEALTRIPS.toUpperCase(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MealTripsColors.brandOrange,
                        ),
                      ),
                      Text(
                        MealTripsOtherStrings.CREATE_ACCT,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      MealTripsTwoTextRichTextWidget(
                        text1: MealTripsOtherStrings.ALREADY_HAVE_AN_ACCT,
                        text2: MealTripsOtherStrings.LOGIN,
                        text2OnTap: (){
                          MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context);
                          context.goNamed(MealTripsRoutes.SIGN_IN);
                        },
                        textStyle1: Theme.of(context).textTheme.bodyMedium,
                        textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.vendorSideBgColor,
                          decoration: TextDecoration.underline,
                          fontWeight: MealTripsFontWeights.black
                        ),
                      ),
                
                      Gap(40.h),
                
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
                                  controller: firstNameController,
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
                                  controller: lastNameController,
                                  validator: (value) => validator.validateField(textString: value),
                                  hintText: MealTripsOtherStrings.SAMPLE_LAST_NAME
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.EMAIL),
                      MealTripsTextFieldWidget(
                        controller: emailController,
                        validator: (value) => validator.validateField(
                          textString: value,
                          specialEmailCheck: true
                        ),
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
                            validator: (value) => validator.validateField(
                              textString: value,
                              specialPasswordCheck: true
                            ),
                            suffixIcon: const MealTripsTextFieldVisibilityWidget(
                              suffixIdentity: MealTripsOtherStrings.PASSWORD
                            ),
                          );
                        }
                      ),
                      Gap(20.h),
                
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CONFIRM_PSWRD),
                      Consumer(
                        builder: (_, ref, __) {
                          final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CONFIRM_PSWRD)) ?? true;
                          return MealTripsTextFieldWidget(
                            controller: confirmPassController,
                            obscureText: hidePassword,
                            hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                            validator: (value) => validator.validateField(textString: value),
                            suffixIcon: const MealTripsTextFieldVisibilityWidget(
                              suffixIdentity: MealTripsOtherStrings.CONFIRM_PSWRD
                            ),
                          );
                        }
                      ),
                      
                      Gap(10.h),
                      Text(
                        MealTripsOtherStrings.AT_LEAST_8_CHAR,
                        style: Theme.of(context).textTheme.labelMedium
                      ),
                      Gap(60.h),
                      MealTripsElevatedButtonWidget(
                        showLoading: isLoading,
                        onPressed: () async{
                          final passwordsMatch = MealTripsHelperFunctions.checkStringsEquality(
                            passwrdController.text.trim(),
                            confirmPassController.text.trim()
                          );
                          if(MealTripsHelperFunctions.formIsValidated(formKey)){
                            if(passwordsMatch){
                              final response = await ref.read(registrationProvider.notifier).registerUser(
                                email: emailController.text.trim(),
                                firstName: firstNameController.text.trim(),
                                lastName: lastNameController.text.trim(),
                                password: passwrdController.text.trim(),
                                confirmPassword: confirmPassController.text.trim(),
                              );
                              if(context.mounted){
                                await showSuccessOrFailureNotification(context: context, response: response);
                                if(context.mounted && response.isSuccessful!){
                                  context.pushNamed(
                                    MealTripsRoutes.ENTER_OTP, 
                                    extra: [true, emailController.text.trim()]
                                  );
                                }
                              }
                            }
                            else{
                              await showSuccessOrFailureNotification(
                                context: context,
                                response: GenericResponseModel(
                                  isSuccessful: false,
                                  responseMessage: MealTripsOtherStrings.UNMATCHED_PSWRDS
                                )
                              );
                            }
                          }
                        },
                        buttonTitle: MealTripsOtherStrings.CONTINUE_WITH_EMAIL,
                      ),
            
                      const Gap(5),
                      
                      MealTripsOutlinedButtonWidget(
                        showLoading: isLoading2,
                        padding: EdgeInsets.zero,
                        onPressed: () async{
                          final response = await ref.read(googleAuthProvider.notifier).continueWithGoogle(
                            isSigningUp: true
                          );
                          if(context.mounted){
                            await showSuccessOrFailureNotification(context: context, response: response);
                            if(context.mounted && response.isSuccessful!){
                              context.goNamed(
                                MealTripsRoutes.VENDOR_SUCCESS,
                                extra: [
                                  MealTripsOtherStrings.ACCT_CREATED,
                                  MealTripsOtherStrings.BIZ_ACCT_CREATED,
                                  MealTripsOtherStrings.UPDATE_BIZ_DETAILS,
                                  MealTripsRoutes.BIZ_NAME
                                ]
                              );
                            }
                          }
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
            
                      Gap(20.h),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 30),
                        child: MealTripsTwoTextRichTextWidget(
                          text1: MealTripsOtherStrings.BY_SIGNING_UP,
                          text2: MealTripsOtherStrings.TERMS_AND_CONDITIONS,
                          text2OnTap: (){},
                          textStyle1: Theme.of(context).textTheme.bodySmall,
                          textStyle2: Theme.of(context).textTheme.bodySmall?.copyWith(
                            decoration: TextDecoration.underline
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
