import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsQuickActionsViewWidget extends StatelessWidget {
  const MealTripsQuickActionsViewWidget({super.key});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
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
                      final response = await ref.read(actionsProvider.notifier).gotoUploadProductScreen();
                      final response1 = response.first as GenericResponseModel;
                      final response2 = response.last as String?;
                      
                      if(context.mounted && response1.isSuccessful!){
                        context.pushNamed(MealTripsRoutes.UPLOAD_PRODUCT, extra: response2 ?? '');
                      }
                      else if(context.mounted){
                        await showSuccessOrFailureNotification(context: context, response: response1);
                      }
                    },
                    leadingImagePath: MealTripsImageStrings.FORK_ICON,
                    subtitle: MealTripsOtherStrings.ADD_A_PRODUCT_DESC,
                    title: MealTripsOtherStrings.UPLOAD_PRODUCT,
                  ),

                  MealTripsListTileWithWhiteTileColor(
                    onTap: ()async{
                      final txns = ref.read(accountProvider.notifier).getVendorTxns;
                      if(txns != null){
                        context.pushNamed(MealTripsRoutes.WALLET);
                      }
                      else{
                        final response = await ref.read(accountProvider.notifier).getAllVendorTxns();
                        await Future.delayed(const Duration(milliseconds: 700));
                        if(context.mounted && !response.isSuccessful!){
                          await showSuccessOrFailureNotification(context: context, response: response);
                        }
                        else if(context.mounted){
                          context.pushNamed(MealTripsRoutes.WALLET);
                        }
                      }
                    },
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
