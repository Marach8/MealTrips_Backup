import 'package:mealtrips_vendor_v2/global_export.dart';

final resendEmailVrfcnOTPProvider = 
  StateNotifierProvider<ResendEmailVrfcnOTPNotifier, AsyncValue<ResendCodeModel?>>(
    (ref) => ResendEmailVrfcnOTPNotifier(ref)
);

class ResendEmailVrfcnOTPNotifier extends StateNotifier<AsyncValue<ResendCodeModel?>> {
  ResendEmailVrfcnOTPNotifier(this.ref)
    : authRepository = ref.read(authRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> resendVerificationCode({required String email}) async {
    state = const AsyncLoading();
    try{
      final resendCodeModel = ResendCodeModel(email: email);

      final response = await authRepository.resendEmailVerificationCode(data: resendCodeModel);

      final result = await response.when(
        successful: (result) async {
          final responseMessage = result.data?.responseMessage;
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },
        
        error: (error) async{
          final responseMessage = error.error.message;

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