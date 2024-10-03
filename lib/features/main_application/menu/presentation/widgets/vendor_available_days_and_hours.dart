import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

class MealTripsVendorAvailableDaysWidget extends ConsumerWidget {
  const MealTripsVendorAvailableDaysWidget({
    super.key,
  });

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
      return Center(
        child: GestureDetector(
          onTap: () => ref.read(menuProvider.notifier).getVendorOpeningHours(),
          child: const Text(MealTripsOtherStrings.REFRESH),
        )
      );
    }

    // for(var i in workingPeriodsModel.data ?? []){
    //   marach.log(i.toString());
    // }

    final workingPeriodsData = MealTripsHelperFunctions.checkIfVendorIsOpen(
      workingPeriods: workingPeriodsModel
    );

    //final vendorIsOpen = workingPeriodsData.first as bool?;
    final currentDay = workingPeriodsData.last as WorkingPeriodData?;
    final isClosed = currentDay?.isClosed == 1.toString();
    //marach.log(currentDay?.isClosed ?? '');
    
    if(currentDay != null){
      return Row(
        children: [
          Text(
            isClosed ? MealTripsOtherStrings.CLOSED.toUpperCase() : MealTripsOtherStrings.OPENED.toUpperCase(),
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: MealTripsFontSizes.size14,
              color: MealTripsColors.brandOrange
            )
          ),
          Gap(5.w),
          Text(
            currentDay.dayOfWeek?.capitalize ?? '',
            style: Theme.of(context).textTheme.bodySmall
          ),
        ],
      );
    }

    return Text(
      MealTripsOtherStrings.UNAVAILABLE.toUpperCase(),
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
        fontSize: MealTripsFontSizes.size14,
        color: MealTripsColors.brandOrange
      )
    );
  }
}