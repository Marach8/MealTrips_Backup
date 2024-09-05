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

  Future<void> loginUser({
    required String email,
    required String password,
    required BuildContext context
  }) async {
    state = const AsyncLoading();
    final loginModel = LoginModel(email: email, password: password);

    final response = await authRepository.login(data: loginModel);

    response.when(
      successful: (result) async{
        final responseMessage = result.data?.message;
        
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: false,
          content: responseMessage ?? MealTripsOtherStrings.LOGIN_SUCCESSFUL
        ).then(
          (_) async{
            final ref = MealTripsHelperFunctions.getRef(context);
            await ref.read(robinStorageProvider).saveObject(
              MealTripsOtherStrings.USER_AUTH_STATUS,
              true
            ).then(
              (_){
                state = AsyncData(result.data);
                context.goNamed(MealTripsRouteStrings.HOME);
              }
            );
          }
        );
      },

      error: (error) async{
        final responseMessage = error.error.message;
        await showSuccessOrFailureMaterialBannerNotification(
          context: context,
          isFailure: true,
          content: responseMessage
        ).then(
          (_) => state = AsyncError(error, StackTrace.current)
        );
      },
    );
  }
}
