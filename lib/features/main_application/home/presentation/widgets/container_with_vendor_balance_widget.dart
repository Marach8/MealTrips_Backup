import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsContainerWithVendorBalance extends StatelessWidget {
  const MealTripsContainerWithVendorBalance({
    super.key,
  });

  @override
  Widget build(context) {
    return MealTripsCustomContainer(
      height: 190, radius: 8,
      width: MealTripsHelperFunctions.getScreenWidth(context),
      color: MealTripsColors.vendorSideBgColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            MealTripsOtherStrings.WALLET_BALANCE,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: MealTripsColors.dimWhite
            ),
          ),
          const Gap(10),
          Consumer(
            builder: (_, ref, __) {
              final walletBalance = ref.read(homeDetailsProvider.notifier).getWalletBalance;
              final isLoading = ref.watch(
                globalBooleanProvider(MealTripsOtherStrings.WALLET_BALANCE)
              ) ?? false;

              if(isLoading){
                return const MealTripsLoadingIndicatorWidget(size: 15);
              }
              else if(walletBalance == null){
                return  MealTripsRefreshWidget(
                  color: MealTripsColors.white,
                  onRefresh: () async{
                    final response = await ref.read(homeDetailsProvider.notifier).getVendorBalance();
                    if(context.mounted && !response.isSuccessful!){
                      await showSuccessOrFailureNotification(context: context, response: response);
                    }
                  }
                );
              }
              return Text(
                '${MealTripsOtherStrings.N} ${walletBalance.data.toString()}',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: MealTripsColors.white,
                  fontSize: MealTripsFontSizes.size24
                ),
              );
            }
          ),
    
          const Gap(30),
    
          MealTripsCustomContainer(
            margin: const EdgeInsets.fromLTRB(40, 0, 40, 20),
            width: double.infinity,
            child: MealTripsElevatedButtonWidget(
              onPressed: (){},
              height: 40,
              buttonTitle: MealTripsOtherStrings.WITHDRAW,
              buttonBgColor: MealTripsColors.white,
              buttonFgColor: MealTripsColors.brandBlack,
            ),
          ),
        ],
      ),
    );
  }
}