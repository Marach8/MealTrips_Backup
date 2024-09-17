import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfRejectOrAcceptOrderButtons extends StatelessWidget {
  const MealTripsRowOfRejectOrAcceptOrderButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MealTripsOutlinedButtonWidget(
            padding: EdgeInsets.zero,
            onPressed: ()async{
              final rejectionReason = await showReasonForRejection(context);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.close, color: MealTripsColors.redColor),
                const Gap(5),
                Text(
                  MealTripsOtherStrings.REJECT_ORDER,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.darkGreenBgColor
                  ),
                )
              ],
            ),
          ),
        ),
        Gap(15.w),
        Expanded(
          child: MealTripsElevatedButtonWidget(
            margin: EdgeInsets.zero,
            padding: EdgeInsets.zero,
            onPressed: () async{
              final vendorChoice = await showConfirmOrderAcceptanceDialog(context);
              print(vendorChoice);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check),
                const Gap(5),
                Text(
                  MealTripsOtherStrings.ACCEPT_ORDER,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.white
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
