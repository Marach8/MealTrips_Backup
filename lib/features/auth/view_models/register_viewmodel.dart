import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final registrationProvider = 
  StateNotifierProvider<RegistrationNotifier, AsyncValue<RegistrationModel?>>(
    (ref) => RegistrationNotifier(ref)
);

class RegistrationNotifier extends StateNotifier<AsyncValue<RegistrationModel?>> {
  RegistrationNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<void> registerUser({
    required String email,
    required String password,
    required String confirmPassword,
    required String firstName,
    required String lastName,
    required String businessName,
    required String prepTime,
    required BuildContext context
  }) async {
    final passwordsMatch = MealTripsHelperFunctions.checkStringsEquality(
      password, confirmPassword
    );
    if(passwordsMatch){
      state = const AsyncLoading();
      final registrationModel = RegistrationModel(
        firstname: firstName, 
        lastname: lastName,
        email: email,
        businessName: businessName,
        prepTime: prepTime,
        password: password
      );

      final response = await authRepository.register(data: registrationModel);

      response.when(
        successful: (result) {
          final responseMessage = result.data?.responseMessage;
          showMaterialBannerNotification(
            context: context,
            isFailure: false,
            content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
          );
          state = const AsyncData(null);
        },
        error: (error) {
          marach.log(error.error.code.toString());
          final responseMessage = error.error.message;
          showMaterialBannerNotification(
            context: context,
            isFailure: true,
            content: responseMessage
          );
          state = AsyncError(error, StackTrace.current);
        },
      );
      // await Future.delayed(const Duration(seconds: 5)).then(
      //   (_) => state = const AsyncData(null)
      // );
    }

    else{
      showMaterialBannerNotification(
        context: context,
        isFailure: true,
        content: MealTripsOtherStrings.MATCHING_PSWRDS
      );
    }
  }
}
