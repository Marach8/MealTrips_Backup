import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsContainerWithVendorBalance extends StatelessWidget {
  const MealTripsContainerWithVendorBalance({super.key});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    final allOrders = ref.read(homeDetailsProvider.notifier).getListOfOrders;

    final pendingOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.pending.name
    ).toList();

    final deliveredOrders = allOrders?.where(
      (order) => order.status == OrderStatusEnum.completed.name
    ).toList();

    final noPendingOrders = (pendingOrders ?? []).isEmpty;
    final noDeliveredOrders = (deliveredOrders ?? []).isEmpty;

    return MealTripsCustomContainer(
      radius: 8.r,
      padding: EdgeInsets.symmetric(vertical: 25.r),
      alignment: Alignment.center,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      color: MealTripsColors.brandPurple,
      gradient: noPendingOrders ? LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [
          MealTripsColors.brandPurple,
          MealTripsColors.gradientPurple
        ]
      ) : null,
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              MealTripsOtherStrings.WALLET_BALANCE,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: MealTripsColors.almostWhite
              ),
            ),
            Gap(10.h),
            Consumer(
              builder: (_, ref, __) {
                final isLoading = ref.watch(
                  globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE)
                ) ?? false;
                final walletBalance = ref.read(homeDetailsProvider.notifier).getWalletBalance;
        
                if(isLoading){
                  return MealTripsLoadingIndicatorWidget(size: 15.r, strokeWidth: 2);
                }
        
                else if(walletBalance == null){
                  return  MealTripsRefreshWidget(
                    color: MealTripsColors.white,
                    onRefresh: () async{
                      final response = await ref.read(homeDetailsProvider.notifier).getVendorBalance();
                      if(!response.isSuccessful!){
                        showSuccessOrFailureNotification(response: response);
                      }
                    }
                  );
                }

                Future.delayed(
                  const Duration(milliseconds: 500),
                  (){
                    if(walletBalance.data != 0 || walletBalance.data != 0){
                      MealTripsHelperFunctions.setAProvider(
                        provider: globalBooleanProvider(MealTripsOtherStrings.WITHDRAW),
                        widgetRef: ref, value: true
                      );
                    }
                    else{
                      ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.WITHDRAW));
                    }
                  }
                );
                
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const MealTripsImageLoaderWidget(
                      imagePath: MealTripsImageStrings.WHITE_NAIRA_ICON,
                      height: 22,
                    ),
                    Text(
                      walletBalance.data.toString(),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: MealTripsColors.white,
                        fontSize: MealTripsFontSizes.size24
                      ),
                    ),
                  ],
                );
              }
            ),
            
            Gap(25.h),
            
            Consumer(
              builder: (_, ref, __) {
                final shouldHide = ref.watch(globalBooleanProvider(MealTripsOtherStrings.WITHDRAW));

                return MealTripsAnimatedCrossFadeWidget(
                  condition: shouldHide ?? false,
                  secondChild: const SizedBox.shrink(),
                  firstChild: MealTripsCustomContainer(
                    margin: EdgeInsets.fromLTRB(40.w, 0, 40.w, 0),
                    width: double.infinity,
                    child: MealTripsElevatedButtonWidget(
                      onPressed: (){},
                      buttonTitle: MealTripsOtherStrings.CONTINUE,
                      buttonBgColor: MealTripsColors.white,
                      buttonFgColor: MealTripsColors.textDark,
                    ),
                  ),
                );
              }
            ),
          ],
        ),
      ),
    );
  }
}