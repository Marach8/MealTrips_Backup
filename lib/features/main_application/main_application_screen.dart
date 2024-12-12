import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends ConsumerStatefulWidget {
  final String bizType;
  const MealTripsHomeScreen({super.key, required this.bizType});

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
    ref.read(robinStorageProvider).set(
      MealTripsOtherStrings.VENDOR_APP_STATUS,
      3.toString()
    );

    ref.read(authRepoProvider).sendVendorisActiveSignal(isActive: true);
    
    ref.read(homeDetailsProvider.notifier).fetchVendorProfile();
    ref.read(homeDetailsProvider.notifier).getVendorBalance();
    ref.read(homeDetailsProvider.notifier).fetchAllOrders();
    ref.read(menuProvider.notifier).fetchOpeningHours();
    ref.read(menuProvider.notifier).fetchTodayAvailability();
    ref.read(menuProvider.notifier).getToppings();
    ref.read(menuProvider.notifier).getAllProducts();
    ref.read(homeDetailsProvider.notifier).getAllTopSales();
    ref.read(businesDetailsProvider.notifier).fetchProductCategories();
    ref.read(homeDetailsProvider.notifier).fetchNotifications();
  }
  
  
  @override
  Widget build(context) {
    ref.listen(
      globalBooleanProvider(MealTripsOtherStrings.PROCEED_2_REQUEST_DISPATCHER),
      (prev, next){
        if(next ?? false){
          
        }
      }
    );


    return MealTripsAnnotatedRegionWidget(
      bgColor: MealTripsColors.almostWhite,
      child: Scaffold(
        backgroundColor: MealTripsColors.almostWhite,
        body: SafeArea(
          child: Consumer(
            builder: (_, ref, __) {
              final index = ref.watch(globalIntProvider(MealTripsOtherStrings.BOTTOM_NAV_BAR));
              return VendorStatusProvider(
                bizType: widget.bizType,
                child: IndexedStack(
                  index: index,
                  children: const [
                    MealTripsHomeViewWidget(),
                    MealTripsOrdersViewWidget(),
                    MealTripsQuickActionsViewWidget(),
                    MealTripsMainMenuViewWidget(),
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
  final String? bizType;

  const VendorStatusProvider({
    super.key, 
    required super.child,
    required this.bizType,
  });

  static VendorStatusProvider? of(BuildContext context)
    => context.dependOnInheritedWidgetOfExactType<VendorStatusProvider>();

  
  @override
  bool updateShouldNotify(covariant VendorStatusProvider oldWidget)
    => oldWidget.bizType != bizType;
}