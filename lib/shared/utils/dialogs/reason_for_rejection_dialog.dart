import 'package:mealtrips_vendor_v2/global_export.dart';

Future<String?> showReasonForRejection(BuildContext context) async {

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
    builder: (context) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            MealTripsCustomContainer(
              color: MealTripsColors.uploadProductBgColor,
              radius: 10, width: 60.w, height: 6.h,
              child: const SizedBox.shrink(),
            ),
            Gap(40.h),
            Text(
              MealTripsOtherStrings.REASON_4_REJECTION,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MealTripsFontSizes.size20,
              ),
            ),
            Gap(15.h),
            Text(
              MealTripsOtherStrings.CHOOSE_REASON,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Gap(40.h),
            ...[
              MealTripsOtherStrings.MEAL_UNAVAILABLE,
              MealTripsOtherStrings.PAYMENT_LOW,
              MealTripsOtherStrings.RESTAURANT_CLOSED
            ].map(
              (reason) => MealTripsCustomContainer(
                margin: const EdgeInsets.only(bottom: 10),
                onTap: () => context.pop(reason),
                width: double.infinity,
                color: MealTripsColors.uploadProductBgColor,
                alignment: Alignment.center,
                radius: 6,
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Text(
                  reason,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}