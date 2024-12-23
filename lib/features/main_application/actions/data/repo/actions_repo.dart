import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class ActionsRepo {

  Future<ApiResponse<GenericResponseModel>> addNewCategory({required CategoryData data});

  Future<ApiResponse<GenericResponseModel>> editACategory({required CategoryData data});

  Future<ApiResponse<GenericResponseModel>> activateACategory({required String catUid});

  Future<ApiResponse<GenericResponseModel>> deactivateACategory({required String catUid});

  Future<ApiResponse<GenericResponseModel>> deleteACategory({required String catUid});

  //Future<ApiResponse<GenericResponseModel>> deactivateACategory({required String catUid});

  Future<void> addAuthorization();

  void removeAuthorization();
}
