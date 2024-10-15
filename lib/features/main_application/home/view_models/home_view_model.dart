import 'package:mealtrips_vendor_v2/global_export.dart';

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
  List<Order>? _listOfOrders;
  WalletBalanceModel? _walletBalance;
  TopMealsResponseModel? _topMeals;
  VendorProfileResponseModel? _vendorProfile;

  List<Order>? get getListOfOrders => _listOfOrders;
  WalletBalanceModel? get getWalletBalance => _walletBalance;
  TopMealsResponseModel? get getTopMeals => _topMeals;
  VendorProfileResponseModel? get getVendorProfile => _vendorProfile;


  set setWalletBalance(WalletBalanceModel? value) {
    _walletBalance = value;
  }

  set setOrders(List<Order>? value) {
    _listOfOrders = value;
  }

  set setVendorProfile(VendorProfileResponseModel? value) {
    _vendorProfile = value;
  }



  Future<GenericResponseModel> getAllOrders() async {
    state = const AsyncLoading();
    try{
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
          state = AsyncError(error, StackTrace.current);
          final responseMessage = error.error.message;
          
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (e){
      state = const AsyncData(null); 
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> getAllTopSales() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.TOP_SALES),
      value: true, ref: ref
    );
    try{
      final response = await homeRepo.getTopSales();

      final result = await response.when(
        successful: (result) async{
          _topMeals = result.data;
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));
          final responseMessage = error.error.message;

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (e){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> getAParticularOrder(String uid) async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.getAParticularOrder(uid: uid);

      final result = await response.when(
        successful: (result) async{
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          state = const AsyncData(null);
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      state = const AsyncData(null);
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> rejectAnOrder({
    required String orderUid,
    required String reason
  }) async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER),
      value: true, ref: ref
    );
    
    try{
      final response = await homeRepo.rejectOrder(uid: orderUid, reason: reason);

      final result = await response.when(
        successful: (result) async{
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER));

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch(_){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.REJECT_ORDER));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> acceptAnOrder(String uid) async {
    //This controls the loading indicator of the accept order button
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER),
      value: true, ref: ref
    );

    try{
      final response = await homeRepo.acceptOrder(uid: uid);

      final result = await response.when(
        successful: (result) async{
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER));

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER));
          final responseMessage = error.error.message;

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch(_){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> getVendorBalance() async {
    //This controls the loading indicator
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE),
      value: true, ref: ref
    );
    try{
      final response = await homeRepo.getVendorBalance();

      final result = await response.when(
        successful: (result) async{      
          setWalletBalance = result.data;
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE));
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE));
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: error.error.message
          );
        },
      );
      return result;
    }
    catch(_){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> getLoggedInVendorProfile() async {
    //This controls the loading indicator
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER),
      value: true, ref: ref
    );
    try{
      final response = await homeRepo.getVendorProfile();

      final result = await response.when(
        successful: (result) async{
          _vendorProfile = result.data;
          
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: error.error.message
          );
        },
      );

      return result; 
    }
    catch (e){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));

      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    } 
  }



  Future<GenericResponseModel> getNotifications() async {
    
    final response = await homeRepo.getNotifications();

    final result = await response.when(
      successful: (result) async{
        return GenericResponseModel(
          isSuccessful: true,
          responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
        );
      },

      error: (error) async {
        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        );
      },
    );

    return result;
  }
}
