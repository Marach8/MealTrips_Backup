import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final homeDetailsProvider = StateNotifierProvider<HomeDetailsNotifier,
    AsyncValue<LoginResponseModel?>>((ref) {
  return HomeDetailsNotifier(ref);
});

class HomeDetailsNotifier extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  HomeDetailsNotifier(this.ref)
    : postAuthRepo = ref.read(postAuthRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final PostAuthRepo postAuthRepo;

  LoginResponseModel? _loggedInUserData;

  LoginResponseModel? get  getLoggedInUserData => _loggedInUserData;

  set setLoggedInUserData(LoginResponseModel? value) {
    _loggedInUserData = value;
  }

  Future<GenericResponseModel> getCountries() async {
    state = const AsyncLoading();
    final response = await postAuthRepo.getCountries();

    final result = await response.when(
      successful: (result) async{
        // final countriesData = result.data?.data;
        // _loggedInUserData = countriesData?.whereType<CountryData>().toList();

        // MealTripsHelperFunctions.setAProvider(
        //   ref: ref,
        //   provider: globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY),
        //   value: _loggedInUserData?.first
        // );
        // MealTripsHelperFunctions.setAProvider(
        //   ref: ref,
        //   provider: globalStringProvider(MealTripsOtherStrings.SELECT_COUNTRY),
        //   value: _loggedInUserData?.first.name
        // );
        // state = const AsyncData(null);

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        );
      },

      error: (error) async {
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
