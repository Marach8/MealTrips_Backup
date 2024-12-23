import 'package:mealtrips_vendor_v2/global_export.dart';

final activateDeactivateCatNotifier = StateNotifierProvider<ActivateDeactivateCatNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return ActivateDeactivateCatNotifier(ref);
});

class ActivateDeactivateCatNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  ActivateDeactivateCatNotifier(this.ref)
    : actionsRepo = ref.read(actionsRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final ActionsRepo actionsRepo;

  Future<GenericResponseModel> activateACategory(String catUid) async {
    final newIdentity = MealTripsOtherStrings.CATEGORIES + catUid;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(newIdentity),
      value: true, ref: ref
    );
    try{

      final response = await actionsRepo.activateACategory(catUid: catUid);

      final result = await response.when(
        successful: (result) async{
          final cats = ref.read(businesDetailsProvider.notifier).getCategories;
          final indexOfCat = cats?.indexWhere(
            (cat) => cat.uuid == catUid
          );

          if (indexOfCat != null && indexOfCat != -1) {
            cats?[indexOfCat].isActive = true;
            ref.read(businesDetailsProvider.notifier).setCategoriesData = cats;

            MealTripsHelperFunctions.setAProvider(
              provider: globalBooleanProvider(catUid),
              value: true, ref: ref
            );
          }

          final msg = result.data?.responseMessage;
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
    finally{ref.invalidate(globalBooleanProvider(newIdentity));}
  }



  Future<GenericResponseModel> deActivateACategory(String catUid) async {
    final newIdentity = MealTripsOtherStrings.CATEGORIES + catUid;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(newIdentity),
      value: true, ref: ref
    );
    try{

      final response = await actionsRepo.deactivateACategory(catUid: catUid);

      final result = await response.when(
        successful: (result) async{
          final cats = ref.read(businesDetailsProvider.notifier).getCategories;
          final indexOfCat = cats?.indexWhere(
            (cat) => cat.uuid == catUid
          );

          if (indexOfCat != null && indexOfCat != -1) {
            cats?[indexOfCat].isActive = false;
            ref.read(businesDetailsProvider.notifier).setCategoriesData = cats;

            MealTripsHelperFunctions.setAProvider(
              provider: globalBooleanProvider(catUid),
              value: false, ref: ref
            );
          }

          final msg = result.data?.responseMessage;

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
    finally{ref.invalidate(globalBooleanProvider(newIdentity));}
  }



  Future<GenericResponseModel> deleteACategory(String catUid) async {
    final newIdentity = MealTripsOtherStrings.DELETE + catUid;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(newIdentity),
      value: true, ref: ref
    );
    try{

      final response = await actionsRepo.deleteACategory(catUid: catUid);

      final result = await response.when(
        successful: (result) async{
          final cats = ref.read(businesDetailsProvider.notifier).getActiveCategories;
          cats?.removeWhere(
            (cat) => cat.uuid == catUid
          );
          ref.read(businesDetailsProvider.notifier).setCategoriesData = cats;

          final identity = MealTripsOtherStrings.CAT_NAME + catUid;
          MealTripsHelperFunctions.setAProvider(
            provider: globalBooleanProvider(identity),
            value: true, ref: ref
          );

          final msg = result.data?.responseMessage;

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
    finally{ref.invalidate(globalBooleanProvider(newIdentity));}
  }
}
