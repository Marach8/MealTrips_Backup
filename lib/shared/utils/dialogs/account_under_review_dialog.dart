import 'package:mealtrips_vendor_v2/global_export.dart';

Future<void> showAccountUnderReviewDialog(BuildContext context) => showDialog(
  context: context,
  builder: (_) => AlertDialog(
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
            imagePath: MealTripsImageStrings.NOTIF_ICON
          ),
          Gap(30.h),
          Text(
            textAlign: TextAlign.center,
            MealTripsOtherStrings.ACCT_UNDER_REVIEW,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              fontSize: MealTripsFontSizes.size24
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(30, 20.h, 30, 30.h),
            child: Text(
              maxLines: 10, textAlign: TextAlign.center,
              MealTripsOtherStrings.VENDOR_ACCOUNT_UNDER_REVIEW,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: MealTripsFontWeights.regular
              )
            ),
          ),
      
          MealTripsElevatedButtonWidget(
            onPressed: () => context.pop(),
            buttonBgColor: MealTripsColors.black,
            buttonTitle: MealTripsOtherStrings.CONTINUE,
          ),
          Gap(100.h),
        ],
      ),
    ),
  )
);