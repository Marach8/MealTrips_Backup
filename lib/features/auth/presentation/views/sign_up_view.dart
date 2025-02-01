import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsSignUpScreen extends HookConsumerWidget {
  const MealTripsSignUpScreen({super.key});

  @override
  Widget build(context, ref) {
    final firstNameController = useTextEditingController();
    final lastNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final phoneController = useTextEditingController();
    final passwrdController = useTextEditingController();
    final confirmPassController = useTextEditingController();
    final referalCodeController = useTextEditingController();

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    final isLoading = ref.watch(signUpProvider) is AsyncLoading;
    final isLoading2 = ref.watch(googleAuthProvider) is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        body: SafeArea(
          child: MealTripsAbsorbPointerWidget(
            shouldAbsorb: isLoading || isLoading2,
            child: Padding(
              padding:
                  const EdgeInsets.fromLTRB(15, kToolbarHeight * 0.3, 15, 10),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MealTripsOtherStrings.SIGN_UP,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: MealTripsColors.brandBlack),
                      ),
                      Gap(20.h),
                      Text(
                        MealTripsOtherStrings.MEALTRIPS.toUpperCase(),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: MealTripsColors.lightOrange,
                            ),
                      ),
                      Text(
                        MealTripsOtherStrings.CREATE_ACCT,
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                                fontWeight: MealTripsFontWeights.bold,
                                color: MealTripsColors.darkGreen),
                      ),
                      MealTripsTwoTextRichTextWidget(
                        text1: MealTripsOtherStrings.ALREADY_HAVE_AN_ACCT,
                        text2: MealTripsOtherStrings.LOGIN,
                        text2OnTap: () {
                          MealTripsHelperFunctions.hideAnyMountedMaterialBanner(
                              context);
                          context.goNamed(MealTripsRoutes.SIGN_IN);
                        },
                        textStyle1: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: MealTripsColors.lightDark),
                        textStyle2: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(
                                color: MealTripsColors.brandPurple,
                                decoration: TextDecoration.underline,
                                fontWeight: MealTripsFontWeights.black),
                      ),
                      Gap(40.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.FIRST_NAME),
                      MealTripsTextFieldWidget(
                          validator: (value) =>
                              validator.validateField(textString: value),
                          controller: firstNameController,
                          hintText: MealTripsOtherStrings.SAMPLE_FIRST_NAME),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.LAST_NAME),
                      MealTripsTextFieldWidget(
                          controller: lastNameController,
                          validator: (value) =>
                              validator.validateField(textString: value),
                          hintText: MealTripsOtherStrings.SAMPLE_LAST_NAME),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.VENDOR_EMAIL),
                      MealTripsTextFieldWidget(
                        controller: emailController,
                        validator: (value) => validator.validateField(
                            textString: value, specialEmailCheck: true),
                        hintText: MealTripsOtherStrings.SAMPLE_EMAIL,
                      ),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.PHONE),
                      MealTripsTextFieldWidget(
                        controller: phoneController,
                        validator: (value) => validator.validateField(
                            textString: value, specialNumberCheck: true),
                        hintText: MealTripsOtherStrings.SAMPLE_PHONE_NO,
                        keyBoardType: TextInputType.number,
                        maxLength: 11,
                      ),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.PASSWORD),
                      Consumer(builder: (_, ref, __) {
                        final hidePassword = ref.watch(globalBooleanProvider(
                                MealTripsOtherStrings.PASSWORD)) ??
                            true;
                        return MealTripsTextFieldWidget(
                          controller: passwrdController,
                          obscureText: hidePassword,
                          hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                          validator: (value) => validator.validateField(
                              textString: value, specialPasswordCheck: true),
                          suffixIcon: const MealTripsTextFieldVisibilityWidget(
                              suffixIdentity: MealTripsOtherStrings.PASSWORD),
                        );
                      }),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.CONFIRM_PSWRD),
                      Consumer(builder: (_, ref, __) {
                        final hidePassword = ref.watch(globalBooleanProvider(
                                MealTripsOtherStrings.CONFIRM_PSWRD)) ??
                            true;
                        return MealTripsTextFieldWidget(
                          controller: confirmPassController,
                          obscureText: hidePassword,
                          hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                          validator: (value) =>
                              validator.validateField(textString: value),
                          suffixIcon: const MealTripsTextFieldVisibilityWidget(
                              suffixIdentity:
                                  MealTripsOtherStrings.CONFIRM_PSWRD),
                        );
                      }),
                      Gap(10.h),
                      Text(MealTripsOtherStrings.AT_LEAST_8_CHAR,
                          style: Theme.of(context).textTheme.labelMedium),
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(
                          text: MealTripsOtherStrings.REFERRAL_CODE),
                      MealTripsTextFieldWidget(
                        controller: referalCodeController,
                        hintText: MealTripsOtherStrings.CODE,
                      ),
                      Gap(60.h),
                      MealTripsElevatedButtonWidget(
                        showLoading: isLoading,
                        onPressed: () async {
                          final passwordsMatch =
                              MealTripsHelperFunctions.checkStringsEquality(
                                  passwrdController.text.trim(),
                                  confirmPassController.text.trim());
                          if (MealTripsHelperFunctions.formIsValidated(
                              formKey)) {
                            if (passwordsMatch) {
                              final response = await ref
                                  .read(signUpProvider.notifier)
                                  .registerUser(
                                      email: emailController.text.trim(),
                                      firstName:
                                          firstNameController.text.trim(),
                                      lastName: lastNameController.text.trim(),
                                      password: passwrdController.text.trim(),
                                      confirmPassword:
                                          confirmPassController.text.trim(),
                                      phoneNumber: phoneController.text.trim(),
                                      refCode:
                                          referalCodeController.text.trim());
                              if (!response.isSuccessful!) {
                                showSuccessOrFailureNotification(
                                    response: response);
                              } else if (context.mounted) {
                                context.pushNamed(MealTripsRoutes.ENTER_OTP,
                                    extra: [true, emailController.text.trim()]);
                              }
                            } else {
                              await showSuccessOrFailureNotification(
                                  response: GenericResponseModel(
                                      isSuccessful: false,
                                      responseMessage: MealTripsOtherStrings
                                          .UNMATCHED_PSWRDS));
                            }
                          }
                        },
                        buttonTitle: MealTripsOtherStrings.CONTINUE_WITH_EMAIL,
                      ),
                      const Gap(5),
                      MealTripsOutlinedButtonWidget(
                        showLoading: isLoading2,
                        padding: EdgeInsets.zero,
                        onPressed: () async {
                          final response = await ref
                              .read(googleAuthProvider.notifier)
                              .continueWithGoogle(isSigningUp: true);
                          if (!response.isSuccessful!) {
                            showSuccessOrFailureNotification(
                                response: response);
                          } else if (context.mounted) {
                            context.goNamed(MealTripsRoutes.VENDOR_SUCCESS,
                                extra: [
                                  MealTripsOtherStrings.ACCT_CREATED,
                                  MealTripsOtherStrings.BIZ_ACCT_CREATED,
                                  MealTripsOtherStrings.UPDATE_BIZ_DETAILS,
                                  MealTripsRoutes.BIZ_NAME
                                ]);
                          }
                        },
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            MealTripsImageLoaderWidget(
                                imagePath: MealTripsImageStrings.GOOGLE_ICON),
                            Gap(10),
                            Text(MealTripsOtherStrings.CONTINUE_WITH_GOOGLE)
                          ],
                        ),
                      ),
                      Gap(20.h),
                      Align(
                        alignment: Alignment.center,
                        child: MealTripsTwoTextRichTextWidget(
                          text1: MealTripsOtherStrings.BY_SIGNING_UP,
                          text2: MealTripsOtherStrings.TERMS_AND_CONDITIONS,
                          text2OnTap: () async {
                            final response = await ref
                                .read(signUpProvider.notifier)
                                .launchXternalUrl(MealTripsRequestUrlStrings
                                    .TERMS_CONDITIONS);
                            if (response != null && !response.isSuccessful!) {
                              showSuccessOrFailureNotification(
                                  response: response);
                            }
                          },
                          textStyle1: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: MealTripsColors.darkGrey),
                          textStyle2: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  decoration: TextDecoration.underline,
                                  color: MealTripsColors.darkGrey),
                        ),
                      ),
                      const Gap(10),
                      Align(
                        alignment: Alignment.center,
                        child: MealTripsTwoTextRichTextWidget(
                          text1: ' and our ',
                          text2: MealTripsOtherStrings.PRIVACY_POLICY,
                          text2OnTap: () async {
                            final response = await ref
                                .read(signUpProvider.notifier)
                                .launchXternalUrl(
                                    MealTripsRequestUrlStrings.PRIVACY_POLICY);
                            if (response != null && !response.isSuccessful!) {
                              showSuccessOrFailureNotification(
                                  response: response);
                            }
                          },
                          textStyle1: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: MealTripsColors.darkGrey),
                          textStyle2: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  decoration: TextDecoration.underline,
                                  color: MealTripsColors.darkGrey),
                        ),
                      ),
                      const Gap(50)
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
