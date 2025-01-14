import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/core/config/generic_model.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/data/models/single_order_model.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/data/repo/order_repo.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/data/repo/order_repo_impl.dart';
import 'package:mealtrips_vendor_v2/shared/other_providers/app_viewmodel.dart';
import 'package:mealtrips_vendor_v2/shared/shared_export.dart';

final trackOrderProvider = ChangeNotifierProvider<OrderViewmodel>((ref) {
  return OrderViewmodel(ref);
});

class OrderViewmodel extends AppViewModel {
  final Ref ref;
  final OrderRepo orderRepo;

  OrderViewmodel(this.ref) : orderRepo = ref.read(orderRepoProvider);

  SingleOrderModel? _order;

  int _orderState = 0;
  int get orderState => _orderState;

  Data? get order => _order?.data;

  bool get completed => _order?.data?.completedAt != null;

  bool get cancelled => _order?.data?.cancelledAt != null;

  String get status => _order?.data?.status ?? '';

  String get id => _order?.data?.orderNumber ?? '';

  String get riderName => _order?.data?.riderName ?? 'Rider not yet assigned';

  String? get riderNumber => _order?.data?.riderPhone;

  String get amount =>
      ((_order?.data?.total ?? 0) - (_order?.data?.deliveryFee ?? 0))
          .toString()
          .formatPrice();

  String get address => _order?.data?.deliveryInfo?.address ?? '';

  final String _gettingDispatcher = 'getting-dispatch';

  bool get isGettingDispatch => isBusyForObject(_gettingDispatcher);

  Future<void> getOrder(String id) async {
    setBusy(true);
    final response = await orderRepo.getOrder(orderUid: id);
    response.when(
      successful: (successful) {
        _order = successful.data;
        _getOrderState();
        setBusy(false);
      },
      error: (error) {
        // showFailureNotification(error: error);setBusy(false);
        setBusy(false);
      },
    );
  }

  Future<GenericResponseModel> requestDispatcher() async {
    final orderUid = _order?.data?.id ?? '';
    setBusyForObject(_gettingDispatcher, true);
    try {
      final response = await orderRepo.requestDispatcher(orderUid: orderUid);

      final result = response.when(successful: (result) {
        setBusyForObject(_gettingDispatcher, false);
        getOrder(orderUid);
        return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL);
      }, error: (error) {
        setBusyForObject(_gettingDispatcher, false);
        return GenericResponseModel(
            isSuccessful: false, responseMessage: error.error.message);
      });

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: e.toString());
    } finally {
      setBusyForObject(_gettingDispatcher, false);
    }
  }

  void _getOrderState() {
    if (_order?.data?.completedAt != null) {
      _orderState = 4;
    } else if (_order?.data?.dispatchedAt != null) {
      _orderState = 3;
    } else if (_order?.data?.preparedAt != null) {
      _orderState = 2;
    } else if (_order?.data?.acceptedAt != null) {
      _orderState = 1;
    } else {
      _orderState = 0;
    }
  }
}
