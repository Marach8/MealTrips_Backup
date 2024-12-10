import 'package:mealtrips_vendor_v2/global_export.dart';

final actionsProvider = StateNotifierProvider<ActionsNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return ActionsNotifier(ref);
});

class ActionsNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  ActionsNotifier(this.ref)
    : actionsRepo = ref.read(actionsRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final ActionsRepo actionsRepo;
  

  Future<List<dynamic>> ensureVendorIsApproved() async {
    const actionsProduct = MealTripsOtherStrings.ACTIONS + MealTripsOtherStrings.UPLOAD_PRODUCT;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(actionsProduct),
      value: true, ref: ref
    );

    final vendorProfile = ref.read(homeDetailsProvider.notifier).getVendorProfile;
    
    if(vendorProfile == null){
      final response1 = await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();

      if(!response1.isSuccessful!){
        ref.invalidate(globalBooleanProvider(actionsProduct));
        return [response1, ''];
      }
      else{
        final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;
        final vendorIsApproved = vendorData?.data?.profile?.isApproved == 1;

        if(vendorIsApproved){
          String? businessType = vendorData?.data?.profile?.type;
          businessType ??= await ref.read(robinStorageProvider).get(
            MealTripsOtherStrings.BIZ_TYPE,
          );     
          ref.invalidate(globalBooleanProvider(actionsProduct));     
          return [GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          ), businessType];
        }

        else{
          ref.invalidate(globalBooleanProvider(actionsProduct));
          return [GenericResponseModel(
            isSuccessful: false,
            responseMessage: MealTripsOtherStrings.VENDOR_ACCOUNT_UNDER_REVIEW
          ), ''];
        }
      }
    }

    else{
      final vendorIsApproved = vendorProfile.data?.profile?.isApproved == 1;

      if(vendorIsApproved){
        String? businessType = vendorProfile.data?.profile?.type;
        businessType ??= await ref.read(robinStorageProvider).get(
          MealTripsOtherStrings.BIZ_TYPE,
        ); 
        ref.invalidate(globalBooleanProvider(actionsProduct));

        return [GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL
        ), businessType];
      }
      else{
        ref.invalidate(globalBooleanProvider(actionsProduct));
        return [GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.VENDOR_ACCOUNT_UNDER_REVIEW
        ), ''];
      }
    }
  } 




  Future<GenericResponseModel> addNewCategory({
    required String name,
    required String desc,
    required String discount,
    required bool? isActive
  }) async {
    state = const AsyncLoading();
    try{
      final catModel = CategoryData(
        categoryName: name,
        categoryDescription: desc,
        discount: double.tryParse(discount),
        isActive: isActive
      );

      final response = await actionsRepo.addNewCategory(data: catModel);

      final result = await response.when(
        successful: (result) async{
          final msg = result.data?.responseMessage;
          ref.read(businesDetailsProvider.notifier).fetchProductCategories();
          ref.invalidate(globalStringProvider(MealTripsOtherStrings.IS_ACTIVE_DESC));

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: msg ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }



  Future<GenericResponseModel> editACategory({
    required String name,
    required String desc,
    required String discount,
    required String catUid
  }) async {
    state = const AsyncLoading();
    try{
      final catModel = CategoryData(
        categoryName: name,
        categoryDescription: desc,
        discount: double.tryParse(discount),
        uuid: catUid
      );

      final response = await actionsRepo.editACategory(data: catModel);

      final result = await response.when(
        successful: (result) async{
          final msg = result.data?.responseMessage;
          ref.read(businesDetailsProvider.notifier).fetchProductCategories();

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: msg ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        )
      );

      return result;
    }
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }
}
