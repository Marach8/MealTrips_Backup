import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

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
    try{
      final response = await authRepository.continueWithGoogle();

      final result = await response.when(
        successful: (result) async{
          final address = result.data?.data?.user?.address;
          final responseMessage = result.data?.message;
          final accessToken = result.data?.data?.token;
          
          if(isSigningUp){
            if(address != null){
              throw MealTripsOtherStrings.REGISTERED_ACCT;
            }
          }
          else{
            if(address == null){
              throw MealTripsOtherStrings.UNREGISTERED_ACCT;
            }
            final bizType = result.data?.data?.user?.profile?.typeOfVendor;
            await ref.read(robinStorageProvider).set(
              MealTripsOtherStrings.BIZ_TYPE,
              bizType
            );
            ref.invalidate(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
          }
      
          await ref.read(robinStorageProvider).set(
            MealTripsOtherStrings.ACCESS_TOKEN,
            accessToken
          );

          MealTripsHelperFunctions.setAProvider(
            provider: globalBooleanProvider(MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE),
            value: true, ref: ref
          );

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
    catch(e){
      if(e == MealTripsOtherStrings.UNREGISTERED_ACCT || e == MealTripsOtherStrings.REGISTERED_ACCT){
        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: e.toString()
        );
      }
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    } 
    finally{state = const AsyncData(null);}
  }
}