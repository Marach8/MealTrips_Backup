import '../../../../../global_export.dart';

class MealTripsWalletScreen extends StatelessWidget {
  const MealTripsWalletScreen({super.key});

  @override
  Widget build(context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.WALLET),

        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MealTripsContainerWithVendorBalance(),
              Gap(20.h),
              Text(
                MealTripsOtherStrings.TXN_HISTORY,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size20
                ),
              ),
              Gap(20.h),
              Consumer(
                builder: (_, ref, __) {
                  final isLoading = ref.watch(accountProvider) is AsyncLoading;
                  final vendorTxns = ref.read(accountProvider.notifier).getVendorTxns;

                  if(isLoading){
                    return Padding(
                      padding: EdgeInsets.only(top: 150.h),
                      child: Center(
                        child: MealTripsLoadingIndicatorWidget(color: MealTripsColors.vendorSideBgColor)
                      ),
                    );
                  }

                  if((vendorTxns?.data?.data ?? []).isEmpty ){
                    return MealTripsEmptyOrderStateWidget(
                      subtitle: 'Your transactions will appear here...',
                      onTap: () => ref.read(accountProvider.notifier).getAllVendorTxns()
                    );
                  }
                  
                  final sortedTxns = MealTripsHelperFunctions.sortItemsAccording2Date(vendorTxns?.data?.data);

                  return Column(
                    children: sortedTxns.entries.map(
                      (mapEntry) => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            mapEntry.key,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          ...mapEntry.value.map(
                            (txn) => MealTripsTxnHistoryListTileWidget(
                              leadingIcon: Icons.u_turn_right_outlined,
                              onTap: () {},
                              subtitle: '10:51 AM, Bank Transfer',
                              title: 'Order received',
                              trailingPrice: '+N10,400',
                            ),
                          ),
                        ],
                      ),
                    ).toList(),
                  );
                }
              )
            ],
          ),
        ),
      ),
    );
  }
}
