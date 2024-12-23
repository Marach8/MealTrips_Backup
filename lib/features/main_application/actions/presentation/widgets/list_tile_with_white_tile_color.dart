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
    return MealTripsCustomContainer(
      onTap: onTap, radius: 6.r,
      color: MealTripsColors.white,
      margin: EdgeInsets.fromLTRB(5.w, 0, 5.w, 8.h),
      padding: EdgeInsets.fromLTRB(5.w, 24.h, 5.w, 24.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MealTripsImageLoaderWidget(imagePath: leadingImagePath),
          Gap(10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: MealTripsColors.lightBlack1,
                  )
                ),
                Gap(5.h),
                Text(
                  maxLines: 2, subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: MealTripsColors.lightBlack1,
                  )
                ),
              ],
            ),
          ),
          Gap(10.w),
          Consumer(
            builder: (_, ref, __) {
              bool? showLoading;
              const actionsProduct = MealTripsOtherStrings.ACTIONS + MealTripsOtherStrings.UPLOAD_PRODUCT;
    
              final vendorChecksLoading = ref.watch(globalBooleanProvider(actionsProduct)) ?? false;
              final txnLoading = ref.watch(accountProvider) is AsyncLoading;
              
              if(title == MealTripsOtherStrings.UPLOAD_PRODUCT){
                showLoading = vendorChecksLoading;
              }
              else if(title == MealTripsOtherStrings.MY_EARNINGS){
                showLoading = txnLoading;
              }
              
              return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                firstChild: const SizedBox.shrink(),
                secondChild: MealTripsLoadingIndicatorWidget(size: 20.dg, color: MealTripsColors.brandGreen),
                condition: showLoading ?? false
              );
            }
          )
        ]
      )
    );
  }
}