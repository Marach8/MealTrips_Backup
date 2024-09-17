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
      // validator: (pin){},
      //errorText: errorText,
      onCompleted: (inputPin) async{
        if(isVerifyingNewUser){
          final response = await ref.read(emailVerificationProvider.notifier).verifyUserEmail(
            email: userEmail,
            code: inputPin,
          );
          if(context.mounted){
            await showSuccessOrFailureNotification(context: context, response: response);
            if(context.mounted && response.isSuccessful!){
              context.goNamed(
                MealTripsRouteStrings.VENDOR_SUCCESS,
                extra: [
                  MealTripsOtherStrings.ACCT_CREATED,
                  MealTripsOtherStrings.BIZ_ACCT_CREATED,
                  MealTripsOtherStrings.UPDATE_BIZ_DETAILS,
                  MealTripsRouteStrings.BIZ_NAME
                ]
              );
            }
          }
        }

        else{
          final response = await ref.read(forgotPasswordProvider.notifier).verifyResetPasswordEmail(
            email: userEmail,
            code: inputPin,
          );
          if(context.mounted){
            await showSuccessOrFailureNotification(context: context, response: response);
            if(context.mounted && response.isSuccessful!){
              context.pushNamed(
                MealTripsRouteStrings.CHANGE_PSWRD,
                extra: [userEmail, inputPin]
              );
            }
          }
        }
      },
      errorTextStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: MealTripsFontWeights.bold,
        color: MealTripsColors.brandOrange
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