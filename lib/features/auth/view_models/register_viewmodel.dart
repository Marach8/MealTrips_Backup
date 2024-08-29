import 'package:mealtrips_vendor_v2/global_export.dart';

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
    required String type,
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
    if(passwordsMatch && type.isNotEmpty){
      state = const AsyncLoading();
      final registrationModel = RegistrationModel(
        firstname: firstName, 
        lastname: lastName,
        email: email,
        businessName: businessName,
        prepTime: prepTime,
        password: password,
        type: type.toLowerCase()
      );

      final response = await authRepository.register(data: registrationModel);

      response.when(
        successful: (result) async {
          final responseMessage = result.data?.responseMessage;
          
          showMaterialBannerNotification(
            context: context,
            isFailure: false,
            content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
          ).then(
            (_){
              state = AsyncData(
                RegistrationModel(
                  firstname: firstName,
                  lastname: lastName,
                  email: email,
                  type: type,
                  businessName: businessName,
                  prepTime: prepTime,
                  password: password
                )
              );

              context.pushNamed(
                MealTripsRouteStrings.ENTER_OTP, 
                extra: [true, email]
              );
            }
          );
        },

        error: (error) async{
          final responseMessage = error.error.message;
          await showMaterialBannerNotification(
            context: context,
            isFailure: true,
            content: responseMessage
          ).then(
            (_) => state = AsyncError(error, StackTrace.current)
          );
        },
      );
    }

    else{
      if(type.isEmpty){
        showMaterialBannerNotification(
          context: context,
          isFailure: true,
          content: MealTripsOtherStrings.TYPE_CANNOT_BE_EMPTY
        );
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
}
