import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final actionsProvider = StateNotifierProvider<ActionsNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return ActionsNotifier(ref);
});

class ActionsNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  ActionsNotifier(this.ref)
    : homeRepo = ref.read(homeRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final HomeRepo homeRepo;
  

  Future<List<dynamic>> gotoUploadProductScreen() async {
    const actionsProduct = MealTripsOtherStrings.ACTIONS + MealTripsOtherStrings.UPLOAD_PRODUCT;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(actionsProduct),
      value: true, ref: ref
    );

    final vendorProfile = ref.read(homeDetailsProvider.notifier).getVendorProfile;
    if(vendorProfile == null){
      final response1 = await ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();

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
          
          final categories = ref.read(businesDetailsProvider.notifier).getCategoriesData;
          if((categories ?? []).isEmpty){
            final response2 = await ref.read(businesDetailsProvider.notifier).getProductCategories();
            ref.invalidate(globalBooleanProvider(actionsProduct));
            return [response2, businessType];
          }
          else{
            ref.invalidate(globalBooleanProvider(actionsProduct));
            return [GenericResponseModel(
              isSuccessful: true,
              responseMessage: MealTripsOtherStrings.SUCCESSFUL
            ), businessType];
          }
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

        final categories = ref.read(businesDetailsProvider.notifier).getCategoriesData;
        if((categories ?? []).isEmpty){
          final response2 = await ref.read(businesDetailsProvider.notifier).getProductCategories();
          ref.invalidate(globalBooleanProvider(actionsProduct));
          return [response2, businessType];
        }
        else{
          ref.invalidate(globalBooleanProvider(actionsProduct));
          return [GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL
          ), businessType];
        }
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
  
}
