import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends ConsumerStatefulWidget {
  final String? vendorStatus;
  const MealTripsHomeScreen({super.key, this.vendorStatus});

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
              return VendorStatusProvider(
                vendorStatus: widget.vendorStatus,
                child: IndexedStack(
                  index: index,
                  children: const [
                    MealTripsHomeViewWidget(),
                    MealTripsAllOrdersViewWidget(),
                    MealTripsQuickActionsViewWidget(),
                    MealTripsMainMenuView(),
                    MealTripsMainAccountViewWidget()
                  ],
                ),
              );
            }
          ),
        ),
        bottomNavigationBar:const MealTripsNavigationBarWidget()
      ),
    );
  }
}




class VendorStatusProvider extends InheritedWidget{
  final String? vendorStatus;

  const VendorStatusProvider({
    super.key, 
    required super.child,
    required this.vendorStatus,
  });

  static VendorStatusProvider? of(BuildContext context)
    => context.dependOnInheritedWidgetOfExactType<VendorStatusProvider>();

  
  @override
  bool updateShouldNotify(covariant VendorStatusProvider oldWidget)
    => oldWidget.vendorStatus != vendorStatus;
}