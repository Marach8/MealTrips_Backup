import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsHomeScreen extends StatelessWidget {
  const MealTripsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                children: [
                  const MealTripsHomeViewWidget(),
                  const MealTripsAllOrdersViewWidget(),
                  const MealTripsQuickActionsViewWidget(),
                  Container(color: Colors.blue,),
                  const MealTripsMainAccountViewWidget()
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
