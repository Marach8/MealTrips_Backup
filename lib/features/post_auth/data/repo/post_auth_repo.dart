import 'package:mealtrips_vendor_v2/global_export.dart';

abstract class PostAuthRepo {
  Future<ApiResponse<CountriesModel>> getCountries();

  Future<ApiResponse<StatesModel>> getStates({required int countryId});

  Future<ApiResponse<LGAsModels>> getLGAs({required int stateId});

  Future<ApiResponse<BanksModel>> getAllBanks();

  Future<ApiResponse<GenericResponseModel>> completeUserProfile({
    required CompleteProfileRequestModel data, required int stage
  });

  Future<ApiResponse<GenericResponseModel>> addAProduct({required AddOrEditProductRequestModel data});

  Future<ApiResponse<GenericResponseModel>> addATopping({required AddOrEditToppingRequestModel data});

  Future<ApiResponse<ProductCategoriesModel>> fetchProductCategories();

  Future<ApiResponse<CloudinaryResponseModel>> uploadToCloudinary({required CloudinaryRequestModel data});

  Future<void> addAuthorization();

  void removeAuthorization();
}
