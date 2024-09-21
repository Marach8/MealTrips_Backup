import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final homeDetailsProvider = StateNotifierProvider<HomeDetailsNotifier,
    AsyncValue<LoginResponseModel?>>((ref) {
  return HomeDetailsNotifier(ref);
});

class HomeDetailsNotifier extends StateNotifier<AsyncValue<LoginResponseModel?>> {
  HomeDetailsNotifier(this.ref)
    : homeRepo = ref.read(homeRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final HomeRepo homeRepo;

  LoginResponseModel? _loggedInUserData;
  List<Order>? _listOfOrders;
  WalletBalanceModel? _walletBalance;

  List<Order>? get getListOfOrders => _listOfOrders;
  LoginResponseModel? get getLoggedInUserData => _loggedInUserData;
  WalletBalanceModel? get getWalletBalance => _walletBalance;


  set setWalletBalance(WalletBalanceModel? value) {
    _walletBalance = value;
  }

  set setOrders(List<Order>? value) {
    _listOfOrders = value;
  }

  set setLoggedInUserData(LoginResponseModel? value) {
    _loggedInUserData = value;
  }



  Future<GenericResponseModel> getAllOrders() async {
    state = const AsyncLoading();
    final response = await homeRepo.getAllOrders();

    final result = await response.when(
      successful: (result) async{
        _listOfOrders = result.data?.data;
        state = const AsyncData(null);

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


  Future<GenericResponseModel> getAParticularOrder(String uid) async {
    state = const AsyncLoading();
    final response = await homeRepo.getAParticularOrder(uid: uid);

    final result = await response.when(
      successful: (result) async{
        marach.log(result.data?.data.toString()?? '');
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


  Future<GenericResponseModel> rejectAnOrder({
    required String orderUid,
    required String reason
  }) async {
    state = const AsyncLoading();
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER),
      value: true, ref: ref
    );
    final response = await homeRepo.rejectOrder(
      uid: orderUid,
      reason: reason
    );

    final result = await response.when(
      successful: (result) async{
        marach.log(result.data?.data.toString()?? '');
        state = const AsyncData(null);
        ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER));

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        );
      },

      error: (error) async {
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);
        ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER));

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );

    return result;
  }


  Future<GenericResponseModel> acceptAnOrder(String uid) async {
    state = const AsyncLoading();
    //This controls the loading indicator of the accept order button
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER),
      value: true, ref: ref
    );
    final response = await homeRepo.acceptOrder(uid: uid);

    final result = await response.when(
      successful: (result) async{
        marach.log(result.data?.data.toString()?? '');
        state = const AsyncData(null);
        ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER));

        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        );
      },

      error: (error) async {
        final responseMessage = error.error.message;
        state = AsyncError(error, StackTrace.current);
        globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER);

        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: responseMessage
        );
      },
    );

    return result;
  }



  Future<void> getVendorBalance() async {
    //This controls the loading indicator
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE),
      value: true, ref: ref
    );
    final response = await homeRepo.getVendorBalance();

    await response.when(
      successful: (result) async{
        state = const AsyncData(null);
        MealTripsHelperFunctions.setAProvider(
          provider: globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE),
          value: false, ref: ref
        );
        
        setWalletBalance = result.data;

        MealTripsHelperFunctions.setAProvider(
          provider: globalObjectProvider(MealTripsOtherStrings.WALLET_BALANCE),
          value: result.data, ref: ref
        );
      },

      error: (error) async {
        MealTripsHelperFunctions.setAProvider(
          provider: globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE),
          value: false, ref: ref
        );
        ref.invalidate(globalObjectProvider(MealTripsOtherStrings.WALLET_BALANCE));
      },
    );
  }
}
