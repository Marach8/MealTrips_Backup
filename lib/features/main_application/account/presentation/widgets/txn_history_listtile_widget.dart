import '../../../../../global_export.dart';

class MealTripsTxnHistoryListTileWidget extends StatelessWidget {
  final VoidCallback onTap;
  final String title, subtitle,
  trailingPrice, type;
  const MealTripsTxnHistoryListTileWidget({
    super.key,
    required this.onTap,
    required this.subtitle,
    required this.title,
    required this.trailingPrice,
    required this.type
  });

  @override
  Widget build(context) {
    final isCredit = type == MealTripsOtherStrings.CREDIT;
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        onTap: onTap,
        tileColor: MealTripsColors.transparent,
        title: Text(
          title,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: MealTripsColors.darkGreenBgColor,
            fontSize: MealTripsFontSizes.size14
          )
        ),
        subtitle: Text(
          maxLines: 2,
          subtitle,
          style: Theme.of(context).textTheme.bodySmall
        ),
        leading: Icon(
          isCredit ? Icons.u_turn_right_outlined : Iconsax.arrow_swap,
          color: MealTripsColors.mediumBlack
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              isCredit ? '+' : '-',
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: isCredit ? MealTripsColors.brandGreen : MealTripsColors.brandOrange,
                fontSize: MealTripsFontSizes.size14
              )
            ),
            MealTripsImageLoaderWidget(
              height: 15.h,
              imagePath: isCredit ? MealTripsImageStrings.NAIRA_ICON_BRAND_GREEN
              : MealTripsImageStrings.NAIRA_ICON_ORANGE,
            ),
            Text(
              trailingPrice,
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: isCredit ? MealTripsColors.brandGreen : MealTripsColors.brandOrange,
                fontSize: MealTripsFontSizes.size14
              )
            ),
          ],
        ),
      ),
    );
  }
}