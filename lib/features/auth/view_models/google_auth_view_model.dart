import 'package:mealtrips_vendor_v2/global_export.dart';

final googleAuthProvider = StateNotifierProvider<GoogleAuthNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return GoogleAuthNotifier(ref);
});

class GoogleAuthNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  GoogleAuthNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> continueWithGoogle({required bool isSigningUp}) async {
    state = const AsyncLoading();

    final response = await authRepository.continueWithGoogle();

    final result = await response.when(
      successful: (result) async{
        final responseMessage = result.data?.message;
        final accessToken = result.data?.data?.token;

        await ref.read(robinStorageProvider).set(
          MealTripsOtherStrings.ACCESS_TOKEN,
          accessToken
        );

        await ref.read(robinStorageProvider).saveObject(
          MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE,
          true
        );

        ref.read(homeDetailsProvider.notifier).setLoggedInUserData = result.data;
        if(!isSigningUp){
          ref.invalidate(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
          await ref.read(robinStorageProvider).saveObject(
            MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
            true
          );
        }
        state = const AsyncData(null);

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: isSigningUp ? MealTripsOtherStrings.REG_SUCCESSFUL 
            : responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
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