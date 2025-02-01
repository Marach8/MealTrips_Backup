import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:url_launcher/url_launcher.dart';

final signUpProvider =
    StateNotifierProvider<RegistrationNotifier, AsyncValue<AuthResponseModel?>>(
        (ref) => RegistrationNotifier(ref));

class RegistrationNotifier
    extends StateNotifier<AsyncValue<AuthResponseModel?>> {
  RegistrationNotifier(this.ref)
      : authRepository = ref.read(authRepoProvider),
        super(const AsyncData(null));

  final Ref ref;
  final AuthRepo authRepository;

  Future<GenericResponseModel> registerUser(
      {required String email,
      required String password,
      required String confirmPassword,
      required String firstName,
      required String lastName,
      required String phoneNumber,
      String? refCode}) async {
    state = const AsyncLoading();
    try {
      final registrationModel = RegistrationModel(
          firstname: firstName,
          lastname: lastName,
          email: email,
          password: password,
          phone: phoneNumber,
          referralCode: refCode);

      final response = await authRepository.register(data: registrationModel);

      final result = await response.when(
          successful: (result) async {
            final responseMessage = result.data?.message;
            await ref
                .read(robinStorageProvider)
                .saveObject(MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE, false);

            await ref.read(robinStorageProvider).set(
                MealTripsOtherStrings.VENDOR_EMAIL, result.data?.data?.email);

            //1 for Redirecting to OTP Screen
            await ref
                .read(robinStorageProvider)
                .set(MealTripsOtherStrings.VENDOR_APP_STATUS, 1.toString());

            await ref
                .read(robinStorageProvider)
                .saveObject(MealTripsOtherStrings.IS_NEW_VENDOR, true);

            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    responseMessage ?? MealTripsOtherStrings.REG_SUCCESSFUL);
          },
          error: (error) async => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel?> launchXternalUrl(String url) async {
    try {
      final uri = Uri.parse(url);
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      return null;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: e.toString());
    }
  }
}
