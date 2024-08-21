import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mealtrips_vendor_v2/features/auth/presentation/widgets/text_field_header_widget.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/dialogs/material_banner_dialog.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/annotated_region_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/text_form_field_widget.dart';
import '../widgets/app_bar_with_text_and_back_arrow_widget.dart';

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
            showMaterialBannerNotification(
              context: context,
              isFailure: false,
              content: 'Invalid email/password combination',
            );
          },
          buttonTitle: MealTripsOtherStrings.resetPassword,
        ),
      ),
    );
  }
}