import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class HomeRepo {
  
  Future<ApiResponse<AllOrdersResponseModel>> fetchAllOrders();

  Future<ApiResponse<TopMealsResponseModel>> getTopSales();

    Future<ApiResponse<NotificationResponseModel>> getNotifications();

  Future<ApiResponse<GenericResponseModel>> deleteAllNotifMessages();

  Future<ApiResponse<GenericResponseModel>> deleteSelectedNotifMsgs({required List<String> selectedNotifs});

  Future<ApiResponse<GenericResponseModel>> markSelectedNotifMsgs({required List<String> selectedNotifs});

  Future<ApiResponse<GenericResponseModel>> showFullNotifMsg({required String msgId});

  Future<ApiResponse<GenericResponseModel>> markAllNotifsAsRead();

  Future<ApiResponse<dynamic>> getAParticularOrder({required String uid});

  Future<ApiResponse<AllOrdersResponseModel>> acceptOrder({required String uid});

  Future<ApiResponse<AllOrdersResponseModel>> rejectOrder({
    required String uid, required String reason
  });

  Future<ApiResponse<WalletBalanceModel>> getVendorBalance();

  Future<ApiResponse<VendorProfileResponseModel>> fetchVendorProfile();

  Future<void> addAuthorization();

  void removeAuthorization();
}