import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsVendorAvailabilityWidget extends ConsumerWidget {
  const MealTripsVendorAvailabilityWidget({super.key});

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(menuProvider) is AsyncLoading;

    if(isLoading){
      return MealTripsLoadingIndicatorWidget(
        color: MealTripsColors.vendorSideBgColor,
      );
    }
    
    final todayAvailability = ref.read(menuProvider.notifier).getTodayAvailability;
    
    if(todayAvailability == null){
      return  Align(
        alignment: Alignment.centerLeft,
        child: MealTripsRefreshWidget(
          onRefresh: () async{
            final response = await ref.read(menuProvider.notifier).fetchTodayAvailability();
            if(!response.isSuccessful!){
              showSuccessOrFailureNotification(response: response);
            }
          }
        ),
      );
    }


    if(todayAvailability.message == MealTripsOtherStrings.SHOP_NOT_OPEN_TODAY){
      //Send a signal to hide the toggle button
      Future.delayed(
        const Duration(milliseconds: 200),
        () => MealTripsHelperFunctions.setAProvider(
          provider: globalIntProvider(MealTripsOtherStrings.CLOSE_MY),
          value: 10, widgetRef: ref
        )
      );

      return Text(
        MealTripsOtherStrings.UNAVAILABLE.toUpperCase(),
        style: Theme.of(context).textTheme.displayLarge?.copyWith(
          fontSize: MealTripsFontSizes.size14,
          color: MealTripsColors.brandOrange
        )
      );
    }

    //Inject the initial availability state to reflect in the toggle button
    Future.delayed(
      const Duration(milliseconds: 200),
      () => MealTripsHelperFunctions.setAProvider(
        provider: globalIntProvider(MealTripsOtherStrings.CLOSE_MY),
        value: todayAvailability.data?.isClosed, widgetRef: ref
      )
    );

    return Row(
      children: [
        Consumer(
          builder: (_, ref, __) {
            final isClosed = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CLOSE_MY))
              ?? todayAvailability.data?.isClosed == 1;
              
            return Text(
              isClosed ? MealTripsOtherStrings.CLOSED.toUpperCase() : MealTripsOtherStrings.OPENED.toUpperCase(),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MealTripsFontSizes.size14,
                color: MealTripsColors.brandOrange
              )
            );
          }
        ),
        Gap(5.w),
        Text(
          todayAvailability.data?.dayOfWeek?.capitalize ?? '',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: MealTripsColors.textDark
          )
        ),
      ],
    );
  }
}