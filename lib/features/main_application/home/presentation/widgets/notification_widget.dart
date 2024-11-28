import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationWidget extends ConsumerWidget {
  const MealTripsNotificationWidget({super.key});

  @override
  Widget build(context, ref) {
    final noOfUnreadMsgs = ref.watch(globalIntProvider(MealTripsOtherStrings.NOTIFICATIONS));

    return GestureDetector(
      onTap: (){
        ref.read(homeDetailsProvider.notifier).fetchNotifications();
        context.pushNamed(MealTripsRoutes.NOTIFICATIONS);
      },
      child: Stack(
        children: [
          const Icon(Iconsax.notification),
          noOfUnreadMsgs != 0 ? Positioned(
            top: 0, right: 0,
            child: MealTripsCustomContainer(
              alignment: Alignment.center,
              padding: const EdgeInsets.all(2),
              radius: 10, height: 13, width: 13,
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
      ),
    );
  }
}
