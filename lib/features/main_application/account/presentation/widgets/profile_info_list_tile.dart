import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsProfileInfoListTileWidget extends StatelessWidget {
  final VoidCallback onTap;
  final IconData leadingIcon;
  final String title, subtitle;
  final bool? addTrailingEdit, showLoading;
  const MealTripsProfileInfoListTileWidget({
    super.key,
    required this.onTap,
    required this.leadingIcon,
    required this.subtitle,
    required this.title,
    this.addTrailingEdit,
    this.showLoading
  });

  @override
  Widget build(context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        onTap: onTap,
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
        trailing: MealTripsFadingAnimatedSwitcherWidget(
          duration: 1,
          condition: showLoading ?? false,
          secondChild: Padding(
            padding: const EdgeInsets.all(5),
            child: MealTripsLoadingIndicatorWidget(
              size: 10, strokeWidth: 2,
              color: MealTripsColors.vendorSideBgColor,
            ),
          ),
          firstChild: (addTrailingEdit ?? false) ? MealTripsCustomContainer(
            radius: 20,
            padding: const EdgeInsets.fromLTRB(7, 2, 7, 2),
            border: Border.all(color: MealTripsColors.vendorSideBgColor),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  MealTripsOtherStrings.EDIT,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: MealTripsColors.vendorSideBgColor
                  )
                ),
                const Icon(Icons.arrow_forward_ios_outlined, size: 10)
              ],
            ),
          ) : Icon(Icons.arrow_forward_ios_outlined, size: 13, color: MealTripsColors.lightBlack),
        )
      ),
    );
  }
}