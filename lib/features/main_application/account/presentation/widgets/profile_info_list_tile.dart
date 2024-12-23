import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsProfileInfoListTileWidget extends StatelessWidget {
  final VoidCallback onTap;
  final IconData leadingIcon;
  final String title, subtitle;
  final bool? addTrailingEdit;
  const MealTripsProfileInfoListTileWidget({
    super.key,
    required this.onTap,
    required this.leadingIcon,
    required this.subtitle,
    required this.title,
    this.addTrailingEdit,
  });

  @override
  Widget build(context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        onTap: onTap,
        minTileHeight: 80.h,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15),
        tileColor: MealTripsColors.lightWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
            color: MealTripsColors.textDark
          )
        ),
        subtitle: Text(
          maxLines: 2, subtitle,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: MealTripsColors.lightDark2
          )
        ),
        leading: Icon(leadingIcon),
        trailing: (addTrailingEdit ?? false) ? MealTripsCustomContainer(
          radius: 20,
          padding: const EdgeInsets.fromLTRB(7, 4, 7, 4),
          border: Border.all(color: MealTripsColors.brandPurple),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                MealTripsOtherStrings.EDIT,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: MealTripsColors.vendorSideBgColor
                )
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 13, color: MealTripsColors.brandPurple)
            ],
          ),
        ) : Icon(Icons.arrow_forward_ios_rounded, size: 17, color: MealTripsColors.brandPurple),
      ),
    );
  }
}