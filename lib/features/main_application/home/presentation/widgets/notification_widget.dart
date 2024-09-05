import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsNotificationIcon extends StatelessWidget {
  const MealTripsNotificationIcon({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Icon(Iconsax.notification),
        Positioned(
          top: 0,
          right: 0,
          child: CircleAvatar(
            radius: 6,
            backgroundColor: MealTripsColors.redColor,
          ),
        )
      ],
    );
  }
}