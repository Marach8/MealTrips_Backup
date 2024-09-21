import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAllOrdersTabView extends ConsumerWidget{
  final List<Order>? orders;
  const MealTripsAllOrdersTabView({
    super.key,
    required this.orders
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    if(orders == null || orders!.isEmpty){
      return const MealTripsEmptyOrderStateWidget(
        subtitle: 'You currently have no orders',
      );
    }
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: orders!.map(
          (pendingOrder){
            return ListTile(
              dense: true,
              horizontalTitleGap: 10,
              contentPadding: EdgeInsets.zero,
              leading: MealTripsCircleAvatar(diameter: 40, color: MealTripsColors.darkGreenBgColor),
              title: Text(
                pendingOrder.user!.firstname! + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              subtitle: Text(
                MealTripsHelperFunctions.formatSendingTime(pendingOrder.orderDate),
                style: Theme.of(context).textTheme.bodySmall
              ),
              trailing: MealTripsCircleAvatar(
                diameter: 40, 
                color: MealTripsColors.darkGreenBgColor.withOpacity(0.1),
                child: const Icon(Icons.arrow_right_alt_outlined),
              ),
            );
          }
        ).toList()
      )
    );
  }
}