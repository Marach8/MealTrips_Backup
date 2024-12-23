import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationFullScreen extends StatelessWidget {
  final NotificationItem item;
  const MealTripsNotificationFullScreen({super.key, required this.item});

  @override
  Widget build(context) {
    final time = MealTripsHelperFunctions.formatSendingTime(item.createdAt.toString());
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: MealTripsAppBarWithBackArrow(
          titleText: time,
          centerTitle: true,
        ),
      
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              Text(
                item.title ?? '', maxLines: 10,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              Gap(10.h),
              Text(
                item.body ?? '', maxLines: 100,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
