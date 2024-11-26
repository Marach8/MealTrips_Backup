import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationWidget extends ConsumerWidget {
  const MealTripsNotificationWidget({
    super.key,
  });

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.NOTIFICATIONS)) ?? false;

    return MealTripsTwoWidgetsScalingAnimatedSwitcher(
      condition: isLoading, duration: 700,
      secondChild: MealTripsLoadingIndicatorWidget(size: 20, color: MealTripsColors.vendorSideBgColor),
      firstChild: GestureDetector(
        onTap: ()async{
          final response = await ref.read(homeDetailsProvider.notifier).fetchNotifications();
          await Future.delayed(const Duration(milliseconds: 700));
          if(context.mounted && response.isSuccessful!){
            context.pushNamed(MealTripsRoutes.NOTIFICATIONS);
          }
        },
        child: Consumer(
          builder: (_, ref, __) {
            final noOfUnreadMsgs = ref.watch(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));
            return Stack(
              children: [
                const Icon(Iconsax.notification),
                noOfUnreadMsgs != 0 ? Positioned(
                  top: 0,
                  right: 0,
                  child: MealTripsCustomContainer(
                    alignment: Alignment.center,
                    radius: 10, height: 12, width: 12,
                    color: MealTripsColors.redColor,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        noOfUnreadMsgs.toString(),
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: MealTripsColors.white,
                          fontWeight: MealTripsFontWeights.black
                        ),
                      ),
                    ),
                  ),
                ): const SizedBox.shrink()
              ],
            );
          }
        ),
      ),
    );
  }
}
