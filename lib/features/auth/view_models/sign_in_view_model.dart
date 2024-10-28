import 'package:mealtrips_vendor_v2/global_export.dart';

final signInProvider = StateNotifierProvider<LoginNotifier,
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
    try{
      final loginModel = LoginModel(email: email, password: password);

      final response = await authRepository.login(data: loginModel);

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;
          final bizType = result.data?.data?.user?.profile?.typeOfVendor;
          await ref.read(robinStorageProvider).set(
            MealTripsOtherStrings.BIZ_TYPE,
            bizType
          );

          await ref.read(robinStorageProvider).set(
            MealTripsOtherStrings.ACCESS_TOKEN,
            result.data?.data?.token
          );
  
          MealTripsHelperFunctions.setAProvider(
            provider: globalBooleanProvider(MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE),
            value: false, ref: ref
          );
          
          ref.invalidate(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));        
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
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }
}
