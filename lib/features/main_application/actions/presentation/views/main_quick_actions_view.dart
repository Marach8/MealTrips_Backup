import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsQuickActionsViewWidget extends StatelessWidget {
  const MealTripsQuickActionsViewWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        backgroundColor: MealTripsColors.uploadProductBgColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 40, 15, 15),
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    MealTripsOtherStrings.QUICK_ACTIONS,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      fontSize: MealTripsFontSizes.size20
                    ),
                  ),
                  Gap(20.h),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: () async{
                      final ref = MealTripsHelperFunctions.getRef(context);
                      await ref.read(homeDetailsProvider.notifier).getLoggedInUserProfile().then(
                        (response) async{
                          if(response.isSuccessful!){
                            final loggedInVendorData = ref.read(homeDetailsProvider.notifier).getVendorProfile;
                            final vendorIsApproved = loggedInVendorData?.data?.profile?.isApproved == 1.toString();

                            if(vendorIsApproved){
                              final businessType = await ref.read(robinStorageProvider).get(
                                MealTripsOtherStrings.BIZ_TYPE,
                              ) as String;
                              final response = await ref.read(businesDetailsProvider.notifier).getProductCategories();
                              
                              if(context.mounted && response.isSuccessful!){
                                //An indication that we are going into the upload product screen from the main app
                                ref.read(robinStorageProvider).saveObject(
                                  MealTripsRoutes.UPLOAD_PRODUCT,
                                  true
                                );
                                context.pushNamed(MealTripsRoutes.UPLOAD_PRODUCT, extra: businessType);
                              }
                              else{
                                if(context.mounted){
                                  await showSuccessOrFailureNotification(context: context, response: response);
                                }
                              }
                            }

                            else{
                              if(context.mounted){
                                await showSuccessOrFailureNotification(
                                  duration: 6,
                                  context: context,
                                  response: GenericResponseModel(
                                    isSuccessful: false,
                                    responseMessage: MealTripsOtherStrings.VENDOR_ACCOUNT_UNDER_REVIEW
                                  )
                                );
                              }
                            }
                          }

                          else{
                            if(context.mounted){
                              await showSuccessOrFailureNotification(context: context, response: response);
                            }
                          }
                        }
                      );
                    },
                    showLoading: true,
                    leadingImagePath: MealTripsImageStrings.FORK_ICON,
                    subtitle: MealTripsOtherStrings.ADD_A_PRODUCT_DESC,
                    title: MealTripsOtherStrings.UPLOAD_PRODUCT,
                  ),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.EYE_IN_BOX_ICON,
                    subtitle: MealTripsOtherStrings.MY_EARNINGS_DESC,
                    title: MealTripsOtherStrings.MY_EARNINGS,
                  ),
                  MealTripsListTileWithWhiteTileColor(
                    onTap: (){},
                    leadingImagePath: MealTripsImageStrings.BLUE_RECEIPT,
                    subtitle: MealTripsOtherStrings.MANAGE_MY_PLAN_DESC,
                    title: MealTripsOtherStrings.MANAGE_MY_PLAN,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
