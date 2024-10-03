import 'package:mealtrips_vendor_v2/global_export.dart';

final loginProvider = StateNotifierProvider<LoginNotifier,
    AsyncValue<LoginResponseModel?>>((ref) {
  return LoginNotifier(ref);
});

class LoginNotifier extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  LoginNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> loginUser({
    required String email,
    required String password,
  }) async {
    state = const AsyncLoading();
    final loginModel = LoginModel(email: email, password: password);

    final response = await authRepository.login(data: loginModel);

    final result = await response.when(
      successful: (result) async{
        final responseMessage = result.data?.message;
        ref.read(homeDetailsProvider.notifier).setLoggedInUserData = result.data;
        
        await ref.read(robinStorageProvider).saveObject(
          MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
          true
        );
        await ref.read(robinStorageProvider).saveObject(
          MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE,
          false
        );
        ref.invalidate(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
        state = AsyncData(result.data);
        
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.LOGIN_SUCCESSFUL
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
