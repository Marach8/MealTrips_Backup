import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsReferralWidget extends StatelessWidget {
  final String title, subtitle, validUntil;
  final Future<GenericResponseModel> Function()? function;
  const MealTripsReferralWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.validUntil,
    this.function
  });

  @override
  Widget build(context) {
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [        
        MealTripsCustomContainer(
          radius: 6.r,
          color: MealTripsColors.lightVendorColor,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(15),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size20
                            ),                    
                          ),
                          Text(
                            subtitle,
                            maxLines: 2,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: MealTripsFontSizes.size14
                            ),                    
                          ),
                        ],
                      ),
                    ),
                    const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.REFERRAL_ICON)
                  ],
                ),
              ),
              
              Gap(30.h),
        
              MealTripsCustomContainer(
                radius: 6.r,
                padding: const EdgeInsets.all(15),
                color: MealTripsColors.vendorSideBgColor,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          MealTripsOtherStrings.VALID_UNTIL,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                        Text(
                          validUntil,
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: MealTripsFontSizes.size14
                          ),                    
                        ),
                      ],
                    ),
                    Gap(20.w),
                    
                    function != null ? Expanded(
                      child: Consumer(
                        builder: (_, ref, __) { 
                          final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.VIEW_PERFOMANCE));
                          return MealTripsElevatedButtonWidget(
                            loadingIndicatorColor: MealTripsColors.vendorSideBgColor,
                            showLoading: isLoading,
                            onPressed: ()async{
                              final response = await function!();
                              await Future.delayed(const Duration(seconds:1));
                              if(context.mounted && response.isSuccessful!){
                                final data = response.data as List<Referral>?;
                                await showReferralsDisplayDialog(
                                  context: context,
                                  noOfReferrals: data?.length ?? 0
                                );
                              }
                              else if(context.mounted){
                                await showSuccessOrFailureNotification(context: context, response: response);
                              }
                            },
                            buttonTitle: MealTripsOtherStrings.VIEW_PERFOMANCE,
                            buttonBgColor: MealTripsColors.white,
                            buttonFgColor: MealTripsColors.vendorSideBgColor,
                          );
                        }
                      ),
                    ) : const SizedBox.shrink()
                  ],
                ),
              )
            ],
          ),
        ),
        const Gap(10)
      ],
    );
  }
}
