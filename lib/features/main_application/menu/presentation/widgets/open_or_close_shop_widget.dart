import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCloseOrOpenShopWidget extends ConsumerWidget {
  final String bizType;
  const MealTripsCloseOrOpenShopWidget({
    super.key, required this.bizType
  });

  @override
  Widget build(context, ref) {
    //For the loading state of the switch
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.OPEN_MY)) ?? false;
    //For the initial state of the switch and the text nearby
    final initialIsClosedState = ref.watch(globalIntProvider(MealTripsOtherStrings.CLOSE_MY));

    final isOpenOrClosed = ref.read(menuProvider.notifier).getVendorIsOpenOrClosed;
    final isClosed = isOpenOrClosed?.data?.isClosed ?? initialIsClosedState == 1;

    if(initialIsClosedState == 10){
      return const SizedBox.shrink();
    }
    
    return Row(
      children: [
        MealTripsAnimatedCrossFadeWidget(
          condition: isClosed,
          secondChild: Text(
            '${MealTripsOtherStrings.CLOSE_MY} $bizType',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: MealTripsColors.textDark
            ),
          ),
          firstChild: Text(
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
            value: !isClosed,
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
