import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsMainAccountViewWidget extends StatelessWidget {
  const MealTripsMainAccountViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final vendorData = ref.read(homeDetailsProvider.notifier).getLoggedInUserData;

    return MealTripsAnnotatedRegionWidget(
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
                Text(
                  vendorData?.data?.user?.profile?.businessName ?? '',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontSize: MealTripsFontSizes.size16
                  ),
                ),
                Gap(5.h),
                Text(
                  vendorData?.data?.user?.email ?? '',
                  style: Theme.of(context).textTheme.bodySmall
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
                          final walletBalance = ref.watch(
                            globalObjectProvider(MealTripsOtherStrings.WALLET_BALANCE)
                          ) as WalletBalanceModel?;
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
                  onTap: (){},
                ),
                MealTripsProfileInfoListTileWidget(
                  leadingIcon: Icons.security,
                  title: MealTripsOtherStrings.CHANGE_PSWRD,
                  subtitle: MealTripsOtherStrings.CHANGE_PSWRD_DESC,
                  onTap: (){},
                ),
                MealTripsProfileInfoListTileWidget(
                  leadingIcon: Iconsax.wallet_25,
                  title: MealTripsOtherStrings.WALLET,
                  subtitle: MealTripsOtherStrings.WALLET_DESC,
                  onTap: (){},
                ),
                MealTripsProfileInfoListTileWidget(
                  leadingIcon: Iconsax.wallet_25,
                  title: MealTripsOtherStrings.VOUCHER,
                  subtitle: MealTripsOtherStrings.MANAGE_VOUCHER,
                  onTap: (){},
                ),
                MealTripsProfileInfoListTileWidget(
                  leadingIcon: Icons.headphones,
                  title: MealTripsOtherStrings.HELP_SUPPORT,
                  subtitle: MealTripsOtherStrings.HELP_ND_SUPPORT,
                  onTap: (){},
                ),

                Gap(30.h),
                GestureDetector(
                  onTap: (){},
                  child: Row(
                    children: [
                      const Icon(Iconsax.logout),
                      Gap(10.h),
                      Text(
                        MealTripsOtherStrings.LOGOUT,
                        style: Theme.of(context).textTheme.headlineSmall
                      ),
                      const Spacer(),
                      Icon(Icons.arrow_forward_ios_outlined, size: 13, color: MealTripsColors.lightBlack)
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      )
    );
  }
}