import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends ConsumerStatefulWidget {
  const MealTripsHomeScreen({super.key});

  @override
  ConsumerState<MealTripsHomeScreen> createState() => _MealTripsHomeScreenState();
}

class _MealTripsHomeScreenState extends ConsumerState<MealTripsHomeScreen> {
  @override
  void initState(){    
    super.initState();
    FlutterNativeSplash.remove();

    WidgetsBinding.instance.addPostFrameCallback((_) => _performInitializations());
  }

  void _performInitializations(){
    final didSignInWithGoogle = ref.read(globalBooleanProvider(MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE));
    if(didSignInWithGoogle ?? false){
      ref.read(robinStorageProvider).saveObject(
        MealTripsOtherStrings.SIGNED_IN_WITH_GOOGLE,
        true
      );
    }
    ref.read(robinStorageProvider).saveObject(
      MealTripsOtherStrings.USER_LOGGED_IN_STATUS,
      true
    );
    
    ref.read(homeDetailsProvider.notifier).getLoggedInVendorProfile();
    ref.read(homeDetailsProvider.notifier).getVendorBalance();
    ref.read(homeDetailsProvider.notifier).getAllOrders();
    ref.read(menuProvider.notifier).getVendorOpeningHours();
    ref.read(menuProvider.notifier).getToppings();
    ref.read(menuProvider.notifier).getAllProducts();
    ref.read(homeDetailsProvider.notifier).getAllTopSales();
    ref.read(businesDetailsProvider.notifier).getProductCategories();
  }
  
  
  @override
  Widget build(context) {    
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
