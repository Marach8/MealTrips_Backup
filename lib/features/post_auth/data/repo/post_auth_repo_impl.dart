import 'package:mealtrips_vendor_v2/global_export.dart';

final postAuthRepoProvider = Provider<PostAuthRepo>((ref) {
  final networkService = ref.read(networkServiceProvider);
  return PostAuthRepoImpl(networkService, ref);
});

class PostAuthRepoImpl implements PostAuthRepo {
  PostAuthRepoImpl(this.networkService, this.ref);

  final NetworkService networkService;
  final Ref ref;

  @override
  Future<ApiResponse<CountriesModel>> getCountries() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.ALL_COUNTRIES,
      );
      
      return Successful(
        data: CountriesModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<StatesModel>> getStates({required int countryId}) async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.STATES_IN_NIGERIA + countryId.toString(),
      );

      return Successful(
        data: StatesModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }

  
  @override
  Future<ApiResponse<LGAsModels>> getLGAs({required int stateId}) async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.LGAS_IN_A_STATE + stateId.toString(),
      );
      
      return Successful(
        data: LGAsModels.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<BanksModel>> getAllBanks() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.BANKS
      );
      
      return Successful(
        data: BanksModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }



  @override
  Future<ApiResponse<GenericResponseModel>> completeUserProfile(
    {required CompleteProfileRequestModel data, required int stage}) async{

    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.COMPLETE_VENDOR_PROFILE,
        data: stage == 0 ? data.toJsonStage0() 
          : stage == 1 ? data.toJsonStage1() 
          : stage == 2 ? data.toJsonStage2()
          : data.toJsonStage3()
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
  Future<ApiResponse<GenericResponseModel>> addAProduct({
    required AddOrEditProductRequestModel data
  })async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.PRODUCTS,
        data: (data.toppings?.isEmpty ?? true) ? 
          data.toJsonAddWithoutToppings(): data.toJsonAddWithToppings()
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
  Future<ApiResponse<ProductCategoriesModel>> fetchProductCategories() async{
    await addAuthorization();
    try {
      final response = await networkService.get(
        MealTripsRequestUrlStrings.PRODUCT_CATEGORIES
      );
      
      return Successful(
        data: ProductCategoriesModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    } finally{
      removeAuthorization();
    }
  }


  @override
  Future<ApiResponse<GenericResponseModel>> addATopping({
    required AddOrEditToppingRequestModel data
  }) async{
    await addAuthorization();
    try {
      final response = await networkService.post(
        MealTripsRequestUrlStrings.TOPPINGS,
        data: data.toJsonAdd()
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
  Future<ApiResponse<CloudinaryResponseModel>> uploadToCloudinary({
    required CloudinaryRequestModel data
  }) async{
    try {
      final response = await Dio().post(  
        MealTripsRequestUrlStrings.CLOUDINARY_URL, 
        data: await data.toJson(),
        options: Options(   
          headers: {'X-Requested-With': 'XMLHttpRequest'}, 
        ), 
      );

      return Successful(
        data: CloudinaryResponseModel.fromJson(response.data),
      );
    } catch (e) {
      return Error(error: MealTripsException.getException(e));
    }
  }

  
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
}
