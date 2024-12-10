import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOTPFieldsWidget extends StatelessWidget {
  final String userEmail;
  final bool isVerifyingNewUser;
  final WidgetRef ref;
  const MealTripsOTPFieldsWidget({
    super.key,
    required this.userEmail,
    required this.isVerifyingNewUser,
    required this.ref
  });

  @override
  Widget build(BuildContext context) {
    return Pinput(
      separatorBuilder: (_) => Gap(22.w),
      onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
      animationDuration: const Duration(milliseconds: 200),
      pinAnimationType: PinAnimationType.slide,
      onCompleted: (inputPin) async{
        if(isVerifyingNewUser){
          final response = await ref.read(emailVerificationProvider.notifier).verifyUserEmail(
            email: userEmail,
            code: inputPin,
          );
          if(!response.isSuccessful!){
            showSuccessOrFailureNotification(response: response);
          }
          else if(context.mounted && response.isSuccessful!){
            //2 For redirecting to post Authentication screen
            ref.read(robinStorageProvider).set(
              MealTripsOtherStrings.VENDOR_APP_STATUS,
              2.toString()
            );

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

        else{
          final response = await ref.read(forgotPasswordProvider.notifier).verifyResetPasswordEmail(
            email: userEmail,
            code: inputPin,
          );
          if(context.mounted && response.isSuccessful!){
            context.pushNamed(
              MealTripsRoutes.CHANGE_PSWRD,
              extra: [userEmail, inputPin]
            );
          }
          else{
            await showSuccessOrFailureNotification(response: response);
          }
        }
      },
      errorTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: MealTripsFontWeights.bold,
        color: MealTripsColors.brandrange
      ),
      errorText: MealTripsOtherStrings.INCORRECT_CODE,
      errorBuilder: (errorText, pin) => Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Text(errorText ?? MealTripsOtherStrings.EMPTY_STRING),
        ),
      ),
      defaultPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4).r,
          color: MealTripsColors.dimWhite.withOpacity(0.5),
        ),
        height: 60,
        width: 60
      ),
      focusedPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4).r,
          color: MealTripsColors.dimWhite.withOpacity(0.5),
          border: Border.all(color: MealTripsColors.lightBlack)
        ),
        height: 60,
        width: 60
      ),
      errorPinTheme: PinTheme(
        textStyle: Theme.of(context).textTheme.displayMedium,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4).r,
          color: MealTripsColors.materialBannerFailureBgColor,
          border: Border.all(color: MealTripsColors.redColor)
        ),
        height: 60,
        width: 60
      ),
    );
  }
}