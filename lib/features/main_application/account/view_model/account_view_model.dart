import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

final accountProvider = StateNotifierProvider<AccountNotifier,
    AsyncValue<GenericResponseModel?>>((ref) {
  return AccountNotifier(ref);
});

class AccountNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  AccountNotifier(this.ref)
    : accountRepo = ref.read(accountRepoProvider),
      super(const AsyncData(null));

  final Ref ref;
  final AccountRepo accountRepo;

  Future<GenericResponseModel> getVendorTxns() async {
    state = const AsyncLoading();
    try{
      final response = await accountRepo.getVendorTxns();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.responseMessage;
          state = AsyncData(result.data);
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.PSWRD_RESET_SUCCESS
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          state = AsyncError(error, StackTrace.current);

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (_){
      state = const AsyncData(null);
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> logout() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.LOGOUT),
      value: true, ref: ref
    );

    try{
      final response = await accountRepo.logout();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;

          await ref.read(robinStorageProvider).saveObject(
            MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
            false
          );
          
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LOGOUT));
          
          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: responseMessage ?? MealTripsOtherStrings.PSWRD_RESET_SUCCESS
          );
        },

        error: (error) async {
          final responseMessage = error.error.message;
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LOGOUT));

          return GenericResponseModel(
            isSuccessful: false,
            responseMessage: responseMessage
          );
        },
      );

      return result;
    }
    catch (e){
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LOGOUT));
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
  }



  Future<GenericResponseModel> updatePersonalDetails() async {
    state = const AsyncLoading();
    try{
      const personalDetails = MealTripsOtherStrings.PERSONAL_DETAILS;
      final firstName = ref.read(globalStringProvider(personalDetails + MealTripsOtherStrings.FIRST_NAME));
      final lastName = ref.read(globalStringProvider(personalDetails + MealTripsOtherStrings.LAST_NAME));
      final phoneNumber = ref.read(globalStringProvider(personalDetails + MealTripsOtherStrings.PHONE));
      final acctNumber = ref.read(globalStringProvider(personalDetails + MealTripsOtherStrings.ACCT_NO));

      final bankData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK)) as BankData;
      final bankId = bankData.id;

      final acctName = ref.read(globalStringProvider(personalDetails + MealTripsOtherStrings.ACCT_NAME));

      final updateDetailsModel = UpdatePersonalDetailsModel(
        firstname: firstName,
        lastname: lastName,
        phone: '+234$phoneNumber',
        accountName: acctName,
        accountNumber: acctNumber,
        bankId: bankId
      );
      
      final response = await accountRepo.updatePersonalDetails(data: updateDetailsModel);

      final result = response.when(
        successful: (result) {
          state = const AsyncData(null);
          ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();
          ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK));

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },
        error: (error) {
          state = const AsyncData(null);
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



  Future<GenericResponseModel> updateBusinessDetails() async {
    state = const AsyncLoading();
    try{
      const bizDetails = MealTripsOtherStrings.BIZ_DETAILS;

      final businessName = ref.read(globalStringProvider(bizDetails + MealTripsOtherStrings.BIZ_NAME));
      final streetAddress = ref.read(globalStringProvider(bizDetails + MealTripsOtherStrings.STREET_ADDRESS));
      final prepTime = ref.read(globalStringProvider(bizDetails + MealTripsOtherStrings.PREP_TIME));
      
      final countryData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY)) as CountryData?;
      final stateData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE)) as StateData?;
      final lgaData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA)) as LgaData?;

      final countryId = countryData?.id;
      final stateId = stateData?.id;
      final lgaId = lgaData?.id;

      List<String> listOfSelectedDays = [];
      List<String> listOfOpeningHours = [];
      List<String> listOfClosingHours = [];
      
      for (var dayOfWeek in listOfWeekDays){
        final dayIsSelected = ref.read(globalBooleanProvider(dayOfWeek)) ?? false;
        if(dayIsSelected){
          listOfSelectedDays.add(dayOfWeek.toLowerCase());
          
          final openingIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
          final closingIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

          final selectedOpeningHour = ref.read(globalStringProvider(openingIdentity));
          final selectedClosingHour = ref.read(globalStringProvider(closingIdentity));
          
          listOfOpeningHours.add(selectedOpeningHour);
          listOfClosingHours.add(selectedClosingHour);
        }
      }

      final allDayIsSelected = ref.read(globalBooleanProvider(MealTripsOtherStrings.ALL_DAY));
      if(allDayIsSelected ?? false){

        listOfSelectedDays.clear();
        
        final newList = listOfWeekDays.where(
          (item) => item != MealTripsOtherStrings.ALL_DAY
        ).toList();
        
        for(var item in newList){
          listOfSelectedDays.add(item.toLowerCase());
        }

        const allDayOpeningIdentity = MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.OPENS;
        const allDayClosingIdentity = MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.CLOSES;

        final selectedAllDayOpeningHour = ref.read(globalStringProvider(allDayOpeningIdentity));
        final selectedAllDayClosingHour = ref.read(globalStringProvider(allDayClosingIdentity));

        listOfOpeningHours = List.generate(
          7,
          (_) => selectedAllDayOpeningHour
        );

        listOfClosingHours = List.generate(
          7,
          (_) => selectedAllDayClosingHour
        );
      }

      final businessDataModel = UpdateBusinessDetailsModel(
        address: streetAddress,
        businessName: businessName,
        countryId: countryId ?? 1,
        prepTime: int.parse(prepTime),
        lgaId: lgaId ?? 131,
        stateId: stateId ?? 7,
        openingDays: listOfSelectedDays,
        endTime: listOfClosingHours,
        startTime: listOfOpeningHours
      );
      
      final response = await accountRepo.updateBusinessDetails(data: businessDataModel);

      final result = response.when(
        successful: (result) {          
          ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();
          MealTripsHelperFunctions.resetProvidersUsedInCompleteProfile(ref: ref);
          state = const AsyncData(null);

          return GenericResponseModel(
            isSuccessful: true,
            responseMessage: result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL
          );
        },
        error: (error) {
          state = const AsyncData(null);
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



  Future<GenericResponseModel> getVendorVouchers() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.VOUCHER),
      value: true, ref: ref
    );

    try{
      final response = await accountRepo.getAllVouchers();

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;          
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
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.VOUCHER));}
  }



  Future<GenericResponseModel> activateOrDeactivateVoucher(String voucherId) async {
    try{
      final response = await accountRepo.toggleVoucherActivation(voucherId: voucherId);

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message;          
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
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{}
  }



   Future<GenericResponseModel> createVoucher({
    required String name,
    required String desc,
    String? couponCode,
    required String usage,
    required String amount,
    required String expiryDate
   }) async {
    state = const AsyncLoading();
    try{
      final selectedCouponOption = ref.read(globalStringProvider(MealTripsOtherStrings.COUPON_OPTION));

      final selectedCategoryNames = ref.read(globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS)) as List?;
      final categories = ref.read(businesDetailsProvider.notifier).getCategoriesData ?? [];
      List<int> listOfCatIds = [];

      if(selectedCategoryNames?.length == 10){
        listOfCatIds = [0];
      }
      else{
        final selectedCategories = (categories).where(
          (category) => (selectedCategoryNames ?? []).contains(category.categoryName)
        );
        
        for(CategoryData cat in selectedCategories){
          listOfCatIds.add(cat.id);
        }
      }

      final selectedUsers = ref.read(globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS));
      final eligibleUsers = selectedUsers.toLowerCase().split(' ').join('-');

      final amountType = ref.read(globalStringProvider(MealTripsOtherStrings.FIXED)).toLowerCase();

      final addedEmails = ref.read(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL)) as List?;
      final usersEmail = List<String>.from(addedEmails ?? []);

      final voucherModel = CreateVoucherRequestModel(
        name: name,
        description: desc,
        couponOption: selectedCouponOption.toLowerCase(),
        categories: listOfCatIds,
        eligibleUsers: eligibleUsers,
        usage: int.tryParse(usage) ?? 0,
        amountType: amountType,
        amount: double.tryParse(amount) ?? 0.0,
        expiryDate: expiryDate,
        couponCode: couponCode,
        usersEmail: usersEmail
      );

      final response = await accountRepo.createVoucher(data: voucherModel);

      final result = await response.when(
        successful: (result) async{
          final responseMessage = result.data?.message; 
          MealTripsHelperFunctions.resetProvidersUsedInCreatingVoucher(ref);       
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
    catch (e){
      return GenericResponseModel(
        isSuccessful: false,
        responseMessage: MealTripsOtherStrings.ERR_OCCURED
      );
    }
    finally{state = const AsyncData(null);}
  }
}
