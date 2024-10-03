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

  Future<GenericResponseModel> registerUser({
    required String email,
    required String password,
    required String confirmPassword,
    required String firstName,
    required String lastName,
  }) async {
    state = const AsyncLoading();
    final registrationModel = RegistrationModel(
      firstname: firstName, 
      lastname: lastName,
      email: email,
      password: password,
    );

    final response = await authRepository.register(data: registrationModel);

    final result = await response.when(
      successful: (result) async {
        final responseMessage = result.data?.responseMessage;
        await ref.read(robinStorageProvider).saveObject(
          MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE,
          false
        );
        state = const AsyncData(null);
        
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        );
      },

      error: (error) async{
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );

    return result;
  }
}
