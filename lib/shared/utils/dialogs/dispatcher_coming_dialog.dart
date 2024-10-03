import 'package:mealtrips_vendor_v2/global_export.dart';

Future<String?> showDispatcherComingDialog({
  required BuildContext context,
  required PageController pageController,
}) async {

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
      return Consumer(
        builder: (_, ref, __) {
          final dispatcherHasArrived = ref.watch(globalBooleanProvider
          (MealTripsOtherStrings.DISPATCHER_ARRIVED)) ?? false;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              MealTripsCustomContainer(
                color: MealTripsColors.uploadProductBgColor,
                radius: 10, width: 60.w, height: 6.h,
                child: const SizedBox.shrink(),
              ),
              Gap(40.h),
              MealTripsTwoWidgetsScalingAnimatedSwitcher(
                condition: dispatcherHasArrived,
                firstChild: Text(
                  key: UniqueKey(),
                  '9 ${MealTripsOtherStrings.MIN_AWAY}',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size20,
                  ),
                ),
                secondChild: Text(
                  key: UniqueKey(),
                  MealTripsOtherStrings.DISPATCHER_ARRIVED,
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: MealTripsFontSizes.size20,
                  ),
                ),

              ),
              Gap(10.h),
              MealTripsTwoWidgetsScalingAnimatedSwitcher(
                condition: dispatcherHasArrived,
                firstChild: Text(
                  '5min 3km',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                secondChild: Text(
                  MealTripsOtherStrings.HAND_OVER_ORDER,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              Gap(20.h),
              MealTripsCustomContainer(
                color: MealTripsColors.uploadProductBgColor,
                padding: const EdgeInsets.fromLTRB(10, 15, 10, 15).r,
                child: Row(
                  children: [
                    MealTripsCircleAvatar(
                      diameter: 60.r,
                      child: const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.ONBOARD_IMG_C),
                    ),
                    const Gap(5),
                    GestureDetector(
                      onTap: (){
                        context.pushNamed(MealTripsRoutes.ORDER_DELIVERED);
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ajah Emmanuel',
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size18
                            ),
                          ),
                          Text(
                            '200 Deliveries',
                            style: Theme.of(context).textTheme.bodySmall
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: (){
                        context.pushNamed(MealTripsRoutes.ORDER_ENROUTE);
                      },
                      child: MealTripsCircleAvatar(
                        diameter: 44.r,
                        color: MealTripsColors.darkGreenBgColor,
                        child: Icon(Icons.phone, color: MealTripsColors.white)
                      ),
                    ),
                  ],
                ),
              ),
              Gap(40.h),
              MealTripsTwoWidgetsScalingAnimatedSwitcher(
                condition: dispatcherHasArrived,
                secondChild: SizedBox.shrink(key: UniqueKey()),
                firstChild: GestureDetector(
                  key: UniqueKey(),
                  onTap: (){},
                  child: Text(
                    MealTripsOtherStrings.CANCEL_REQUEST,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: MealTripsFontSizes.size14,
                      color: MealTripsColors.brandOrange
                    )
                  ),
                ),
              ),
              Gap(40.h),
            ],
          );
        }
      );
    },
  );
}
