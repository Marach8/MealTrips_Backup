
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends StatelessWidget {
  const MealTripsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ref = MealTripsHelperFunctions.getRef(context);
    WidgetsBinding.instance.addPostFrameCallback(
      (_){
        ref.read(homeDetailsProvider.notifier).getVendorBalance();
        ref.read(homeDetailsProvider.notifier).getAllOrders();
        ref.read(menuProvider.notifier).getVendorOpeningHours();
        ref.read(menuProvider.notifier).getToppings();
        ref.read(menuProvider.notifier).getAllProducts();
        ref.read(homeDetailsProvider.notifier).getAllTopSales();
      }
    );
    
    return MealTripsAnnotatedRegionWidget(
      bgColor: MealTripsColors.uploadProductBgColor,
      child: Scaffold(
        backgroundColor: MealTripsColors.uploadProductBgColor,
        body: SafeArea(
          child: Consumer(
            builder: (_, ref, __) {
              final index = ref.watch(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
              return IndexedStack(
                index: index,
                children: const [
                  MealTripsHomeViewWidget(),
                  MealTripsAllOrdersViewWidget(),
                  MealTripsQuickActionsViewWidget(),
                  MealTripsMainMenuView(),
                  MealTripsMainAccountViewWidget()
                ],
              );
            }
          ),
        ),
        bottomNavigationBar:const MealTripsNavigationBarWidget()
      ),
    );
  }
}
