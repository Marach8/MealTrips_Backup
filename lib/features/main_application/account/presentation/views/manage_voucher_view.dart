import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsManageVoucherScreen extends ConsumerWidget {
  const MealTripsManageVoucherScreen({super.key});

  @override
  Widget build(context, ref) {
    final isLoading = ref.watch(businesDetailsProvider) is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.MANAGE_VOUCHER),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 2 * kBottomNavigationBarHeight),
            physics: const BouncingScrollPhysics(),
            child: Column(
              children: [
                const MealTripsVoucherWidget(),
                Gap(20.h),        
                const MealTripsVoucherWidget()
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: ()async{
                final categoriesData = ref.read(businesDetailsProvider.notifier).getCategoriesData;
                if(categoriesData == null){
                  final response = await ref.read(businesDetailsProvider.notifier).getProductCategories();
                  if(context.mounted && !response.isSuccessful!){
                    await showSuccessOrFailureNotification(context: context, response: response);
                  }
                  else if(context.mounted){
                    context.pushNamed(MealTripsRoutes.CREATE_VOUCHER);
                  }
                }
                else{
                  context.pushNamed(MealTripsRoutes.CREATE_VOUCHER);
                }
              },
              buttonTitle: MealTripsOtherStrings.CREATE_NEW_VOUCHER,
            ),
          ),
        ),
      ),
    );
  }
}

