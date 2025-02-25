import 'dart:developer' as marach show log;

import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:url_launcher/url_launcher.dart';

final accountProvider =
    StateNotifierProvider<AccountNotifier, AsyncValue<GenericResponseModel?>>(
        (ref) {
  return AccountNotifier(ref);
});

class AccountNotifier extends StateNotifier<AsyncValue<GenericResponseModel?>> {
  AccountNotifier(this.ref)
      : accountRepo = ref.read(accountRepoProvider),
        super(const AsyncData(null));

  final Ref ref;
  final AccountRepo accountRepo;

  GetVendorVouchersResponseModel? _vendorVouchers;
  GenericResponseModel? _referralLink;
  GetProgramsResponseModel? _activePrograms;
  GetEarningsResponseModel? _myEarnings;
  TxnResponseModel? _vendorTxns;

  GetVendorVouchersResponseModel? get getVendorCoupons => _vendorVouchers;
  GenericResponseModel? get getVendorReferralLink => _referralLink;
  GetProgramsResponseModel? get getActivePrograms => _activePrograms;
  GetEarningsResponseModel? get getMyEarnings => _myEarnings;
  TxnResponseModel? get getVendorTxns => _vendorTxns;

  Future<GenericResponseModel> fetchVendorTxns() async {
    state = const AsyncLoading();
    try {
      final response = await accountRepo.getVendorTxns();

      final result = await response.when(
        successful: (result) async {
          _vendorTxns = result.data;
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage: result.data?.message ??
                  MealTripsOtherStrings.PSWRD_RESET_SUCCESS);
        },
        error: (error) async {
          final responseMessage = error.error.message;

          return GenericResponseModel(
              isSuccessful: false, responseMessage: responseMessage);
        },
      );

      return result;
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> logout() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.LOGOUT),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.logout();

      final result = await response.when(
          successful: (result) async {
            final responseMessage = result.data?.message;

            //0 For redirecting to the Login screen
            await ref
                .read(robinStorageProvider)
                .set(MealTripsOtherStrings.VENDOR_APP_STATUS, 0.toString());
            await OneSignal.logout();

            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) async => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.LOGOUT));
    }
  }

  Future<GenericResponseModel> updatePersonalDetails() async {
    state = const AsyncLoading();
    try {
      const personalDetails = MealTripsOtherStrings.PERSONAL_DETAILS;
      final firstName = ref.read(globalStringProvider(
          personalDetails + MealTripsOtherStrings.FIRST_NAME));
      final lastName = ref.read(globalStringProvider(
          personalDetails + MealTripsOtherStrings.LAST_NAME));
      final phoneNumber = ref.read(
          globalStringProvider(personalDetails + MealTripsOtherStrings.PHONE));
      final acctNumber = ref.read(globalStringProvider(
          personalDetails + MealTripsOtherStrings.ACCT_NO));
      final username = ref.read(globalStringProvider(
          personalDetails + MealTripsOtherStrings.USERNAME));

      final bankData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK))
              as BankData;
      final bankId = bankData.id;

      final acctName = ref.read(globalStringProvider(
          personalDetails + MealTripsOtherStrings.ACCT_NAME));
      final imageFile = ref
          .watch(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));

      String? imageUrl;
      if (imageFile != null) {
        imageUrl =
            await ref.read(businesDetailsProvider.notifier).uploadToCloudinary(
                  pickedImage: imageFile,
                );
        if (imageUrl == null) {
          throw MealTripsOtherStrings.PICTURE_UPLOAD_FAILED;
        }
      }

      final updateDetailsModel = UpdatePersonalDetailsModel(
          firstname: firstName,
          lastname: lastName,
          username: username,
          phone: phoneNumber,
          accountName: acctName,
          accountNumber: acctNumber,
          bankId: bankId,
          imageUrl: imageUrl);

      final response =
          await accountRepo.updatePersonalDetails(data: updateDetailsModel);

      final result = response.when(
          successful: (result) {
            ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
            ref.invalidate(
                globalObjectProvider(MealTripsOtherStrings.SELECT_BANK));
            ref.invalidate(
                globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));

            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) => GenericResponseModel(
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

  Future<GenericResponseModel> updateBusinessDetails() async {
    state = const AsyncLoading();
    try {
      const bizDetails = MealTripsOtherStrings.BIZ_DETAILS;

      final businessName = ref.read(
          globalStringProvider(bizDetails + MealTripsOtherStrings.BIZ_NAME));
      final streetAddress = ref.read(globalStringProvider(
          bizDetails + MealTripsOtherStrings.STREET_ADDRESS));
      final prepTime = ref.read(
          globalStringProvider(bizDetails + MealTripsOtherStrings.PREP_TIME));

      final countryData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_COUNTRY))
              as CountryData?;
      final stateData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE))
              as StateData?;
      final lgaData =
          ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA))
              as LgaData?;

      final countryId = countryData?.id;
      final stateId = stateData?.id;
      final lgaId = lgaData?.id;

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

      final businessDataModel = UpdateBusinessDetailsModel(
          address: streetAddress,
          businessName: businessName,
          countryId: countryId ?? 1,
          prepTime: int.parse(prepTime),
          lgaId: lgaId ?? 131,
          stateId: stateId ?? 7,
          openingDays: listOfSelectedDays,
          endTime: listOfClosingHours,
          startTime: listOfOpeningHours);

      final response =
          await accountRepo.updateBusinessDetails(data: businessDataModel);

      final result = response.when(
          successful: (result) {
            ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
            ref.read(menuProvider.notifier).fetchTodayAvailability();
            ref.read(menuProvider.notifier).fetchOpeningHours();
            MealTripsHelperFunctions.resetProvidersUsedInCompleteProfile(
                ref: ref);

            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> getVouchersAndCategories() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsRoutes.MANAGE_VOUCHER),
        value: true,
        ref: ref);
    final response1 = await fetchVendorVouchers();
    if (response1.isSuccessful!) {
      final data =
          ref.read(businesDetailsProvider.notifier).getActiveCategories;
      if ((data ?? []).isEmpty) {
        final response2 = await ref
            .read(businesDetailsProvider.notifier)
            .fetchProductCategories();
        ref.invalidate(globalBooleanProvider(MealTripsRoutes.MANAGE_VOUCHER));
        return response2;
      } else {
        ref.invalidate(globalBooleanProvider(MealTripsRoutes.MANAGE_VOUCHER));
        return GenericResponseModel(isSuccessful: true);
      }
    } else {
      ref.invalidate(globalBooleanProvider(MealTripsRoutes.MANAGE_VOUCHER));
      return response1;
    }
  }

  Future<GenericResponseModel> fetchVendorVouchers() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.VOUCHER),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getAllVouchers();

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.message;
          _vendorVouchers = result.data;
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.VOUCHER));
    }
  }

  Future<GenericResponseModel> activateOrDeactivateVoucher(
      {required int voucherId, required String uuid}) async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(uuid), value: true, ref: ref);
    try {
      final response = await accountRepo.toggleVoucherActivation(
          voucherId: voucherId.toString());

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.responseMessage;

          final indexOfVoucher = _vendorVouchers?.data?.data
              ?.indexWhere((voucher) => voucher.id == voucherId);

          if (indexOfVoucher != null && indexOfVoucher != -1) {
            final activeValue =
                _vendorVouchers?.data?.data?[indexOfVoucher].isActive;
            if (activeValue == 1) {
              _vendorVouchers?.data?.data?[indexOfVoucher].isActive = 0;
            } else {
              _vendorVouchers?.data?.data?[indexOfVoucher].isActive = 1;
            }
          }

          //Controls showing revoke or enable voucher.
          final newText = MealTripsOtherStrings.ENABLE_VOUCHER + uuid;
          MealTripsHelperFunctions.toggleABooleanProvider(
              provider: globalBooleanProvider(newText), ref: ref);

          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(uuid));
    }
  }

  Future<GenericResponseModel> deleteVoucher(
      {required int voucherId, required String uuid}) async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(uuid + voucherId.toString()),
        value: true,
        ref: ref);

    try {
      final response =
          await accountRepo.deleteVoucher(voucherId: voucherId.toString());

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.responseMessage;

          _vendorVouchers?.data?.data
              ?.removeWhere((voucher) => voucher.id == voucherId);

          //Alert the manage voucher screen to show an empty state
          if ((_vendorVouchers?.data?.data ?? []).isEmpty) {
            MealTripsHelperFunctions.setAProvider(
                value: true,
                ref: ref,
                provider:
                    globalBooleanProvider(MealTripsOtherStrings.NO_VOUCHERS));
          }

          //Hide the deleted voucher (remove it from the UI)
          final identity = uuid + MealTripsOtherStrings.DELETE;
          MealTripsHelperFunctions.setAProvider(
              value: true, ref: ref, provider: globalBooleanProvider(identity));

          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(uuid + voucherId.toString()));
    }
  }

  Future<GenericResponseModel> createVoucher(
      {required String name,
      required String desc,
      String? couponCode,
      required String usage,
      required String amount,
      required String expiryDate}) async {
    state = const AsyncLoading();
    try {
      final selectedCouponOption =
          ref.read(globalStringProvider(MealTripsOtherStrings.COUPON_OPTION));

      final selectedCategoryNames =
          ref.read(globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS))
              as List?;
      final categories =
          ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
      List<int> listOfCatIds = [];

      if (selectedCategoryNames?.length == 10) {
        listOfCatIds = [0];
      } else {
        final selectedCategories = (categories).where((category) =>
            (selectedCategoryNames ?? []).contains(category.categoryName));

        for (CategoryData cat in selectedCategories) {
          listOfCatIds.add(cat.id?.toInt() ?? 0);
        }
      }

      final selectedUsers = ref.read(
          globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS));
      final eligibleUsers = selectedUsers.toLowerCase().split(' ').join('-');

      String amountType = ref
          .read(globalStringProvider(MealTripsOtherStrings.FIXED))
          .toLowerCase();
      if (amountType.isEmpty) {
        amountType = MealTripsOtherStrings.FIXED.toLowerCase();
      }

      final addedEmails =
          ref.read(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL))
              as List?;
      final usersEmail = List<String>.from(addedEmails ?? []);

      final voucherModel = CreateOrEditVoucherRequestModel(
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
          usersEmail: usersEmail);

      final response = await accountRepo.createVoucher(data: voucherModel);

      final result = response.when(
          successful: (result) {
            final responseMessage = result.data?.message;
            MealTripsHelperFunctions.resetProvidersUsedInCreatingVoucher(ref);

            MealTripsHelperFunctions.setAProvider(
                ref: ref,
                value: result.data?.data?.couponCode,
                provider: globalStringProvider(
                    MealTripsOtherStrings.UR_VOUCHER_CREATED));
            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (e) {
      marach.log(e.toString());
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> editVoucher(
      {required String name,
      required String desc,
      required String usage,
      required String amount,
      required String expiryDate,
      required String voucherId}) async {
    state = const AsyncLoading();
    try {
      final selectedCategoryNames =
          ref.read(globalObjectProvider(MealTripsOtherStrings.DISPLAY_CATS))
              as List?;
      final categories =
          ref.read(businesDetailsProvider.notifier).getActiveCategories ?? [];
      List<int> listOfCatIds = [];

      if (selectedCategoryNames?.length == 10) {
        listOfCatIds = [0];
      } else {
        final selectedCategories = (categories).where((category) =>
            (selectedCategoryNames ?? []).contains(category.categoryName));

        for (CategoryData cat in selectedCategories) {
          listOfCatIds.add(cat.id?.toInt() ?? 0);
        }
      }

      final selectedUsers = ref.read(
          globalStringProvider(MealTripsOtherStrings.CHOOSE_ELIGIBLE_USERS));
      final eligibleUsers = selectedUsers.toLowerCase().split(' ').join('-');

      final amountType = ref
          .read(globalStringProvider(MealTripsOtherStrings.FIXED))
          .toLowerCase();

      final addedEmails =
          ref.read(globalObjectProvider(MealTripsOtherStrings.USERS_EMAIL))
              as List?;
      final usersEmail = List<String>.from(addedEmails ?? []);

      final voucherModel = CreateOrEditVoucherRequestModel(
          name: name,
          description: desc,
          categories: listOfCatIds,
          eligibleUsers: eligibleUsers,
          usage: int.tryParse(usage) ?? 0,
          amountType: amountType,
          amount: double.tryParse(amount) ?? 0.0,
          expiryDate: expiryDate,
          usersEmail: usersEmail);

      final response = await accountRepo.editVoucher(
          voucherId: voucherId, data: voucherModel);

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.responseMessage;
          MealTripsHelperFunctions.resetProvidersUsedInCreatingVoucher(ref);
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  responseMessage ?? MealTripsOtherStrings.SUCCESSFUL);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      state = const AsyncData(null);
    }
  }

  Future<GenericResponseModel> getActiveReferralPrograms() async {
    MealTripsHelperFunctions.setAProvider(
        provider:
            globalBooleanProvider(MealTripsOtherStrings.REFERRAL_LINK_COPIED),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getActiveReferralPrograms();

      final result = response.when(
        successful: (result) {
          _activePrograms = result.data;
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(
          globalBooleanProvider(MealTripsOtherStrings.REFERRAL_LINK_COPIED));
    }
  }

  Future<GenericResponseModel> getEarnings(String progamCode) async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.MY_EARNINGS),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getEarnings(programCode: progamCode);

      final result = response.when(
          successful: (result) {
            _myEarnings = result.data;
            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    result.data?.message ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.MY_EARNINGS));
    }
  }

  Future<GenericResponseModel> getMyReferrals() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.VIEW_PERFOMANCE),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getReferrals();

      final result = response.when(
        successful: (result) {
          final responseMessage = result.data?.message;
          return GenericResponseModel(
              isSuccessful: true,
              responseMessage:
                  responseMessage ?? MealTripsOtherStrings.SUCCESSFUL,
              data: result.data?.data?.data);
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
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(
          globalBooleanProvider(MealTripsOtherStrings.VIEW_PERFOMANCE));
    }
  }

  Future<GenericResponseModel> getMyProgramsAndMyEarnings() async {
    _activePrograms = null;
    _myEarnings = null;
    const text = MealTripsOtherStrings.REFERAL_PROGRAM +
        MealTripsOtherStrings.MY_EARNINGS;
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(text), value: true, ref: ref);

    final response1 = await getActiveReferralPrograms();
    if (!response1.isSuccessful!) {
      ref.invalidate(globalBooleanProvider(text));
      return response1;
    }

    final programCode = _activePrograms?.data?.data?.firstOrNull?.id;
    if (programCode == null) {
      ref.invalidate(globalBooleanProvider(text));
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.NO_PROGRAMS_YET);
    }
    final response2 = await getEarnings(programCode ?? '');
    if (!response2.isSuccessful!) {
      ref.invalidate(globalBooleanProvider(text));
      return response2;
    }

    ref.invalidate(globalBooleanProvider(text));
    return GenericResponseModel(
        isSuccessful: true, responseMessage: MealTripsOtherStrings.SUCCESSFUL);
  }

  Future<GenericResponseModel> getPhoneCallNumber() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.CALL),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getPhoneCallNumber();

      final result = response.when(
          successful: (result) async {
            final callLink = result.data?.data as String?;
            final tel = callLink?.replaceFirst('tel:+', '+');
            return GenericResponseModel(
                isSuccessful: true,
                responseMessage: tel ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) async => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.CALL));
    }
  }

  Future<GenericResponseModel> getWhatsAppChatNumber() async {
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(MealTripsOtherStrings.CHAT),
        value: true,
        ref: ref);

    try {
      final response = await accountRepo.getWhatsAppNumber();

      final result = response.when(
          successful: (result) {
            Uri uri = Uri.parse(result.data?.data ?? '');
            String? phoneNumber = uri.queryParameters['phone'];
            return GenericResponseModel(
                isSuccessful: true,
                responseMessage:
                    phoneNumber ?? MealTripsOtherStrings.SUCCESSFUL);
          },
          error: (error) => GenericResponseModel(
              isSuccessful: false, responseMessage: error.error.message));

      return result;
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    } finally {
      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.CHAT));
    }
  }

  Future<GenericResponseModel> chatWithSupport(String phoneNumber) async {
    String text = 'Hello MealTrips, I need help with';
    String encodedText = Uri.encodeComponent(text);
    String androidUrl = "whatsapp://send?phone=$phoneNumber&text=$encodedText";

    String iosUrl = "https://wa.me/$phoneNumber?text=$encodedText";
    String webUrl =
        "https://api.whatsapp.com/send/?phone=$phoneNumber&text=$encodedText";

    try {
      if (Platform.isIOS) {
        if (await canLaunchUrl(Uri.parse(iosUrl))) {
          await launchUrl(Uri.parse(iosUrl),
              mode: LaunchMode.externalApplication);
        } else {
          await launchUrl(Uri.parse(webUrl),
              mode: LaunchMode.externalApplication);
        }
      } else {
        if (await canLaunchUrl(Uri.parse(androidUrl))) {
          await launchUrl(Uri.parse(androidUrl),
              mode: LaunchMode.externalApplication);
        } else {
          await launchUrl(Uri.parse(webUrl),
              mode: LaunchMode.externalApplication);
        }
      }
      return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL);
    } catch (_) {
      return GenericResponseModel(
          isSuccessful: false,
          responseMessage: MealTripsOtherStrings.ERR_OCCURED);
    }
  }

  Future<GenericResponseModel> callSupport(String phoneNumber) async {
    final Uri url = Uri(scheme: 'tel', path: phoneNumber);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        throw MealTripsOtherStrings.CANNOT_PLACE_CALL;
      }
      return GenericResponseModel(
          isSuccessful: true,
          responseMessage: MealTripsOtherStrings.SUCCESSFUL);
    } catch (e) {
      return GenericResponseModel(
          isSuccessful: false, responseMessage: e.toString());
    }
  }

  Future<GenericResponseModel> gotToUpdateProfileScreen() async {
    const homeUpdate =
        MealTripsOtherStrings.HOME + MealTripsOtherStrings.UPDATE_PROFILE;
    MealTripsHelperFunctions.setAProvider(
        provider: globalBooleanProvider(homeUpdate), value: true, ref: ref);

    ref.invalidate(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));

    final response1 =
        await ref.read(businesDetailsProvider.notifier).getStates();
    if (!response1.isSuccessful!) {
      ref.invalidate(globalBooleanProvider(homeUpdate));
      return response1;
    }

    final response2 = await ref
        .read(businesDetailsProvider.notifier)
        .getBanks(isInPostAuth: false);
    if (!response2.isSuccessful!) {
      ref.invalidate(globalBooleanProvider(homeUpdate));
      return response2;
    }

    final vendorProfile =
        ref.read(homeDetailsProvider.notifier).getVendorProfile;
    if (vendorProfile == null) {
      final response3 =
          await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
      if (!response3.isSuccessful!) {
        ref.invalidate(globalBooleanProvider(homeUpdate));
        return response3;
      }
    }

    final data = vendorProfile?.data;
    MealTripsHelperFunctions.initializeBankDetails(
        ref: ref, bankName: data?.bank?.bankName ?? '');
    MealTripsHelperFunctions.initializeStateDetails(
        ref: ref, stateName: data?.state?.name ?? '');
    MealTripsHelperFunctions.initializeOrResetAvailablePeriods(ref: ref);

    final response4 =
        await ref.read(businesDetailsProvider.notifier).fetchLGAs();
    if (!response4.isSuccessful!) {
      ref.invalidate(globalBooleanProvider(homeUpdate));
      return response4;
    }
    MealTripsHelperFunctions.initializeLGADetails(
        ref: ref, lgaName: data?.lga?.name ?? '');

    ref.invalidate(globalBooleanProvider(homeUpdate));
    return GenericResponseModel(
        isSuccessful: true, responseMessage: MealTripsOtherStrings.SUCCESSFUL);
  }
}
