import 'package:mealtrips_vendor_v2/global_export.dart';

final actionsRepoProvider = Provider<ActionsRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return ActionsRepoImpl(networkService, ref);
});

class ActionsRepoImpl implements ActionsRepo {
  ActionsRepoImpl(this.networkService, this.ref);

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
  Future<ApiResponse<GenericResponseModel>> addNewCategory({required CategoryData data})async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.CATEGORIES,
        data: data.toJson()
      );

      return Successful(data: GenericResponseModel.fromJson(response.data));
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<GenericResponseModel>> editACategory(
    {required CategoryData data})async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        '${MealTripsRequestUrlStrings.CATEGORIES}/update/${data.uuid}',
        data: data.toJson()
      );

      return Successful(data: GenericResponseModel.fromJson(response.data));
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }


  
  @override
  Future<ApiResponse<GenericResponseModel>> activateACategory(
    {required String catUid}) async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        '${MealTripsRequestUrlStrings.CATEGORIES}/activate/$catUid',
      );

      return Successful(data: GenericResponseModel.fromJson(response.data));
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }

  
  
  @override
  Future<ApiResponse<GenericResponseModel>> deactivateACategory(
    {required String catUid})async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        '${MealTripsRequestUrlStrings.CATEGORIES}/deactivate/$catUid',
      );

      return Successful(data: GenericResponseModel.fromJson(response.data));
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
  


  @override
  Future<ApiResponse<GenericResponseModel>> deleteACategory({required String catUid})async{
    await addAuthorization();
    try {
      final response = await networkService.delete(
        '${MealTripsRequestUrlStrings.CATEGORIES}/delete/$catUid',
      );

      return Successful(data: GenericResponseModel.fromJson(response.data));
    } catch (e) {
      return Error(
        error: MealTripsException.getException(e),
      );
    } finally{
      removeAuthorization();
    }
  }
}