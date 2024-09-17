import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final authRepoProvider = Provider<AuthRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return AuthRepoImpl(networkService, ref);
});

class AuthRepoImpl implements AuthRepo {
  AuthRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;

  @override
  Future<ApiResponse<GenericResponseModel>> register(
    {required RegistrationModel data}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REGISTER,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<LoginResponseModel>> login(
    {required LoginModel data}) async {
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.LOGIN,
        data: data.toJson(),
      );

      final loginResponse = LoginResponseModel.fromJson(response.data);

      return Successful(data: loginResponse);
    } catch (e) {
      marach.log(e.toString());
      return Error(
        error: MealTripsException.getException(e),
      );
    }
  }
  

  @override
  Future<ApiResponse<LoginResponseModel>> verifyUserEmail(
    {required CodeVerificationModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.VERIFY_EMAIL,
        data: data.toJson()
      );

      return Successful(
        data: LoginResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }
  
  
  @override
  Future<ApiResponse<GenericResponseModel>> resendEmailVerificationCode(
    {required ResendCodeModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.RESEND_EMAIL_VRFCTN_CODE,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> sendResetPasswordVerificationCode(
    {required ResendCodeModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REQUEST_RESET_PSWRD,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> verifyResetPasswordEmail(
    {required CodeVerificationModel data}) async{
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.VERIFY_RESET_PSWRD_CODE,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> resetPassword(
    {required ResetPasswordModel data}) async{
    try {
      final response = await networkService.formDataRequest(
        MealTripsRequestUrlStrings.RESET_PASSWORD,
        data: data.toJson()
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }
  
  
  
  @override
  Future<ApiResponse<LoginResponseModel>> continueWithGoogle() async{
    GoogleSignIn googleSignIn = GoogleSignIn();

    try {
      final googleUser = await googleSignIn.signIn();
      final googleAuth = await googleUser?.authentication;
      final accessToken = googleAuth?.accessToken;

      final response = await networkService.post(
        MealTripsRequestUrlStrings.GOOGLE_AUTH,
        data: {
          MealTripsOtherStrings.ACCESS_TOKEN: accessToken,
          'role': 'vendor'
        }
      );
      
      return Successful(
        data: LoginResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }
  
  @override
  void addAuthorization(String? token) async {
    final accessToken = await ref.read(robinStorageProvider).get(
      MealTripsOtherStrings.ACCESS_TOKEN
    );
    networkService.addAuthorization(accessToken);
  }
  
  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }
}


// void continueWithGoogle() async {
//     setState(() {
//       _googleLoading = true;
//     });
//     GoogleSignIn googleSignIn = GoogleSignIn();
//     try {
//       await googleSignIn.signIn();
//       final googleUser = await googleSignIn.signIn();
//       final googleAuth = await googleUser!.authentication;
//       final accessToken = googleAuth.accessToken;
//       await ref
//           .read(loginProvider.notifier)
//           .continueWithGoogle(accessToken ?? "");
//       if (ref.read(loginProvider).hasError) {
//         AppSnackbar.error(context, ref.read(loginProvider).error.toString());
//       } else {
//         AppSnackbar.success(context,
//             ref.read(loginProvider).value?.message ?? "Login Successful!");
//         context.push(AppRoutes.homeView);
//       }
//     } catch (error) {
//       AppSnackbar.error(
//         context,
//         "An error occured",
//       );
//     }
//     setState(() {
//       _googleLoading = false;
//     });
//   }