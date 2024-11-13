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
  List<Order>? _listOfOrders;
  WalletBalanceModel? _walletBalance;
  TopMealsResponseModel? _topMeals;
  VendorProfileResponseModel? _vendorProfile;
  NotificationResponseModel? _notifications;

  List<Order>? get getListOfOrders => _listOfOrders;
  WalletBalanceModel? get getWalletBalance => _walletBalance;
  TopMealsResponseModel? get getTopMeals => _topMeals;
  VendorProfileResponseModel? get getVendorProfile => _vendorProfile;
  NotificationResponseModel? get getNotifications => _notifications;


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
          if((result.data?.data ?? []).isEmpty){
            throw MealTripsOtherStrings.NO_ORDERS;
          }
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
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
      if(e == MealTripsOtherStrings.NO_ORDERS){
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
    finally {state = const AsyncData(null);}
  }



  Future<GenericResponseModel> getAllTopSales() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.TOP_SALES),
      value: true, ref: ref
    );
    try{
      final response = await homeRepo.getTopSales();

      final result = response.when(
        successful: (result) {
          _topMeals = result.data;  
          if((result.data?.meals ?? []).isEmpty){
            throw MealTripsOtherStrings.NO_TOP_SALES;
          }
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (e){
      if(e == MealTripsOtherStrings.NO_TOP_SALES){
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
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.TOP_SALES));}
  }



  Future<GenericResponseModel> fetchNotifications() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.NOTIFICATIONS),
      value: true, ref: ref
    );

    try{
      final response = await homeRepo.getNotifications();

      final result = response.when(
        successful: (result){
          _notifications = result.data;
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );
      return result;
    }
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.NOTIFICATIONS));}
  }



  Future<GenericResponseModel> deleteAllNotificationMsgs() async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.deleteAllNotifMessages();

      final result = response.when(
        successful: (result){
          _notifications = null;
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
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



  Future<GenericResponseModel> deleteSelectedNotifs(List<String> notifMsgs) async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.deleteSelectedNotifMsgs(selectedNotifs: notifMsgs);

      final result = response.when(
        successful: (result) => GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        ),

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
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



  Future<GenericResponseModel> markSelectedNotifsAsRead(List<String> notifMsgsIds) async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.markSelectedNotifMsgs(selectedNotifs: notifMsgsIds);

      final result = response.when(
        successful: (result){
          final indexOfNotif = _notifications?.data?.notifications?.indexWhere(
            (notif) => notif.id == notifMsgsIds.first
          );

          if(indexOfNotif != null && indexOfNotif != -1) {
            _notifications?.data?.notifications?[indexOfNotif].readAt = DateTime.now();
          }

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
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



  Future<GenericResponseModel> markAllNotificationMsgsAsRead() async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.markAllNotifsAsRead();

      final result = response.when(
        successful: (result){
          for(NotificationItem item in (_notifications?.data?.notifications ?? [])){
            item.readAt ??= DateTime.now();
          }
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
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



  Future<GenericResponseModel> showFullNotificationMsg(String msgId) async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.showFullNotifMsg(msgId: msgId);

      final result = response.when(
        successful: (result){
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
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
    catch(_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE));}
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
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));}
  }


  
  Future<GenericResponseModel> gotToUpdateProfileScreen() async {
    const homeUpdate = MealTripsOtherStrings.HOME + MealTripsOtherStrings.UPDATE_PROFILE;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(homeUpdate),
      value: true, ref: ref
    );

    final response1 = await ref.read(businesDetailsProvider.notifier).getStates();
    if(!response1.isSuccessful!){
      ref.invalidate(globalBooleanProvider(homeUpdate));
      return response1;
    }
    
    final response2 = await ref.read(businesDetailsProvider.notifier).getBanks(isInPostAuth: false);
    if(!response2.isSuccessful!){
      ref.invalidate(globalBooleanProvider(homeUpdate));
      return response2;
    }
    
    ref.invalidate(globalBooleanProvider(homeUpdate));
    return GenericResponseModel(
      isSuccessful: true,
      responseMessage: MealTripsOtherStrings.SUCCESSFUL
    );
  }
  
}
