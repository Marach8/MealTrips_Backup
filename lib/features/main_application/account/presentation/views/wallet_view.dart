import '../../../../../global_export.dart';

class MealTripsWalletScreen extends StatelessWidget {
  const MealTripsWalletScreen({super.key});

  @override
  Widget build(context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.WALLET),

        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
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
                    return MealTripsEmptyStateWidget(
                      subtitle: MealTripsOtherStrings.TXNS_WILL_APPEAR_HERE,
                      onTap: () => ref.read(accountProvider.notifier).fetchVendorTxns()
                    );
                  }
                  
                  final sortedTxns = MealTripsHelperFunctions.sortItemsAccording2Date(vendorTxns?.data?.data);

                  return Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      itemCount: sortedTxns.entries.length,
                      itemBuilder: (_, listIndex){
                        final mapEntry = sortedTxns.entries.elementAt(listIndex);

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              mapEntry.key,
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            ...mapEntry.value.cast<Txn>().map(
                              (txn){
                                return  MealTripsTxnHistoryListTileWidget(
                                  leadingIcon: Icons.u_turn_right_outlined,
                                  onTap: () {},
                                  type: txn.type ?? '',
                                  subtitle: MealTripsHelperFunctions.formatSendingTime(txn.createdAt.toString()),
                                  title: (txn.service ?? '').formatTxnStatus(),
                                  trailingPrice: txn.amount.toString()
                                );
                              }
                            ),
                          ],
                        );
                      },
                    ),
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
