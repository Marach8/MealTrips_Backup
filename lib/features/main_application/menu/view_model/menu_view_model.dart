import 'package:mealtrips_vendor_v2/global_export.dart';

final menuProvider = StateNotifierProvider<MenuNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return MenuNotifier(ref);
});

class MenuNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  MenuNotifier(this.ref) : menuRepo = ref.read(menuRepoProvider),
    super(const AsyncData(null));

  final Ref ref;
  final MenuRepo menuRepo;

  WorkingPeriodsResponseModel? _openingHours;
  ToppingsResponseModel? _vendorToppings;
  ProductsResponseModel? _vendorProducts;
  OpenOrClosedResponseModel? _vendorIsOpenOrClosed;

  ProductsResponseModel? get getVendorProducts => _vendorProducts;
  ToppingsResponseModel? get getVendorToppings => _vendorToppings;  
  WorkingPeriodsResponseModel? get getOpeningHours => _openingHours;
  OpenOrClosedResponseModel? get getVendorIsOpenOrClosed => _vendorIsOpenOrClosed;


  Future<GenericResponseModel> getVendorOpeningHours() async {
    state = const AsyncLoading();
    try{
      final response = await menuRepo.getOpeningHours();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;
          _openingHours = result.data;
          state = const AsyncData(null);
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.PSWRD_RESET_SUCCESS
          );
        },

        error: (error) async {
          state = AsyncError(error, StackTrace.current);
          final responseMessage = error.error.message;      

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (e){
      state = const AsyncData(null);
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }    
  }



  Future<GenericResponseModel> getToppings() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.VENDOR_TOPPINGS),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.getToppings();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;
          _vendorToppings = result.data;
          if((result.data?.data?.toppings ?? []).isEmpty){
            throw MealTripsOtherStrings.NO_AVAILABLE_TOPPINGS;
          }
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch(e){
      if(e == MealTripsOtherStrings.NO_AVAILABLE_TOPPINGS){
        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: e.toString()
        );
      }
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.VENDOR_TOPPINGS));}
  }



  Future<GenericResponseModel> getAllProducts() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.UPLOAD_PRODUCT),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.getProducts();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;
          _vendorProducts = result.data;
          if((result.data?.data?.data ?? []).isEmpty){
            throw MealTripsOtherStrings.NO_PRODUCTS;
          }          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;       

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    } 
    catch(e){
      if(e == MealTripsOtherStrings.NO_PRODUCTS){
        return GenericResponseModel(
          isSuccessful: false,
          responseMessage: e.toString()
        );
      }
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.UPLOAD_PRODUCT));}
  }


  
  Future<GenericResponseModel> activateAProduct(String productId) async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(productId),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.activateAProduct(uid: productId);

      final result = await response.when(
        successful: (result) async{

          final indexOfProduct = _vendorProducts?.data?.data?.indexWhere(
            (product) => product.id == productId
          );

          if (indexOfProduct != null && indexOfProduct != -1) {
            _vendorProducts?.data?.data?[indexOfProduct].isActive = 1;
          }

          final responseMessage = result.data?.responseMessage;
          ref.invalidate(globalBooleanProvider(productId));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(productId));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      ref.invalidate(globalBooleanProvider(productId));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> deActivateAProduct(String productId) async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(productId),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.deActivateAProduct(uid: productId);

      final result = await response.when(
        successful: (result) async{
          
          final indexOfProduct = _vendorProducts?.data?.data?.indexWhere(
            (product) => product.id == productId
          );

          if (indexOfProduct != null && indexOfProduct != -1) {
            _vendorProducts?.data?.data?[indexOfProduct].isActive = 0;
          }
          
          final responseMessage = result.data?.responseMessage;
          ref.invalidate(globalBooleanProvider(productId));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(productId));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      ref.invalidate(globalBooleanProvider(productId));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> deleteAProduct(String productId) async {
    final id = productId + MealTripsRequestUrlStrings.DELETE_PRODUCT;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(id),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.deleteAProduct(uid: productId);

      final result = await response.when(
        successful: (result) async{
          
          _vendorProducts?.data?.data?.removeWhere(
            (product) => product.id == productId
          );   

          MealTripsHelperFunctions.toggleABooleanProvider(
            provider: globalBooleanProvider(MealTripsRequestUrlStrings.DELETE_PRODUCT),
            ref: ref
          );
          
          final responseMessage = result.data?.responseMessage;          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    } 
    finally{ref.invalidate(globalBooleanProvider(id));}
  }



  Future<GenericResponseModel> activateOrDeactivateTopping(String toppingId) async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(toppingId),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.activateOrDeactivateTopping(uid: toppingId);

      final result = await response.when(
        successful: (result) async{

          final indexOfTopping = _vendorToppings?.data?.toppings?.indexWhere(
            (topping) => topping.id == toppingId
          );

          if(indexOfTopping != null && indexOfTopping != -1) {
            final activeValue = _vendorToppings?.data?.toppings?[indexOfTopping].isActive;
            if(activeValue == 1){
              _vendorToppings?.data?.toppings?[indexOfTopping].isActive = 0;
            }
            else{
              _vendorToppings?.data?.toppings?[indexOfTopping].isActive = 1;
            }
          }

          final responseMessage = result.data?.responseMessage;
          ref.invalidate(globalBooleanProvider(toppingId));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(toppingId));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      ref.invalidate(globalBooleanProvider(toppingId));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> deleteATopping(String toppingId) async {
    final id = toppingId + MealTripsOtherStrings.TOPPINGS;
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(id),
      value: true, ref: ref
    );

    try{
      final response = await menuRepo.deleteATopping(uid: toppingId);

      final result = await response.when(
        successful: (result) async{

          _vendorToppings?.data?.toppings?.removeWhere(
            (topping) => topping.id == toppingId
          );
          
          MealTripsHelperFunctions.toggleABooleanProvider(
            provider: globalBooleanProvider(MealTripsOtherStrings.FREE_TOPPING),
            ref: ref
          );

          final responseMessage = result.data?.responseMessage;
          ref.invalidate(globalBooleanProvider(id));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(id));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      ref.invalidate(globalBooleanProvider(id));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }




  Future<GenericResponseModel> openOrCloseVendorShop() async {
    //For loading indication of the switch
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.CLOSE_SHOP),
      value: true, ref: ref
    );
    try{
      final response = await menuRepo.openOrCloseVendorShop();

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.message;
          _vendorIsOpenOrClosed = result.data;
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.CLOSE_SHOP));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },

        error: (error) => GenericResponseModel(
          isSuccessful: false,
          responseMessage: error.error.message
        ),
      );

      return result;
    }
    catch(e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.CLOSE_SHOP));}
  }
}
