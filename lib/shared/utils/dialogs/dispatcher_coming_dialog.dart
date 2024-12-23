import 'package:mealtrips_vendor_v2/global_export.dart';

Future<String?> showDispatcherComingDialog({
  required BuildContext context,
  required RiderStatusResponseModel status
}) async {
  String riderStatus = '';
  int intStatus = 0;

  if(status.data?.status == RiderStatusEnum.pending.name){
    riderStatus = MealTripsOtherStrings.FINDING_DISPATCHER;
  }
  else if(status.data?.status == RiderStatusEnum.rider_accepted_order.name){
    riderStatus = MealTripsOtherStrings.RIDER_ACCEPT_ORDER;
    intStatus = 1;
  }
  else if(status.data?.status == RiderStatusEnum.rider_at_pick_up.name){
    riderStatus = MealTripsOtherStrings.DISPATCHER_ARRIVED;
    intStatus = 2;
  }
  else if(status.data?.status == RiderStatusEnum.rider_picked_up_order.name){
    intStatus = 3;
  }
  else if(status.data?.status == RiderStatusEnum.order_arrived.name){
    riderStatus = MealTripsOtherStrings.ORDER_ARRIVED;
    intStatus = 4;
  }
  else if(status.data?.status == RiderStatusEnum.order_delivered.name){
    intStatus = 5;
  }

  return await showModalBottomSheet<String?>(
    context: context,
    backgroundColor: MealTripsColors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: const Radius.circular(32).r,
        topRight: const Radius.circular(32).r,
      ),
    ),
    isScrollControlled: true,
    builder: (_) {
      return SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(40.h),
            Text(
              intStatus == 0 ? '' 
              : intStatus == 1 ? '${status.data?.order?.estimatedDuration ?? 0}${MealTripsOtherStrings.MIN_AWAY}'
              : intStatus == 2 ? MealTripsOtherStrings.DISPATCHER_ARRIVED
              : intStatus == 4 ? MealTripsOtherStrings.ORDER_ARRIVED : '',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MealTripsFontSizes.size20,
              ),
            ),
            Gap(10.h),
            Text(
              intStatus == 0 ? '' 
              : intStatus == 1 ? '${status.data?.order?.distance}km'
              : intStatus == 2 ? '${MealTripsOtherStrings.HAND_OVER_ORDER} to ${status.data?.driverName}'
              : '',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Gap(20.h),
            MealTripsCustomContainer(
              color: MealTripsColors.uploadProductBgColor,
              padding: const EdgeInsets.fromLTRB(10, 15, 10, 15).r,
              child: Row(
                children: [
                  (intStatus == 4) ? 
                  MealTripsCircleAvatar(
                    diameter: 60.r,
                    child: const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARD_IMG_C),
                  ):
                  const MealTripsScalingAnimationWidget(
                    begin: 20, end: 80,
                    child: MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARD_IMG_C),
                  ),
                  const Gap(5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          status.data?.driverName != null ? status.data?.driverName ?? '' : MealTripsOtherStrings.PLEASE_WAIT,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size18
                          ),
                        ),
                        Text(
                          riderStatus,
                          style: Theme.of(context).textTheme.bodySmall
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Gap(40.h),
          ],
        ),
      );
    },
  );
}
