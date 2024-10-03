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


  Future<GenericResponseModel> logout() async {
    MealTripsHelperFunctions.setAProvider(
      provider: globalBooleanProvider(MealTripsOtherStrings.LOGOUT),
      value: true, ref: ref
    );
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
          ref.read(homeDetailsProvider.notifier).setVendorProfile = result.data;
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
        responseMessage: MealTripsOtherStrings.FAILED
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
          ref.read(homeDetailsProvider.notifier).setVendorProfile = result.data;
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
        responseMessage: MealTripsOtherStrings.FAILED
      );
    }
  }
}
