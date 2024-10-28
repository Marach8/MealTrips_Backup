import 'package:mealtrips_vendor_v2/global_export.dart';

Future<bool?> showReferralsDisplayDialog({
  required BuildContext context,
  required int noOfReferrals
}) => showDialog<bool>(
  context: context,
  builder: (_) => AlertDialog(
    backgroundColor: MealTripsColors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
    insetPadding: const EdgeInsets.symmetric(horizontal: 15),
    content: Column(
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
          imagePath: MealTripsImageStrings.SUCCESS_INFO
        ),
        Gap(30.h),
        Text(
          textAlign: TextAlign.center,
          '$noOfReferrals Users Referred!',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            fontSize: MealTripsFontSizes.size24
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(30, 20.h, 30, 30.h),
          child: MealTripsMultipleTextsRichText(
            items: {
              MealTripsOtherStrings.U_REFERRED: Theme.of(context).textTheme.bodySmall!,
              '$noOfReferrals users! ': Theme.of(context).textTheme.bodySmall!.copyWith(
                fontWeight: MealTripsFontWeights.black,
                color: MealTripsColors.black
              ),
              MealTripsOtherStrings.KEEP_GOING: Theme.of(context).textTheme.bodySmall!
            }
          ),
        ),
        Gap(5.h),
        MealTripsElevatedButtonWidget(
          onPressed: () => context.pop(true),
          buttonBgColor: MealTripsColors.darkGreenBgColor,
          buttonTitle: MealTripsOtherStrings.CONTINUE,
        ),
        Gap(100.h),
      ],
    ),
  )
);