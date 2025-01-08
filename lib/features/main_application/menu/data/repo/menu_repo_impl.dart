import 'package:mealtrips_vendor_v2/global_export.dart';

final menuRepoProvider = Provider<MenuRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return MenuRepoImpl(networkService, ref);
});

class MenuRepoImpl implements MenuRepo {
  MenuRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;

  @override
  Future<void> addAuthorization() async {
    final accessToken = await ref
        .read(robinStorageProvider)
        .get(MealTripsOtherStrings.ACCESS_TOKEN);
    networkService.addAuthorization(accessToken);
  }

  @override
  void removeAuthorization() {
    networkService.removeAuthorization();
  }

  @override
  Future<ApiResponse<WorkingPeriodsResponseModel>> fetchOpeningHours() async {
    await addAuthorization();
    try {
      final response = await networkService
          .get(MealTripsRequestUrlStrings.GET_OPENING_HOURS);

      return Successful(
        data: WorkingPeriodsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<ToppingsResponseModel>> getToppings() async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.TOPPINGS,
      );

      return Successful(
        data: ToppingsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<ToppingsResponseModel>> getMoreToppings(int page) async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.TOPPINGS,
        queryParameters: {'page': page},
      );

      return Successful(
        data: ToppingsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<ProductsResponseModel>> getProducts() async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_ALL_PRODUCTS,
      );

      return Successful(
        data: ProductsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<ProductsResponseModel>> getMoreProducts(int page) async {
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.GET_ALL_PRODUCTS,
        queryParameters: {'page': page},
      );

      return Successful(
        data: ProductsResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> activateAProduct(
      {required String uid}) async {
    await addAuthorization();
    try {
      final response = await networkService.put(
        MealTripsRequestUrlStrings.ACTIVATE_PRODUCT + uid,
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> deActivateAProduct(
      {required String uid}) async {
    await addAuthorization();
    try {
      final response = await networkService.put(
        MealTripsRequestUrlStrings.DEACTIVATE_PRODUCT + uid,
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> deleteAProduct(
      {required String uid}) async {
    await addAuthorization();
    try {
      final response = await networkService.delete(
        MealTripsRequestUrlStrings.DELETE_PRODUCT + uid,
      );

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> activateOrDeactivateTopping(
      {required String uid}) async {
    await addAuthorization();
    try {
      final response = await networkService
          .patch('${MealTripsRequestUrlStrings.TOPPINGS}/$uid/toggleStatus');

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> deleteATopping(
      {required String uid}) async {
    await addAuthorization();
    try {
      final response = await networkService
          .delete('${MealTripsRequestUrlStrings.TOPPINGS}/$uid/delete');

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> editAProduct(
      {required AddOrEditProductRequestModel data}) async {
    await addAuthorization();
    try {
      final response = await networkService.put(
          '${MealTripsRequestUrlStrings.PRODUCTS}/${data.uid}',
          data: data.toJsonEdit());

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<GenericResponseModel>> editATopping(
      {required AddOrEditToppingRequestModel data}) async {
    await addAuthorization();
    try {
      final response = await networkService.put(
          '${MealTripsRequestUrlStrings.TOPPINGS}/${data.toppingId}',
          data: data.toJsonEdit());

      return Successful(
        data: GenericResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<OpenOrClosedResponseModel>> openOrCloseVendorShop() async {
    await addAuthorization();
    try {
      final response = await networkService
          .get(MealTripsRequestUrlStrings.CLOSE_OR_OPEN_SHOP);

      return Successful(
        data: OpenOrClosedResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }

  @override
  Future<ApiResponse<TodayAvailabilityResponseModel>>
      fetchTodayAvailability() async {
    await addAuthorization();
    try {
      final response = await networkService
          .get(MealTripsRequestUrlStrings.GET_TODAY_AVAILABILITY);

      return Successful(
        data: TodayAvailabilityResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally {
      removeAuthorization();
    }
  }
}
