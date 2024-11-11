import '../../../../../global_export.dart';

class MealTripsTxnHistoryListTileWidget extends StatelessWidget {
  final VoidCallback onTap;
  final IconData leadingIcon;
  final String title, subtitle,
  trailingPrice;
  const MealTripsTxnHistoryListTileWidget({
    super.key,
    required this.onTap,
    required this.leadingIcon,
    required this.subtitle,
    required this.title,
    required this.trailingPrice
  });

  @override
  Widget build(BuildContext context) {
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
        leading: Icon(leadingIcon, color: MealTripsColors.lightBlack),
        trailing: Text(
          trailingPrice,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: MealTripsColors.darkGreenBgColor,
            fontSize: MealTripsFontSizes.size14
          )
        ),
      ),
    );
  }
}