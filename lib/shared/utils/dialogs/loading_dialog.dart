import 'package:mealtrips_vendor_v2/global_export.dart';

Future<void> showLoadingDialog(BuildContext context) async{
  return await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      elevation: 0,
      backgroundColor: MealTripsColors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24).r),
      insetPadding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
      contentPadding: const EdgeInsets.fromLTRB(0, 30, 0, 100),
      title: Center(
        child: Text(
          MealTripsOtherStrings.FINDING_NEAREST_DISPATCHER,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: MealTripsColors.brandBlack
          ),
        ),
      ),
      content: SizedBox(
        width: MealTripsHelperFunctions.getScreenWidth(context),
        height: 290.h,
        child: MealTripsLoadingIndicatorWidget(
          color: MealTripsColors.vendorSideBgColor,
          size: 40, strokeWidth: 6,
        ),
      ),
    )
  );
}