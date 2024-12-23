import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsManageVoucherScreen extends StatelessWidget {
  const MealTripsManageVoucherScreen({super.key});

  @override
  Widget build(context) {
    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.MANAGE_VOUCHER),
      
        body: Consumer(
          builder: (_, ref, __) {
            int index = 0;
            final isLoading = ref.watch(globalBooleanProvider(MealTripsOtherStrings.VOUCHER)) ?? false;
            final vouchers = ref.read(accountProvider.notifier).getVendorCoupons;
              
            ref.watch(globalBooleanProvider(MealTripsOtherStrings.NO_VOUCHERS));
        
            if(isLoading){index = 1;}
            else if((vouchers?.data?.data ?? []).isEmpty){index = 2;}        
            
            return MealTripsMultipleWidgetsAnimatedSwitcher(
              child: index == 1 ? Center(
                child: MealTripsLoadingIndicatorWidget(
                  key: const ValueKey(1),
                  color: MealTripsColors.brandPurple,
                ),
              ) : index == 2 ? MealTripsEmptyStateWidget(
                key: const ValueKey(2),
                title: MealTripsOtherStrings.NO_VOUCHERS,
                subtitle: MealTripsOtherStrings.VOUCHERS_WILL_APPEAR_HERE,
                imagePath: MealTripsImageStrings.EMPTY_ORDERS_ICON,
                onTap: () async{
                  final response = await ref.read(accountProvider.notifier).fetchVendorVouchers();
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                },
              ) : ListView.builder(
                padding: const EdgeInsets.fromLTRB(15, 0, 15, 2 * kBottomNavigationBarHeight),
                physics: const BouncingScrollPhysics(),
                key: const ValueKey(3),
                itemCount: vouchers?.data?.data?.length,
                itemBuilder: (_, listIndex){
                  final couponData = vouchers?.data?.data?.elementAt(listIndex);
                  return Consumer(
                    builder: (_, ref, __) {
                      final identity = (couponData?.uuid ?? '') + MealTripsOtherStrings.DELETE;
                      final shouldDelete = ref.watch(globalBooleanProvider(identity)) ?? false;
            
                      return MealTripsAnimatedCrossFadeWidget(
                        condition: shouldDelete,
                        firstChild: const SizedBox.shrink(),
                        secondChild: Visibility(
                          visible: !shouldDelete,
                          child: MealTripsVoucherWidget(couponData: couponData ?? CouponData())
                        ),
                      );
                    }
                  );
                },
              )
            );
          }
        ),
      
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: MealTripsElevatedButtonWidget(
            onPressed: (){
              final ref = MealTripsHelperFunctions.getRef(context);
              final categoriesData = ref.read(businesDetailsProvider.notifier).getActiveCategories;
              if(categoriesData == null){
                ref.read(businesDetailsProvider.notifier).fetchProductCategories();
              }
              context.pushNamed(MealTripsRoutes.CREATE_VOUCHER);
            },
            buttonTitle: MealTripsOtherStrings.CREATE_NEW_VOUCHER,
          ),
        ),
      ),
    );
  }
}

