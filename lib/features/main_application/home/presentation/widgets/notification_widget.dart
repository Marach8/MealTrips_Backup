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
        child: const Stack(
          children: [
            const Icon(Iconsax.notification),
            // Positioned(
            //   top: 0,
            //   right: 0,
            //   child: CircleAvatar(
            //     radius: 6,
            //     backgroundColor: MealTripsColors.redColor,
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
