import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsSignInScreen extends StatefulHookConsumerWidget {
  const MealTripsSignInScreen({super.key});

  @override
  ConsumerState<MealTripsSignInScreen> createState() => _MealTripsSignInScreenState();
}

class _MealTripsSignInScreenState extends ConsumerState<MealTripsSignInScreen> {
  @override 
  void initState(){
    super.initState();
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(context) {
    final emailController = useTextEditingController();
    final passwrdController = useTextEditingController();

    final isLoading1 = ref.watch(signInProvider) is AsyncLoading;
    final isLoading2 = ref.watch(googleAuthProvider) is AsyncLoading;

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(        
        body: SafeArea(
          child: MealTripsAbsorbPointerWidget(
            shouldAbsorb: isLoading1 || isLoading2,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(15, kToolbarHeight*0.3, 15, 40),
                child: AutofillGroup(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MealTripsOtherStrings.SIGN_IN,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.brandBlack
                        ),
                      ),
                      Gap(20.h),
                      Text(
                        MealTripsOtherStrings.MEALTRIPS.toUpperCase(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MealTripsColors.lightOrange,
                        ),
                      ),
                      Text(
                        MealTripsOtherStrings.WELCOME_BACK,
                        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: MealTripsFontWeights.bold,
                          color: MealTripsColors.darkGreen
                        ),
                      ),
                      MealTripsTwoTextRichTextWidget(
                        text1: MealTripsOtherStrings.DONT_HAVE_ACCT,
                        text2: MealTripsOtherStrings.CREATE_NEW_ACCT,
                        text2OnTap: () => context.goNamed(MealTripsRoutes.SIGN_UP),
                        textStyle1: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.lightDark
                        ),
                        textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.brandPurple,
                          decoration: TextDecoration.underline,
                          fontWeight: MealTripsFontWeights.black
                        ),
                      ),
                                
                      Gap(40.h),
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.VENDOR_EMAIL),
                      MealTripsTextFieldWidget(
                        controller: emailController,
                        autofillHints: const [AutofillHints.email],
                        hintText: MealTripsOtherStrings.SAMPLE_EMAIL,
                        validator: (text) => validator.validateField(textString: text,),
                      ),
                      Gap(20.h),
                                
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PASSWORD),
                      Consumer(
                        builder: (_, ref, __) {
                          const signInPassword = MealTripsOtherStrings.SIGN_IN + MealTripsOtherStrings.PASSWORD;
                          final hidePassword = ref.watch(globalBooleanProvider(signInPassword)) ?? true;
                          return MealTripsTextFieldWidget(
                            controller: passwrdController,
                            obscureText: hidePassword,
                            autofillHints: const [AutofillHints.password],
                            hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                            validator: (text) => validator.validateField(textString: text,),
                            suffixIcon: const MealTripsTextFieldVisibilityWidget(suffixIdentity: signInPassword,)
                          );
                        }
                      ),
                      
                      Gap(250.h),
                      MealTripsElevatedButtonWidget(
                        showLoading: isLoading1,
                        onPressed: () async{
                          if(MealTripsHelperFunctions.formIsValidated(formKey)){
                            final response = await ref.read(signInProvider.notifier).loginUser(
                              email: emailController.text.trim(),
                              password: passwrdController.text.trim(),
                            );
                            final businessType = await ref.read(robinStorageProvider).get(
                              MealTripsOtherStrings.BIZ_TYPE,
                            ) as String?;
                            if(!response.isSuccessful!){
                              showSuccessOrFailureNotification(response: response);
                            }
                            else if(context.mounted){
                              context.goNamed(
                                MealTripsRoutes.HOME,
                                extra: businessType
                              );
                            }
                          }
                        },
                        buttonTitle: MealTripsOtherStrings.LOGIN,
                      ),
                      const Gap(5),
                      
                      MealTripsOutlinedButtonWidget(
                        showLoading: isLoading2,
                        padding: EdgeInsets.zero,
                        onPressed: () async{
                          final response = await ref.read(googleAuthProvider.notifier).continueWithGoogle(
                            isSigningUp: false
                          );
                          final businessType = await ref.read(robinStorageProvider).get(
                            MealTripsOtherStrings.BIZ_TYPE,
                          ) as String?;
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                          else if(context.mounted){
                            context.goNamed(
                              MealTripsRoutes.HOME,
                              extra: businessType
                            );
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
                      Gap(30.h),
                      GestureDetector(
                        onTap: (){
                          context.pushNamed(MealTripsRoutes.FORGOT_PSWRD);
                        },
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            MealTripsOtherStrings.FORGOT_PSWRD,
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: MealTripsColors.brandOrange
                            ),
                          ),
                        ),
                      )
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