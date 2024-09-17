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

  Future<GenericResponseModel> continueWithGoogle({required bool signUpModel}) async {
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
        ref.read(homeDetailsProvider.notifier).setLoggedInUserData = result.data;
        if(!signUpModel){
          await ref.read(robinStorageProvider).saveObject(
            MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
            true
          );
        }
        state = const AsyncData(null);

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        );
        
        // await showSuccessOrFailureMaterialBannerNotification(
        //   context: context,
        //   isFailure: false,
        //   content: responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL
        // ).then(
        //   (_) async{
        //     await ref.read(robinStorageProvider).saveObject(
        //       MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
        //       true
        //     ).then(
        //       (_){
        //         state = AsyncData(result.data);
        //         //
        //       }
        //     );
        //   }
        // );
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