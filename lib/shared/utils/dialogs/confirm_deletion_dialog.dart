import 'package:mealtrips_vendor_v2/global_export.dart';

Future<bool?> showConfirmDeletionDialog({
  required BuildContext context,
  required String itemToDelete,
}) => showDialog<bool>(
  context: context,
  builder: (_) => AlertDialog(
    backgroundColor: MealTripsColors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    insetPadding: const EdgeInsets.symmetric(horizontal: 15),
    content: SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () => context.pop(),
              child: const Icon(Icons.close)
            ),
          ),
          Gap(100.h),
          const MealTripsImageLoaderWidget(
            height: 100, width: 100,
            imagePath: MealTripsImageStrings.WARNING_INFO
          ),
          Gap(30.h),
          Text(
            textAlign: TextAlign.center,
            '${MealTripsOtherStrings.DELETE}?',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: MealTripsFontSizes.size24
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20.h, 30, 30.h),
            child: Text(
              maxLines: 10, textAlign: TextAlign.center,
              '${MealTripsOtherStrings.CONFIRM_DELETION} $itemToDelete',
              style: Theme.of(context).textTheme.bodySmall
            ),
          ),
           MealTripsOutlinedButtonWidget(
            onPressed: () => context.pop(),
            buttonTitle: MealTripsOtherStrings.CANCEL,
          ),
          Gap(5.h),
          MealTripsElevatedButtonWidget(
            onPressed: () => context.pop(true),
            buttonBgColor: MealTripsColors.redColor,
            buttonTitle: MealTripsOtherStrings.CONTINUE,
          ),
          Gap(100.h),
        ],
      ),
    ),
  )
);