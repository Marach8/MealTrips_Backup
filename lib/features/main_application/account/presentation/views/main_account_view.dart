import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainAccountViewWidget extends ConsumerWidget {
  const MealTripsMainAccountViewWidget({super.key});

  @override
  Widget build(context, ref) {
    final logoutLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.LOGOUT)) ?? false;

    return MealTripsAbsorbPointerWidget(
      shouldAbsorb: logoutLoading,
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(0, kToolbarHeight, 0, 20.h),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              Consumer(
                builder: (_, ref, __) {
                  final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER)) ?? false;
                  final vendorProfile = ref.read(homeDetailsProvider.notifier).getVendorProfile;
                  final data = vendorProfile?.data;
                  final imageFile = ref.watch(globalImageFileProvider(MealTripsOtherStrings.UPLOAD_IMAGE));

                  return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                    condition: !isLoading,
                    firstChild: Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 50, bottom: 50),
                        child: MealTripsLoadingIndicatorWidget(
                          color: MealTripsColors.brandGreen,
                        ),
                      ),
                    ),
                    secondChild: MealTripsCustomContainer(
                      radius: 5.r, height: 80.h, width: 80.h,
                      clipBehavior: Clip.hardEdge,
                      color: MealTripsColors.uploadProductBgColor,
                      child: imageFile == null ? MealTripsImageLoaderWidget(
                        imagePath: data?.photo ?? '',
                        boxFit: BoxFit.cover,
                      )
                        : FittedBox(fit: BoxFit.cover, child: Image.file(imageFile))
                    )
                  );
                }
              ),
              
              Gap(10.h),
              Consumer(
                builder: (_, ref, __) {
                  final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                  final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;
            
                  if(isLoading ?? false){
                    return MealTripsLoadingIndicatorWidget(
                      color: MealTripsColors.brandGreen,
                      size: 20.h,
                    );
                  }
              
                  if(vendorData == null){
                    return  MealTripsRefreshWidget(
                      onRefresh: () async{
                        final response = await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
                        if(context.mounted && !response.isSuccessful!){
                          showSuccessOrFailureNotification(response: response);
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
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: MealTripsColors.lightBlack1
                        )
                      ),
                    ],
                  );
                }
              ),
              
              Gap(5.h),
            
              Consumer(
                builder: (_, ref, __) {
                  final isLoading = ref.watch(
                    globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE)
                  ) ?? false;
        
                  final walletBalance = ref.read(homeDetailsProvider.notifier).getWalletBalance;
        
                  if(isLoading){
                    return MealTripsLoadingIndicatorWidget(
                      color: MealTripsColors.brandGreen, 
                      strokeWidth: 2, size: 20.h
                    );
                  }
          
                  if(walletBalance == null){
                    return  MealTripsRefreshWidget(
                      color: MealTripsColors.brandGreen,
                      onRefresh: () async{
                        final response = await ref.read(homeDetailsProvider.notifier).getVendorBalance();
                        if(!response.isSuccessful!){
                          showSuccessOrFailureNotification(response: response);
                        }
                      }
                    );
                  }
                  
                  return MealTripsCustomContainer(
                    radius: 50.h,
                    padding: const EdgeInsets.fromLTRB(7, 5, 7, 5),
                    color: MealTripsColors.brandPurple,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${MealTripsOtherStrings.WALLET_BALANCE}:',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MealTripsColors.white,
                            fontSize: MealTripsFontSizes.size12
                          )
                        ),
                        MealTripsImageLoaderWidget(
                          imagePath: MealTripsImageStrings.WHITE_NAIRA_ICON,
                          height: 10.h,
                        ),
                        Text(
                          walletBalance.data.toString().formatPrice(),
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: MealTripsColors.white,
                            fontSize: MealTripsFontSizes.size12
                          ),
                        ),
                        Gap(2.w),
                        Icon(Icons.arrow_forward_ios_outlined, color: MealTripsColors.white, size: 10,)
                      ],
                    ),
                  );
                }
              ),

              
              Gap(30.h),
              MealTripsProfileInfoListTileWidget(
                leadingIcon: Icons.person,
                title: MealTripsOtherStrings.BIZ_INFO,
                subtitle: MealTripsOtherStrings.BIZ_INFO_DESC,
                addTrailingEdit: true,
                onTap: ()async{
                  ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.SAVE_CHANGES));
                  ref.read(accountProvider.notifier).gotToUpdateProfileScreen();
                  context.pushNamed(MealTripsRoutes.EDIT_PROFILE);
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
                  
                  if(didSignInWithGoogle ?? false){
                    showSuccessOrFailureNotification(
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
                onTap: ()async{
                  final txns = ref.read(accountProvider.notifier).getVendorTxns;
                  if(txns == null){
                    ref.read(accountProvider.notifier).fetchVendorTxns();                    
                  }
                  context.pushNamed(MealTripsRoutes.WALLET);
                }
              ),
            
              MealTripsProfileInfoListTileWidget(
                leadingIcon: Icons.wallet_membership_sharp,
                title: MealTripsOtherStrings.VOUCHER,
                subtitle: MealTripsOtherStrings.MANAGE_VOUCHER,
                onTap: ()async{                      
                  ref.read(accountProvider.notifier).fetchVendorVouchers();
                  context.pushNamed(MealTripsRoutes.MANAGE_VOUCHER);
                }
              ),
            
              MealTripsProfileInfoListTileWidget(
                leadingIcon: Icons.headphones,
                title: MealTripsOtherStrings.HELP_SUPPORT,
                subtitle: MealTripsOtherStrings.HELP_ND_SUPPORT,
                onTap: () => context.pushNamed(MealTripsRoutes.HELP_SUPPORT),
              ),
              
              MealTripsProfileInfoListTileWidget(
                leadingIcon: Icons.share,
                title: MealTripsOtherStrings.REFERAL_PROGRAM,
                subtitle: MealTripsOtherStrings.REFERRAL_DESC,
                onTap: (){
                  ref.read(accountProvider.notifier).getMyProgramsAndMyEarnings();
                  context.pushNamed(MealTripsRoutes.REFERRAL_SCREEN);
                }
              ),
              
              Gap(20.h),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  onTap: () async {
                    showLogoutDialog(context).then(
                      (result) async{
                        if(result ?? false){
                          final response = await ref.read(accountProvider.notifier).logout();
                          if(context.mounted && response.isSuccessful!){
                            context.goNamed(MealTripsRoutes.SIGN_IN);
                          }
                          else{
                            showSuccessOrFailureNotification(response: response);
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
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: MealTripsColors.textDark
                        )
                      ),
                      const Spacer(),
                      MealTripsTwoWidgetsScalingAnimatedSwitcher(
                        condition: logoutLoading,
                        secondChild: MealTripsLoadingIndicatorWidget(
                          size: 15.h, color: MealTripsColors.brandGreen
                        ),
                        firstChild: Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 17, color: MealTripsColors.brandPurple
                        ),
                      ),
                      const Gap(3)
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}