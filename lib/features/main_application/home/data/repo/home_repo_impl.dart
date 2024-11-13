import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final homeRepoProvider = Provider<HomeRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return HomeRepoImpl(networkService, ref);
});

class HomeRepoImpl implements HomeRepo {
  HomeRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;


  @override
  Future<void> addAuthorization() async {
    final accessToken = await ref.read(robinStorageProvider).get(
      MealTripsOtherStrings.ACCESS_TOKEN
    );
    networkService.addAuthorization(accessToken);
  }
  

  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }

  @override
  Future<ApiResponse<AllOrdersResponseModel>> getAParticularOrder(
    {required String uid}) async{

    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_A_SINGLE_ORDER + uid
      );
      
      return Successful(
        data: AllOrdersResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }

  
  @override
  Future<ApiResponse<AllOrdersResponseModel>> getAllOrders() async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_ALL_ORDERS,
      );
      
      return Successful(
        data: AllOrdersResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<AllOrdersResponseModel>> acceptOrder(
    {required String uid})async{

    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.ACCEPT_ORDER + uid,
      );
      
      return Successful(
        data: AllOrdersResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
  

  @override
  Future<ApiResponse<AllOrdersResponseModel>> rejectOrder(
    {required String uid, required String reason})async{
      
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.REJECT_ORDER + uid,
        data: {"reason_for_cancellation": reason}
      );
      
      return Successful(
        data: AllOrdersResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<TopMealsResponseModel>> getTopSales() async{
    await addAuthorization();

    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_TOP_SALES
      );
      
      return Successful(
        data: TopMealsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<WalletBalanceModel>> getVendorBalance() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_WALLET_BALANCE
      );
      
      return Successful(
        data: WalletBalanceModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<VendorProfileResponseModel>> getVendorProfile() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_USER_PROFILE
      );
      
      return Successful(
        data: VendorProfileResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<NotificationResponseModel>> getNotifications() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.NOTIFICATIONS
      );
      
      return Successful(
        data: NotificationResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> deleteAllNotifMessages() async{
    await addAuthorization();
    try {
      final response = await networkService.delete(
        MealTripsRequestUrlStrings.DELETE_ALL_NOTIFICATIONS
      );
      
      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> deleteSelectedNotifMsgs(
    {required List<String> selectedNotifs}) async{
    await addAuthorization();
    try {
      final response = await networkService.delete(
        MealTripsRequestUrlStrings.SELECTED_NOTIFICATIONS,
        data: {"notification_ids": selectedNotifs}
      );
      
      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> markAllNotifsAsRead() async{
    await addAuthorization();
    try {
      final response = await networkService.patch(
        MealTripsRequestUrlStrings.NOTIFICATIONS
      );
      
      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> markSelectedNotifMsgs(
    {required List<String> selectedNotifs}) async{
    await addAuthorization();
    try {
      final response = await networkService.patch(
        MealTripsRequestUrlStrings.SELECTED_NOTIFICATIONS,
        data: {"notification_ids": selectedNotifs}
      );
      
      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> showFullNotifMsg(
    {required String msgId})async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        '${MealTripsRequestUrlStrings.NOTIFICATIONS}/$msgId'
      );
      
      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }
}
