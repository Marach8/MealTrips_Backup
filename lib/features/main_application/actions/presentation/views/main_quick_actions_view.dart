import 'package:mealtrips_vendor_v2/features/post_auth/view_models/combo_form_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsQuickActionsViewWidget extends StatelessWidget {
  const MealTripsQuickActionsViewWidget({super.key});

  @override
  Widget build(context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(15.w, 40.h, 15.w, 15.h),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                MealTripsOtherStrings.QUICK_ACTIONS,
                style: Theme.of(context)
                    .textTheme
                    .displayLarge
                    ?.copyWith(fontSize: MealTripsFontSizes.size20),
              ),
              Gap(20.h),

              MealTripsListTileWithWhiteTileColor(
                onTap: () async {
                  ref.invalidate(
                      globalObjectProvider(MealTripsOtherStrings.TOPPINGS));
                  final response = await ref
                      .read(actionsProvider.notifier)
                      .ensureVendorIsApproved();
                  final response1 = response.first as GenericResponseModel;
                  final response2 = response.last as String?;

                  if (context.mounted && response1.isSuccessful!) {
                    final categories = ref
                        .read(businesDetailsProvider.notifier)
                        .getActiveCategories;
                    if ((categories ?? []).isEmpty) {
                      ref
                          .read(businesDetailsProvider.notifier)
                          .fetchProductCategories();
                    }
                    ref.read(comboProvider).clear();
                    context.pushNamed(MealTripsRoutes.UPLOAD_PRODUCT,
                        extra: response2 ?? '');
                  } else if (context.mounted) {
                    await showAccountUnderReviewDialog(context);
                  }
                },
                leadingImagePath: MealTripsImageStrings.FORK_ICON,
                subtitle: MealTripsOtherStrings.ADD_A_PRODUCT_DESC,
                title: MealTripsOtherStrings.UPLOAD_PRODUCT,
              ),

              MealTripsListTileWithWhiteTileColor(
                onTap: () async {
                  final txns = ref.read(accountProvider.notifier).getVendorTxns;
                  if (txns == null) {
                    ref.read(accountProvider.notifier).fetchVendorTxns();
                  }
                  context.pushNamed(MealTripsRoutes.WALLET);
                },
                leadingImagePath: MealTripsImageStrings.EYE_IN_BOX_ICON,
                subtitle: MealTripsOtherStrings.MY_EARNINGS_DESC,
                title: MealTripsOtherStrings.MY_EARNINGS,
              ),

              MealTripsListTileWithWhiteTileColor(
                onTap: () {
                  final cats = ref
                      .read(businesDetailsProvider.notifier)
                      .getActiveCategories;
                  if ((cats ?? []).isEmpty) {
                    ref
                        .read(businesDetailsProvider.notifier)
                        .fetchProductCategories();
                  }
                  context.pushNamed(MealTripsRoutes.MANAGE_CATS);
                },
                leadingImagePath: MealTripsImageStrings.BLUE_RECEIPT,
                subtitle: MealTripsOtherStrings.MY_CATS_DESC,
                title: MealTripsOtherStrings.MY_CATS,
              ),

              // MealTripsListTileWithWhiteTileColor(
              //   onTap: (){},
              //   leadingImagePath: MealTripsImageStrings.BLUE_RECEIPT,
              //   subtitle: MealTripsOtherStrings.MANAGE_MY_PLAN_DESC,
              //   title: MealTripsOtherStrings.MANAGE_MY_PLAN,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
