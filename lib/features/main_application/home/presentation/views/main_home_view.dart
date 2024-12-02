import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeViewWidget extends StatelessWidget {
  const MealTripsHomeViewWidget({
    super.key,
  });

  @override
  Widget build(context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(15.w, kToolbarHeight*0.3, 15.w, 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Consumer(
                  builder: (_, ref, __) {                      
                    final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.A_NEW_USER));
                    final vendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;

                    if(isLoading ?? false){
                      return MealTripsLoadingIndicatorWidget(
                        color: MealTripsColors.vendorSideBgColor
                      );
                    }
                
                    if(vendorData == null){
                      return  MealTripsRefreshWidget(
                        onRefresh: () async{
                          final response = await ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                        }
                      );
                    }

                    final bizName = vendorData.data?.profile?.businessName;
                    return Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            MealTripsOtherStrings.WELCOME,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: MealTripsColors.brandGreen
                            ),
                          ),
                          Text(
                            bizName ?? bizName ?? MealTripsOtherStrings.NEW_USER,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              color: MealTripsColors.brandGreen,
                              fontWeight: MealTripsFontWeights.black
                            ),
                          )
                        ],
                      ),
                    );
                  }
                ),
                Gap(10.w),
                const MealTripsNotificationWidget()
              ],
            ),
          ),
    
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsContainerWithVendorBalance(),
          ),
    
          Gap(40.h),
    
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsPendingOrdersInTheHomeViewWidget(),
          ),

          Gap(40.h),    
          const MealTripsTopSalesPageViewWidget(),  
        ],
      ),
    );
  }
}