import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/shared_export.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/select_vendor_type_dropdown_widget.dart';

class MealTripsSignUpScreen extends HookConsumerWidget {
  const MealTripsSignUpScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final passwrdController = useTextEditingController();
    final confirmPassController = useTextEditingController();
    final bizNameController = useTextEditingController();
    final prepTimeController = useTextEditingController();

    final registrationState = ref.watch(registrationProvider);
    final isLoading = registrationState is AsyncLoading;

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: MealTripsAppBar(
            leadingWidth: 60,
            centerTitle: true,
            title: isLoading ? MealTripsLoadingIndicatorWidget(
              color: MealTripsColors.brandBlack,
            ) : null,
            leading: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                MealTripsOtherStrings.SIGN_UP,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: MealTripsColors.brandBlack
                ),
              ),
            ),
          ),
          
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      MealTripsOtherStrings.CREATE_ACCT,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    MealTripsTwoTextRichTextWidget(
                      text1: MealTripsOtherStrings.ALREADY_HAVE_AN_ACCT,
                      text2: MealTripsOtherStrings.LOGIN,
                      text2OnTap: () => context.goNamed(MealTripsRouteStrings.SIGN_IN),
                      textStyle1: Theme.of(context).textTheme.bodyMedium,
                      textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: MealTripsColors.selectedIndicatorColor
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
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BUSINESS_NAME),
                    MealTripsTextFieldWidget(
                      validator: (value) => validator.validateField(textString: value),
                      controller: bizNameController,
                      hintText: MealTripsOtherStrings.SAMPLE_BIZ_NAME
                    ),
          
                    Gap(20.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PREP_TIME),
                    MealTripsTextFieldWidget(
                      validator: (value) => validator.validateField(
                        textString: value,
                        specialNumberCheck: true
                      ),
                      controller: prepTimeController,
                      hintText: MealTripsOtherStrings.PREP_DESC
                    ),
                    Gap(20.h),
          
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.SELECT_TYPE),
                    Consumer(
                      builder: (_, ref, __) {
                        final selectedType = ref.watch(globalStringProvider(MealTripsOtherStrings.SELECT_TYPE));
                        return MealTripsCustomContainer(
                          padding: const EdgeInsets.only(left: 10),
                          height: 43,
                          width: double.infinity,
                          radius: 6.r,
                          color: MealTripsColors.dimWhite.withOpacity(0.3),
                          border: Border.all(
                            color: MealTripsColors.lightBlack,
                            width: 0.2
                          ),
                          child: Row(
                            children: [
                              Text(
                                selectedType,
                                style: Theme.of(context).textTheme.bodyMedium
                              ),
                              const Spacer(),
                              const MealTripsTypeSelectionDropDown()
                            ],
                          ),
                        );
                      }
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
                      padding: EdgeInsets.zero,
                      onPressed: () async{
                        if(MealTripsHelperFunctions.formIsValidated(formKey)){
                          await ref.read(registrationProvider.notifier).registerUser(
                            type: ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_TYPE)),
                            email: emailController.text.trim(),
                            firstName: firstNameController.text.trim(),
                            lastName: lastNameController.text.trim(),
                            businessName: bizNameController.text.trim(),
                            prepTime: prepTimeController.text.trim(),
                            password: passwrdController.text.trim(),
                            confirmPassword: confirmPassController.text.trim(),
                            context: context
                          );
                        }
                      },
                      buttonTitle: MealTripsOtherStrings.CONTINUE_WITH_EMAIL,
                      showLoading: isLoading,
                    ),
                    const Gap(5),
                    MealTripsOutlinedButtonWidget(
                      padding: EdgeInsets.zero,
                      onPressed: (){
                        context.pushNamed(
                          MealTripsRouteStrings.ENTER_OTP, 
                          extra: [true, 'emmanuel']
                        );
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
                    MealTripsTwoTextRichTextWidget(
                      text1: MealTripsOtherStrings.BY_SIGNING_UP,
                      text2: MealTripsOtherStrings.TERMS_AND_CONDITIONS,
                      text2OnTap: (){},
                      textStyle1: Theme.of(context).textTheme.bodySmall,
                      textStyle2: Theme.of(context).textTheme.bodySmall?.copyWith(
                        decoration: TextDecoration.underline
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}