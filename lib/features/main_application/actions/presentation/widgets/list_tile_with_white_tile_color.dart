import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsListTileWithWhiteTileColor extends StatelessWidget {
  final VoidCallback onTap;
  final String leadingImagePath,
  title, subtitle;

  const MealTripsListTileWithWhiteTileColor({
    super.key,
    required this.onTap,
    required this.leadingImagePath,
    required this.subtitle,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: ListTile(
        onTap: onTap,
        tileColor: MealTripsColors.white.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(6),
          side: BorderSide(color: MealTripsColors.dimWhite)
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.headlineSmall
        ),
        subtitle: Text(
          maxLines: 2,
          subtitle,
          style: Theme.of(context).textTheme.bodySmall
        ),
        leading: MealTripsImageLoaderWidget(imagePath: leadingImagePath),
        trailing: Consumer(
          builder: (_, ref, __) {
            bool? showLoading;

            final bizDetailsLoading = ref.watch(businesDetailsProvider) is AsyncLoading;
            final getProfileLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER)) ?? false;
            final txnLoading = ref.watch(accountProvider) is AsyncLoading;
            
            if(title == MealTripsOtherStrings.UPLOAD_PRODUCT){
              showLoading = bizDetailsLoading || getProfileLoading;
            }
            else if(title == MealTripsOtherStrings.MY_EARNINGS){
              showLoading = txnLoading;
            }
            
            return MealTripsTwoWidgetsScalingAnimatedSwitcher(
              firstChild: const SizedBox.shrink(),
              secondChild: MealTripsLoadingIndicatorWidget(size: 20, color: MealTripsColors.vendorSideBgColor),
              condition: showLoading ?? false
            );
          }
        )
      ),
    );
  }
}