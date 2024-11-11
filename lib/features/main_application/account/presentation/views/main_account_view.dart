import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainAccountViewWidget extends ConsumerWidget {
  const MealTripsMainAccountViewWidget({super.key});

  @override
  Widget build(context, ref) {
    const homeUpdate = MealTripsOtherStrings.HOME + MealTripsOtherStrings.UPDATE_PROFILE;
    const text = MealTripsOtherStrings.REFERAL_PROGRAM + MealTripsOtherStrings.MY_EARNINGS;

    final acctDetailsLoading = ref.watch(accountProvider) is AsyncLoading;
    final updateProfileLoading = ref.watch(globalBooleanProvider(homeUpdate)) ?? false;
    final logoutLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.LOGOUT)) ?? false;
    final voucherAndCategoriesLoading = ref.watch(globalBooleanProvider(MealTripsRoutes.MANAGE_VOUCHER)) ?? false;
    final referralLoading = ref.watch(globalBooleanProvider(text)) ?? false;

    final isLoading = acctDetailsLoading || updateProfileLoading ||
      logoutLoading || voucherAndCategoriesLoading || referralLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          backgroundColor: MealTripsColors.uploadProductBgColor,
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, kToolbarHeight, 15, 20),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: MealTripsCustomContainer(
                      height: 80.h, width: 80.h,
                      child: const FittedBox(
                        fit: BoxFit.fill,
                        child: MealTripsImageLoaderWidget(
                          imagePath: MealTripsImageStrings.ONBOARDING_RECT
                        )
                      ),
                    ),
                  ),
                  Gap(10.h),
                  Consumer(
                    builder: (_, ref, __) {
                      final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                      final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

                      if(isLoading ?? false){
                        return MealTripsLoadingIndicatorWidget(
                          color: MealTripsColors.vendorSideBgColor,
                          size: 15,
                        );
                      }
                  
                      if(vendorData == null){
                        return  MealTripsRefreshWidget(
                          onRefresh: () async{
                            final response = await ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();
                            if(context.mounted && !response.isSuccessful!){
                              await showSuccessOrFailureNotification(context: context, response: response);
                            }
                          }
                        );
                      }

                      final bizName = vendorData.data?.profile?.businessName;
                      final email = vendorData.data?.email;

                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            bizName ?? '',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontSize: MealTripsFontSizes.size16
                            ),
                          ),
                          Gap(5.h),
                          Text(
                            email ?? '',
                            style: Theme.of(context).textTheme.bodySmall
                          ),
                        ],
                      );
                    }
                  ),
                  
                  Gap(5.h),

                  MealTripsCustomContainer(
                    radius: 50,
                    padding: const EdgeInsets.fromLTRB(7, 2, 7, 2),
                    color: MealTripsColors.vendorSideBgColor,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          MealTripsOtherStrings.WALLET_BALANCE,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MealTripsColors.white
                          )
                        ),
                        Consumer(
                          builder: (_, ref, __) {
                            final walletBalance = ref.read(homeDetailsProvider.notifier).getWalletBalance;
                            return Text(
                              MealTripsOtherStrings.COLON + MealTripsOtherStrings.N + (walletBalance?.data.toString() ?? ''),
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: MealTripsColors.white,
                                fontWeight: MealTripsFontWeights.black
                              )
                            );
                          }
                        ),
                        Gap(5.w),
                        Icon(Icons.arrow_forward_ios_outlined, color: MealTripsColors.white, size: 10,)
                      ],
                    ),
                  ),
        
                  Gap(30.h),
                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.person,
                    title: MealTripsOtherStrings.BIZ_INFO,
                    subtitle: MealTripsOtherStrings.BIZ_INFO_DESC,
                    addTrailingEdit: true,
                    showLoading: updateProfileLoading,
                    onTap: ()async{
                      ref.read(homeDetailsProvider.notifier).gotToUpdateProfileScreen().then(
                        (response) async{
                          if(context.mounted && !response.isSuccessful!){
                            await showSuccessOrFailureNotification(context: context, response: response);
                          }
                          else if(context.mounted){
                            context.pushNamed(MealTripsRoutes.EDIT_PROFILE);
                          }
                        }
                      );
                    }
                  ),

                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.security,
                    title: MealTripsOtherStrings.CHANGE_PSWRD,
                    subtitle: MealTripsOtherStrings.CHANGE_PSWRD_DESC,
                    onTap: ()async{
                      final didSignInWithGoogle = await ref.read(robinStorageProvider).getObject(
                        MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE,
                      ) as bool?;
                      
                      if(context.mounted && (didSignInWithGoogle ?? false)){
                        await showSuccessOrFailureNotification(
                          context: context,
                          response: GenericResponseModel(
                            isSuccessful: false,
                            responseMessage: MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE
                          )
                        );
                      }
                      else if(context.mounted){
                        context.pushNamed(MealTripsRoutes.FORGOT_PSWRD);
                      }
                    }
                  ),

                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.wallet_giftcard_rounded,
                    title: MealTripsOtherStrings.WALLET,
                    subtitle: MealTripsOtherStrings.WALLET_DESC,
                    showLoading: acctDetailsLoading,
                    onTap: ()async{
                      final response = await ref.read(accountProvider.notifier).getAllVendorTxns();
                      if(context.mounted && !response.isSuccessful!){
                        await showSuccessOrFailureNotification(context: context, response: response);
                      }
                      else if(context.mounted){
                        context.pushNamed(MealTripsRoutes.WALLET);
                      }
                    }
                  ),

                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.wallet_membership_sharp,
                    title: MealTripsOtherStrings.VOUCHER,
                    showLoading: voucherAndCategoriesLoading,
                    subtitle: MealTripsOtherStrings.MANAGE_VOUCHER,
                    onTap: ()async{                      
                      final response = await ref.read(accountProvider.notifier).getVouchersAndCategories();

                      if(context.mounted && !response.first!.isSuccessful!){
                        await showSuccessOrFailureNotification(context: context, response: response.first!);
                      }
                      else if(context.mounted && !(response.last?.isSuccessful ?? true)){
                        await showSuccessOrFailureNotification(context: context, response: response.first!);
                      }
                      else if(context.mounted && response.first!.isSuccessful! && response.last!.isSuccessful!){
                        context.pushNamed(MealTripsRoutes.MANAGE_VOUCHER);
                      }
                    }
                  ),

                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.headphones,
                    title: MealTripsOtherStrings.HELP_SUPPORT,
                    subtitle: MealTripsOtherStrings.HELP_ND_SUPPORT,
                    onTap: (){
                      context.pushNamed(MealTripsRoutes.HELP_SUPPORT);
                    },
                  ),
                  
                  MealTripsProfileInfoListTileWidget(
                    leadingIcon: Icons.share,
                    title: MealTripsOtherStrings.REFERAL_PROGRAM,
                    subtitle: MealTripsOtherStrings.REFERRAL_DESC,
                    showLoading: referralLoading,
                    onTap: ()async{
                      final response = await ref.read(accountProvider.notifier).getMyProgramsAndMyEarnings();
                      if(context.mounted && !response.isSuccessful!){
                        await showSuccessOrFailureNotification(context: context, response: response);
                      }
                      else if(context.mounted){
                        ref.invalidate(globalIntProvider(MealTripsOtherStrings.REFERAL_PROGRAM));
                        context.pushNamed(MealTripsRoutes.REFERRAL_SCREEN);
                      }
                    }
                  ),
                  
                  Gap(20.h),
                  GestureDetector(
                    onTap: () async {
                      showLogoutDialog(context).then(
                        (result) async{
                          if(result ?? false){
                            final response = await ref.read(accountProvider.notifier).logout();
                            if(context.mounted){
                              await showSuccessOrFailureNotification(context: context, response: response);
                              if(response.isSuccessful! && context.mounted){
                                context.goNamed(MealTripsRoutes.SIGN_IN);
                              }
                            }
                          }
                        }
                      );
                    },
                    
                    child: Row(
                      children: [
                        const Icon(Iconsax.logout),
                        Gap(20.h),
                        Text(
                          MealTripsOtherStrings.LOGOUT,
                          style: Theme.of(context).textTheme.headlineSmall
                        ),
                        const Spacer(),
                        MealTripsTwoWidgetsScalingAnimatedSwitcher(
                          condition: logoutLoading,
                          secondChild: MealTripsLoadingIndicatorWidget(
                            size: 15, color: MealTripsColors.vendorSideBgColor
                          ),
                          firstChild: Icon(
                            Icons.arrow_forward_ios_outlined,
                            size: 13, color: MealTripsColors.lightBlack
                          )
                        ),
                        const Gap(3)
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      )
    );
  }
}