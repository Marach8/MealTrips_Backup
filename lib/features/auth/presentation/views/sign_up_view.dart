import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mealtrips_vendor_v2/features/auth/presentation/widgets/text_field_header_widget.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/colors.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/image_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/exports.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/annotated_region_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/app_bar.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/image_loader_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/outlined_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/text_form_field_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/two_text_rich_text_widget.dart';

class MealTripsSignUpScreen extends StatelessWidget {
  const MealTripsSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.enterYourFullName,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.fullName),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.enterYourFullName,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.email),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.sampleEmail,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.phone),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.samplePhoneNo,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.streetAddrs),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.sampleAddrs,
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.password),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.samplePassword,
                  suffixIcon: Icon(
                    Icons.visibility,
                    color: MealTripsColors.lightBlack
                  ),
                ),
                Gap(20.h),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.confirmPassword),
                MealTripsTextFieldWidget(
                  controller: TextEditingController(),
                  hintText: MealTripsOtherStrings.samplePassword,
                  suffixIcon: Icon(
                    Icons.visibility,
                    color: MealTripsColors.lightBlack
                  ),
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