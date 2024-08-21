import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/features/auth/presentation/widgets/text_field_header_widget.dart';
import 'package:mealtrips_vendor_v2/shared/global_providers.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/image_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/exports.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/animated_crossfade_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/annotated_region_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/app_bar.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/image_loader_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/outlined_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/text_form_field_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/two_text_rich_text_widget.dart';

class MealTripsSignUpScreen extends HookWidget {
  const MealTripsSignUpScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final fullNameController = useTextEditingController();
    final emailController = useTextEditingController();
    final phoneController = useTextEditingController();
    final addrsController = useTextEditingController();
    final passwrdController = useTextEditingController();
    final confirmPassController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: MealTripsAppBarWithBackArrow(
          title: Text(
            MealTripsOtherStrings.signUp,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: MealTripsColors.brandBlack
            ),
          ),
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  MealTripsOtherStrings.createAcct,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                MealTripsTwoTextRichTextWidget(
                  text1: MealTripsOtherStrings.alreadyhaveAnAcct,
                  text2: MealTripsOtherStrings.login,
                  text2OnTap: (){},
                  textStyle1: Theme.of(context).textTheme.bodyMedium,
                  textStyle2: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.selectedIndicatorColor
                  ),
                ),
                Gap(40.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.fullName),
                MealTripsTextFieldWidget(
                  controller: fullNameController,
                  hintText: MealTripsOtherStrings.enterYourFullName,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.email),
                MealTripsTextFieldWidget(
                  controller: emailController,
                  hintText: MealTripsOtherStrings.sampleEmail,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.phone),
                MealTripsTextFieldWidget(
                  controller: phoneController,
                  hintText: MealTripsOtherStrings.samplePhoneNo,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.streetAddrs),
                MealTripsTextFieldWidget(
                  controller: addrsController,
                  hintText: MealTripsOtherStrings.sampleAddrs,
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
                            firstChild: Icon(
                              Icons.visibility, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                ),
                Gap(20.h),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.confirmPassword),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.confirmPassword)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: confirmPassController,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.samplePassword,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.confirmPassword)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.confirmPassword).notifier).state = !currentState;
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MealTripsAnimatedCrossFadeWidget(
                            condition: hidePassword,
                            secondChild: Icon(
                              Icons.visibility_off, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                            firstChild: Icon(
                              Icons.visibility, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                          ),
                        ),
                      ),
                    );
                  }
                ),
                
                Gap(10.h),
                Text(
                  MealTripsOtherStrings.atLeast8Char,
                  style: Theme.of(context).textTheme.labelMedium
                ),
                Gap(60.h),
                MealTripsElevatedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){},
                  buttonTitle: MealTripsOtherStrings.continueWithEmail,
                ),
                const Gap(5),
                MealTripsOutlinedButtonWidget(
                  padding: EdgeInsets.zero,
                  onPressed: (){},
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
                Gap(20.h),
                MealTripsTwoTextRichTextWidget(
                  text1: MealTripsOtherStrings.bySigningUp,
                  text2: MealTripsOtherStrings.termsAndConditions,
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
    );
  }
}