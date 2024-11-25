import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsCloseOrOpenShopWidget extends ConsumerWidget {
  final String bizType;
  const MealTripsCloseOrOpenShopWidget({
    super.key, required this.bizType
  });

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CLOSE_MY)) ?? false;
    final vendorIsOpenOrClose = ref.read(menuProvider.notifier).getVendorIsOpenOrClosed;
    final isClosed = vendorIsOpenOrClose?.data?.isClosed ?? true;
    marach.log(vendorIsOpenOrClose?.data?.isClosed.toString() ?? 'nothing here');
    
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
          condition: isLoading, duration: 500,
          secondChild: Padding(
            padding: const EdgeInsets.all(10),
            child: MealTripsLoadingIndicatorWidget(
              size: 20, color: MealTripsColors.vendorSideBgColor,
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
