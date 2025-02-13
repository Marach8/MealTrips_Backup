import 'dart:developer' as marach show log;

import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

final businesDetailsProvider =
    StateNotifierProvider<BusinessDetailsNotifier, AsyncValue<dynamic>>((ref) {
  return BusinessDetailsNotifier(ref);
});

class BusinessDetailsNotifier extends StateNotifier<AsyncValue<dynamic>> {
  BusinessDetailsNotifier(this.ref)
      : postAuthRepo = ref.read(postAuthRepoProvider),
        super(const AsyncData(null));

  final Ref ref;
  final PostAuthRepo postAuthRepo;

  List<CountryData>? _listOfCountryData;
  List<StateData>? _listOfStateData;
  List<LgaData>? _listOfLGAData;
  List<BankData>? _listOfBankData;
  List<CategoryData>? _listOfCategoryData;

  List<CountryData>? get getCountriesData => _listOfCountryData;
  List<StateData>? get getStatesData => _listOfStateData;
  List<LgaData>? get getLocalGovtsData => _listOfLGAData;
  List<BankData>? get getBanksData => _listOfBankData;
  List<CategoryData>? get getCategories => _listOfCategoryData;
  List<CategoryData>? get getActiveCategories =>
      _listOfCategoryData?.where((cat) => cat.isActive ?? false).toList();

  set setCategoriesData(List<CategoryData>? data) => _listOfCategoryData = data;

  Future<GenericResponseModel> getCountries() async {
    state = const AsyncLoading();
    try {
      final response1 = await completeVendorProfile(stage: 0);
      if (!response1.isSuccessful!) {
        throw response1.responseMessage ?? MealTripsOtherStrings.EMPTY_FIELD;
      }

      final response = await postAuthRepo.getCountries();

      final result = await response.when(
        successful: (result) async {
          final countriesData = result.data?.data;
          _listOfCountryData = countriesData?.whereType<CountryData>().toList();

          MealTripsHelperFunctions.setAProvider(
              ref: ref,
              provider:
                  globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY),
              value: _listOfCountryData?.first);
          MealTripsHelperFunctions.setAProvider(
              ref: ref,
              provider:
                  globalStringProvider(MealTripsOtherStrings.SELECT_COUNTRY),
              value: _listOfCountryData?.first.name);

          return GenericResponseModel(
              isSuccessful: true,
              responseMessage: MealTripsOtherStrings.SUCCESSFUL);
        },
        error: (error) async {
          final responseMessage = error.error.message;

          return GenericResponseModel(
              isSuccessful: false, responseMessage: responseMessage);
        },
      );

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: e.toString());
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> getStates() async {
    //Incase the vendor decides to select a different Country after selecting a Country,
    //or Network fails during the initial auto api call to get states,
    //then they should select new state, lga and street address entirely by
    //tapping on "Nigeria" (or any other country) in the countries dropdown
    ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LGA));
    ref.invalidate(globalStringProvider(MealTripsOtherStrings.SELECT_LGA));
    ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA));
    _listOfLGAData = null;

    ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.STATE));
    ref.invalidate(globalStringProvider(MealTripsOtherStrings.SELECT_STATE));
    ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE));
    _listOfStateData = null;

    final selectedCountryFromDropDown =
        ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY));
    final countryId = selectedCountryFromDropDown?.id;

    state = const AsyncLoading();
    try {
      final response = await postAuthRepo.getStates(countryId: countryId ?? 1);

      final result = await response.when(
          successful: (result) async {
            final statesData = result.data?.data;
            _listOfStateData = statesData?.whereType<StateData>().toList();

            //Set the state field to Benue (Remove lines under this comment for operation with multiple states)
            final autoSelectState =
                ref.read(globalBooleanProvider(MealTripsOtherStrings.BENUE));
            if (autoSelectState ?? false) {
              MealTripsHelperFunctions.setAProvider(
                  value: MealTripsOtherStrings.BENUE,
                  ref: ref,
                  provider:
                      globalStringProvider(MealTripsOtherStrings.SELECT_STATE));
              final benueData = _listOfStateData?.firstWhere(
                  (state) => state.id == 7,
                  orElse: () => StateData());
              MealTripsHelperFunctions.setAProvider(
                  value: benueData,
                  ref: ref,
                  provider:
                      globalObjectProvider(MealTripsOtherStrings.SELECT_STATE));
            }

            //Bring the state field into view
            await Future.delayed(const Duration(seconds: 1));
            MealTripsHelperFunctions.setAProvider(
                ref: ref,
                value: true,
                provider: globalBooleanProvider(MealTripsOtherStrings.STATE));

            return GenericResponseModel(
                isSuccessful: true,
                responseMessage: MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) async => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> fetchLGAs({int? id}) async {
    //Incase the vendor decides to select a different state after selecting a state,
    //then they should select new lga and street address entirely.
    ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LGA));
    ref.invalidate(globalStringProvider(MealTripsOtherStrings.SELECT_LGA));
    ref.invalidate(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA));
    _listOfLGAData = null;

    final selectedStateFromDropDown =
        ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE))
            as StateData;
    final stateId = selectedStateFromDropDown.id;

    state = const AsyncLoading();
    final response = await postAuthRepo.getLGAs(stateId: id ?? stateId ?? 0);

    final result = await response.when(
      successful: (result) async {
        final lgaData = result.data?.data;
        _listOfLGAData = lgaData?.whereType<LgaData>().toList();
        state = const AsyncData(null);
        //Bring the lga field into view
        await Future.delayed(const Duration(seconds: 1));
        MealTripsHelperFunctions.setAProvider(
            ref: ref,
            provider: globalBooleanProvider(MealTripsOtherStrings.LGA),
            value: true);

        return GenericResponseModel(
            isSuccessful: true,
            responseMessage: MealTripsOtherStrings.SUCCESSFUL);
      },
      error: (error) async {
        state = AsyncError(error, StackTrace.current);
        final responseMessage = error.error.message;

        return GenericResponseModel(
            isSuccessful: false, responseMessage: responseMessage);
      },
    );

    return result;
  }

  Future<GenericResponseModel> getBanks({bool? isInPostAuth}) async {
    state = const AsyncLoading();
    try {
      if (isInPostAuth ?? true) {
        final response1 = await completeVendorProfile(stage: 2);
        if (!response1.isSuccessful!) {
          throw response1.responseMessage ?? MealTripsOtherStrings.ERR_OCCURED;
        }
      }

      final response = await postAuthRepo.getAllBanks();

      final result = response.when(
        successful: (result) async {
          final banksData = result.data?.data;
          _listOfBankData = banksData?.whereType<BankData>().toList();
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage: MealTripsOtherStrings.SUCCESSFUL);
        },
        error: (error) async {
          final responseMessage = error.error.message;
          return GenericResponseModel(
              isSuccessful: false, responseMessage: responseMessage);
        },
      );

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: e.toString());
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> completeVendorProfile(
      {String? accountName, String? accountNumber, required int stage}) async {
    state = const AsyncLoading();
    try {
      final businessName =
          ref.read(globalStringProvider(MealTripsOtherStrings.BIZ_NAME));
      final businessType = await ref
          .read(robinStorageProvider)
          .get((MealTripsOtherStrings.BIZ_TYPE));
      final prepTime =
          ref.read(globalStringProvider(MealTripsOtherStrings.PREP_TIME));
      final streetAddress =
          ref.read(globalStringProvider(MealTripsOtherStrings.STREET_ADDRESS));

      final countryData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY))
              as CountryData?;
      final stateData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE))
              as StateData?;
      final lgaData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA))
              as LgaData?;
      final bankData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK))
              as BankData?;

      final countryId = countryData?.id;
      final stateId = stateData?.id;
      final lgaId = lgaData?.id;
      final bankId = bankData?.id;

      List<String> listOfSelectedDays = [];
      List<String> listOfOpeningHours = [];
      List<String> listOfClosingHours = [];

      for (var dayOfWeek in listOfWeekDays) {
        final dayIsSelected =
            ref.read(globalBooleanProvider(dayOfWeek)) ?? false;
        if (dayIsSelected) {
          listOfSelectedDays.add(dayOfWeek.toLowerCase());

          final openingIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
          final closingIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

          final selectedOpeningHour =
              ref.read(globalStringProvider(openingIdentity));
          final selectedClosingHour =
              ref.read(globalStringProvider(closingIdentity));

          listOfOpeningHours.add(selectedOpeningHour);
          listOfClosingHours.add(selectedClosingHour);
        }
      }

      final allDayIsSelected =
          ref.read(globalBooleanProvider(MealTripsOtherStrings.ALL_DAY));
      if (allDayIsSelected ?? false) {
        listOfSelectedDays.clear();

        final newList = listOfWeekDays
            .where((item) => item != MealTripsOtherStrings.ALL_DAY)
            .toList();

        for (var item in newList) {
          listOfSelectedDays.add(item.toLowerCase());
        }

        const allDayOpeningIdentity =
            MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.OPENS;
        const allDayClosingIdentity =
            MealTripsOtherStrings.ALL_DAY + MealTripsOtherStrings.CLOSES;

        final selectedAllDayOpeningHour =
            ref.read(globalStringProvider(allDayOpeningIdentity));
        final selectedAllDayClosingHour =
            ref.read(globalStringProvider(allDayClosingIdentity));

        listOfOpeningHours = List.generate(7, (_) => selectedAllDayOpeningHour);

        listOfClosingHours = List.generate(7, (_) => selectedAllDayClosingHour);
      }

      final profileModel = CompleteProfileRequestModel(
          accountName: accountName?.trim(),
          accountNumber: int.tryParse(accountNumber ?? ''),
          address: streetAddress,
          bankId: bankId ?? 1,
          businessName: businessName,
          countryId: countryId ?? 1,
          prepTime: int.parse(prepTime),
          type: businessType.toLowerCase(),
          lgaId: lgaId ?? 131,
          stateId: stateId ?? 7,
          dayOfWeek: listOfSelectedDays,
          endTime: listOfClosingHours,
          startTime: listOfOpeningHours);

      final response = await postAuthRepo.completeUserProfile(
          data: profileModel, stage: stage);

      final result = response.when(
        successful: (result) {
          if (stage == 3) {
            MealTripsHelperFunctions.resetProvidersUsedInCompleteProfile(
                ref: ref);
          }

          return GenericResponseModel(
              isSuccessful: true,
              responseMessage: result.data?.responseMessage ??
                  MealTripsOtherStrings.SUCCESSFUL);
        },
        error: (error) {
          final responseMessage = error.error.message;

          return GenericResponseModel(
              isSuccessful: false, responseMessage: responseMessage);
        },
      );

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: MealTripsOtherStrings.FAILED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<String?> uploadToCloudinary(
      {required File pickedImage, String? uploadPreset}) async {
    final cloudinaryModel = CloudinaryRequestModel(
        imageFile: pickedImage,
        uploadPreset: uploadPreset ?? MealTripsOtherStrings.VENDOR_MEALS);

    final response =
        await postAuthRepo.uploadToCloudinary(data: cloudinaryModel);

    final result = response.when(
      successful: (result) {
        final secureUrl = result.data?.secureUrl;
        return secureUrl;
      },
      error: (error) {
        marach.log(error.error.message);
        return null;
      },
    );

    return result;
  }

  Future<GenericResponseModel> addAProduct(
      {required File pickedImage,
      required String productName,
      required String productDesc,
      List<ComboModel>? combo,
      required String price}) async {
    state = const AsyncLoading();
    try {
      final categoryData = ref.read(
              globalObjectProvider(MealTripsOtherStrings.SELECT_PRODUCT_CAT))
          as CategoryData;
      final categoryId = categoryData.id;

      final productType = ref.read(
          globalStringProvider(MealTripsOtherStrings.SELECT_PRODUCT_TYPE));

      final listOfItems = ref
          .read(globalObjectProvider(MealTripsOtherStrings.TOPPINGS)) as List?;
      List<ToppingModel> selectedToppings = [...(listOfItems ?? [])];
      final toppings = selectedToppings
          .map((selectedTopping) => selectedTopping.id ?? '')
          .toList();

      final imageUrl = await uploadToCloudinary(pickedImage: pickedImage);
      print(imageUrl);
      if (imageUrl != null) {
        final requestModel = AddOrEditProductRequestModel(
            name: productName,
            description: productDesc,
            type: productType.toLowerCase(),
            categoryId: categoryId?.toInt() ?? 0,
            price: price,
            images: [imageUrl],
            combo: combo,
            toppings: combo != null ? null : toppings as List<String>?);

        final response = await postAuthRepo.addAProduct(data: requestModel);

        final result = response.when(successful: (result) {
          ref.read(menuProvider.notifier).getAllProducts();
          MealTripsHelperFunctions.resetProvidersInTheUploadProductView(ref);
          //Reset the selection of any selected topping;
          for (ToppingModel topping in selectedToppings) {
            ref.invalidate(globalBooleanProvider(topping.images?.first ?? ''));
          }
          //Reset the list of selected toppings
          ref.invalidate(globalObjectProvider(MealTripsOtherStrings.TOPPINGS));

          return GenericResponseModel(
              isSuccessful: true,
              responseMessage: result.data?.responseMessage ??
                  MealTripsOtherStrings.SUCCESSFUL);
        }, error: (error) {
          return GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message);
        });

        return result;
      }

      print("ERROR");
      return GenericResponseModel(
          isSuccessful: false, responseMessage: MealTripsOtherStrings.FAILED);
    } catch (e) {
      print("ERROR");
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> addATopping(
      {required File pickedImage,
      required String productName,
      required String productDesc,
      required String isFree,
      int? productId,
      required String price}) async {
    state = const AsyncLoading();
    try {
      final imageUrl = await uploadToCloudinary(pickedImage: pickedImage);

      if (imageUrl != null) {
        final requestModel = AddOrEditToppingRequestModel(
            name: productName,
            description: productDesc,
            isFree: bool.parse(isFree.toLowerCase()),
            productId: productId,
            price: int.tryParse(price) ?? 0,
            images: [imageUrl]);

        final response = await postAuthRepo.addATopping(data: requestModel);

        final result = response.when(
            successful: (result) {
              ref.read(menuProvider.notifier).getToppings();
              MealTripsHelperFunctions.resetProvidersInTheUploadProductView(
                  ref);

              return GenericResponseModel(
                  isSuccessful: true,
                  responseMessage: result.data?.responseMessage ??
                      MealTripsOtherStrings.SUCCESSFUL);
            },
            error: (error) => GenericResponseModel(
                isSuccessful: false, responseMessage: error.error.message));

        return result;
      }
      return GenericResponseModel(
          isSuccessful: false, responseMessage: MealTripsOtherStrings.FAILED);
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> fetchProductCategories() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.FETCH_CATS),
        value: true,
        ref: ref);
    try {
      final response = await postAuthRepo.fetchProductCategories();

      final result = response.when(
          successful: (result) {
            _listOfCategoryData =
                result.data?.data?.data?.whereType<CategoryData>().toList();
            return GenericResponseModel(
              isSuccessful: true,
              responseMessage: MealTripsOtherStrings.SUCCESSFUL,
            );
          },
          error: (error) => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.FETCH_CATS));
    }
  }
}
