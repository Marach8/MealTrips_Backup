import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCloseOrOpenShopWidget extends ConsumerWidget {
  final String bizType;
  const MealTripsCloseOrOpenShopWidget({
    super.key, required this.bizType
  });

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CLOSE_MY)) ?? false;
    final vendorIsOpenOrClose = ref.read(menuProvider.notifier).getVendorIsOpenOrClosed;

    final workingPeriodsModel = ref.read(menuProvider.notifier).getOpeningPeriods;
    final today = MealTripsHelperFunctions.getCurrentDay(
      workingPeriods: workingPeriodsModel
    );

    final isClosed = vendorIsOpenOrClose?.data?.isClosed  ??  today?.isClosed == 1;
    
    return Row(
      children: [
        MealTripsAnimatedCrossFadeWidget(
          condition: isClosed,
          firstChild: Text(
            '${MealTripsOtherStrings.CLOSE_MY} $bizType',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: MealTripsColors.textDark
            ),
          ),
          secondChild: Text(
            '${MealTripsOtherStrings.OPEN_MY} $bizType',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: MealTripsColors.textDark
            ),
          ),
        ),
        const Gap(5),
        MealTripsTwoWidgetsScalingAnimatedSwitcher(
          condition: isLoading, duration: 300,
          secondChild: Padding(
            padding: const EdgeInsets.all(10),
            child: MealTripsLoadingIndicatorWidget(
              size: 17, color: MealTripsColors.vendorSideBgColor,
            ),
          ),
          firstChild: MealTripsCustomSwitchWidget(
            value: isClosed,
            onChanged: (_) async{
              final response = await ref.read(menuProvider.notifier).openOrCloseVendorShop();
              if(!response.isSuccessful!){
                await showSuccessOrFailureNotification(response: response);
              }
            },
          ),
        ),
      ],
    );
  }
}
