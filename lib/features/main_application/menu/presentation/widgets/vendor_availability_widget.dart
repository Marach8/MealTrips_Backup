import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVendorAvailabilityWidget extends ConsumerWidget {
  const MealTripsVendorAvailabilityWidget({super.key});

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(menuProvider) is AsyncLoading;

    if(isLoading){
      return Center(
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.vendorSideBgColor,
        ),
      );
    }
    
    final workingPeriodsModel = ref.read(menuProvider.notifier).getOpeningHours;
    
    if(workingPeriodsModel == null){
      return  MealTripsRefreshWidget(
        onRefresh: () async{
          final response = await ref.read(menuProvider.notifier).getVendorOpeningHours();
          if(!response.isSuccessful!){
            showSuccessOrFailureNotification(response: response);
          }
        }
      );
    }

    final currentDay = MealTripsHelperFunctions.getCurrentDayOfVendor(
      workingPeriods: workingPeriodsModel
    );
    
    if(currentDay != null){
      return Consumer(
        builder: (_, ref, __) {
          ref.watch(globalBooleanProvider(MealTripsOtherStrings.CLOSE_SHOP)) ?? false;
          final vendorIsOpenOrClose = ref.read(menuProvider.notifier).getVendorIsOpenOrClosed;
          final isClosed = vendorIsOpenOrClose?.data?.isClosed ?? false;

          return Row(
            children: [
              Text(
                isClosed ? MealTripsOtherStrings.OPENED.toUpperCase() : MealTripsOtherStrings.CLOSED.toUpperCase(),
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14,
                  color: MealTripsColors.brandOrange
                )
              ),
              Gap(5.w),
              Text(
                currentDay.dayOfWeek?.capitalize ?? '',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.textDark
                )
              ),
            ],
          );
        }
      );
    }

    return Text(
      MealTripsOtherStrings.UNAVAILABLE.toUpperCase(),
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
        fontSize: MealTripsFontSizes.size14,
        color: MealTripsColors.brandrange
      )
    );
  }
}