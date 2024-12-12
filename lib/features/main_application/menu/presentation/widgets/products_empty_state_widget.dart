import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsProductsEmptyStateWidget extends StatelessWidget {
  final String item;
  const MealTripsProductsEmptyStateWidget({super.key, required this.item});

  @override
  Widget build(context) {
    return MealTripsCustomContainer(
      padding: const EdgeInsets.all(10),
      color: MealTripsColors.white, radius: 5,
      border: Border.all(color: MealTripsColors.grey),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MealTripsCustomContainer(
                  color: MealTripsColors.veryLightPurple,
                  padding: const EdgeInsets.all(5),
                  radius: 3, width: 30.h, height: 30.h,
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: Icon(Icons.info_outline_rounded, color: MealTripsColors.brandPurple)
                  ),
                ),
                const Gap(5),
                Text(
                  'No $item available',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: MealTripsColors.textDark
                  )
                ),
    
                Text(
                  maxLines: 2,
                  '${MealTripsOtherStrings.YOU_HAVE_NO_ITEM} $item',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: MealTripsFontSizes.size12,
                    color: MealTripsColors.lightDark3
                  )
                ),
              ],
            ),
          ),
          const Spacer(),
          Consumer(
            builder: (_, ref, __) {
              const actionsProduct = MealTripsOtherStrings.ACTIONS + MealTripsOtherStrings.UPLOAD_PRODUCT;
              final isLoading = ref.watch(globalBooleanProvider(actionsProduct)) ?? false;

              return MealTripsCustomContainer(
                onTap: () async{
                  final response = await ref.read(actionsProvider.notifier).ensureVendorIsApproved();
                  final response1 = response.first as GenericResponseModel;
                  final response2 = response.last as String?;
                  
                  if(context.mounted && response1.isSuccessful!){
                    context.pushNamed(MealTripsRoutes.UPLOAD_PRODUCT, extra: response2 ?? '');
                  }
                  else if (context.mounted){
                    await showAccountUnderReviewDialog(context);
                  }
                },
                padding: EdgeInsets.fromLTRB(10.w, 5.h, 10.w, 5.h),
                color: MealTripsColors.brandPurple,
                radius: 40,
                child: MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: isLoading,
                  secondChild: const MealTripsLoadingIndicatorWidget(size: 20,),
                  firstChild: Text(
                    MealTripsOtherStrings.UPLOAD,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: MealTripsColors.white
                    )
                  ),
                ),
              );
            }
          )
        ],
      ),
    );
  }
}