import 'package:mealtrips_vendor_v2/global_export.dart';

Future<String?> showConfirmOrderAcceptanceDialog(BuildContext context) async {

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
              MealTripsOtherStrings.CONFIRM_ACCEPT_ORDER,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontSize: MealTripsFontSizes.size20,
              ),
            ),
            Gap(15.h),
            Text(
              maxLines: 5,
              textAlign: TextAlign.center,
              MealTripsOtherStrings.ACCEPT_ORDER_DESC,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            Gap(40.h),
            MealTripsCustomContainer(
              width: double.infinity,
              child: MealTripsElevatedButtonWidget(
                onPressed: () => context.pop(MealTripsOtherStrings.TAKE_ME_BACK),
                buttonBgColor: MealTripsColors.uploadProductBgColor,
                buttonFgColor: MealTripsColors.brandBlack,
                buttonTitle: MealTripsOtherStrings.TAKE_ME_BACK
              ),
            ),
            Gap(10.h),
            MealTripsCustomContainer(
              width: double.infinity,
              child: MealTripsElevatedButtonWidget(
                onPressed: () => context.pop(MealTripsOtherStrings.ACCEPT_ORDER),
                buttonTitle: MealTripsOtherStrings.ACCEPT_ORDER
              ),
            ),
          ],
        ),
      );
    },
  );
}