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
  TopSalesResponseModel? _topMeals;
  VendorProfileResponseModel? _vendorProfile;
  NotificationResponseModel? _notifications;

  List<Order>? get getListOfOrders => _listOfOrders;
  WalletBalanceModel? get getWalletBalance => _walletBalance;
  TopSalesResponseModel? get getTopMeals => _topMeals;
  VendorProfileResponseModel? get getVendorProfile => _vendorProfile;
  NotificationResponseModel? get getNotifications => _notifications;

  set setWalletBalance(WalletBalanceModel? value) {
    _walletBalance = value;
  }

  set setOrders(List<Order>? value) {
    _listOfOrders = value;
    MealTripsHelperFunctions.toggleABooleanProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.REFRESH_ORDERS),
      ref: ref
    );
  }

  set setVendorProfile(VendorProfileResponseModel? value) {
    _vendorProfile = value;
  }


  void setOrderStatus({
    required String status,
    required String orderId
  }){
    final indexOfOrder = _listOfOrders?.indexWhere(
      (order) => order.id == orderId
    );
    if(indexOfOrder != null && indexOfOrder != -1){
      _listOfOrders?[indexOfOrder].status = status;
      fetchAllOrders();
    }
  }
  


  Future<GenericResponseModel> fetchAllOrders() async {
    state = const AsyncLoading();
    try{
      final response = await homeRepo.fetchAllOrders();

      final result = await response.when(
        successful: (result) async{
          _listOfOrders = result.data?.data;
          if((result.data?.data ?? []).isEmpty){
            throw MealTripsOtherStrings.NO_ORDERS;
          }
          
          Future.delayed(
            const Duration(minutes: 10),
            (){
              final pendingOrders = (_listOfOrders ?? []).where(
                (order) => order.status == OrderStatusEnum.pending.name || 
                  order.status == OrderStatusEnum.pending_payment.name
              ).toList();

              for(Order pendingOrder in pendingOrders){
                if(MealTripsHelperFunctions.orderIsExpired(pendingOrder.orderDate ?? '')){
                  final expiredOrderId = pendingOrder.id;
                  _listOfOrders?.removeWhere(
                    (order) => order.id == expiredOrderId
                  );
                }
              }

              MealTripsHelperFunctions.toggleABooleanProvider(
                provider: globalBooleanProvider(MealTripsOtherStrings.REFRESH_ORDERS),
                ref: ref
              );
            }
          );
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
          if((result.data?.data ?? []).isEmpty){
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
    _notifications = null;
    ref.invalidate(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.NOTIFICATIONS),
      value: true, ref: ref
    );

    try{
      final response = await homeRepo.getNotifications();

      final result = response.when(
        successful: (result){
          _notifications = result.data;
          final noOfUnreadMsgs = (result.data?.data?.notifications ?? []).where(
            (notif) => notif.readAt == null
          ).length;
          MealTripsHelperFunctions.setAProvider(
            provider: globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS),
            value: noOfUnreadMsgs, ref: ref
          );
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
          ref.invalidate(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));
          const refereshNotifId = ' ${MealTripsOtherStrings.NOTIFICATIONS} ';
          MealTripsHelperFunctions.toggleABooleanProvider(
            provider: globalBooleanProvider(refereshNotifId),
            ref: ref
          );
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



  Future<GenericResponseModel> deleteSelectedNotifs() async {
    state = const AsyncLoading();
    try{
      final listOfSelectedIds = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_MSGS)) as List?;
      final response = await homeRepo.deleteSelectedNotifMsgs(selectedNotifs: List<String>.from(listOfSelectedIds ?? []));

      final result = response.when(
        successful: (result){
          _notifications?.data?.notifications?.removeWhere(
            (notif) => listOfSelectedIds?.contains(notif.id) ?? false
          );
          
          final noOfNotifMsgs = ref.read(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));
          MealTripsHelperFunctions.setAProvider(
            provider: globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS),
            ref: ref, value: noOfNotifMsgs - (listOfSelectedIds ?? []).length
          );

          const refereshNotifId = ' ${MealTripsOtherStrings.NOTIFICATIONS} ';
          MealTripsHelperFunctions.toggleABooleanProvider(
            provider: globalBooleanProvider(refereshNotifId),
            ref: ref
          );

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



  Future<GenericResponseModel> markSelectedNotifsAsRead(List<String> notifMsgsIds) async {
    try{
      final response = await homeRepo.markSelectedNotifMsgs(selectedNotifs: notifMsgsIds);

      final result = response.when(
        successful: (result){
          final noOfNotifs = ref.read(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));
          MealTripsHelperFunctions.setAProvider(
            provider: globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS),
            ref: ref, value: noOfNotifs - notifMsgsIds.length
          );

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
          
          ref.invalidate(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));

          const refereshNotifId = ' ${MealTripsOtherStrings.NOTIFICATIONS} ';
          MealTripsHelperFunctions.toggleABooleanProvider(
            provider: globalBooleanProvider(refereshNotifId),
            ref: ref
          );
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

      final result = response.when(
        successful: (result){
          final indexOfAcceptedOrder = _listOfOrders?.indexWhere(
            (order) => order.id == uid
          );

          if(indexOfAcceptedOrder != null && indexOfAcceptedOrder != -1){
            _listOfOrders?[indexOfAcceptedOrder].status = OrderStatusEnum.accepted.name;
          }
          fetchAllOrders();

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) {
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
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.ACCEPT_ORDER));}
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



  Future<GenericResponseModel> fetchVendorProfile() async {
    //This controls the loading indicator
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER),
      value: true, ref: ref
    );
    try{
      final response = await homeRepo.fetchVendorProfile();

      final result = await response.when(
        successful: (result) async{
          _vendorProfile = result.data;
          await OneSignal.login(result.data?.data?.id.toString() ?? '');
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async => GenericResponseModel(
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
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));}
  }  
}
