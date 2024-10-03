import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPendingOrdersTabView extends ConsumerWidget{
  final List<Order>? pendingOrders;
  const MealTripsPendingOrdersTabView({
    super.key,
    required this.pendingOrders
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if(pendingOrders == null || pendingOrders!.isEmpty){
      return const MealTripsEmptyOrderStateWidget(
        subtitle: 'You currently have no pending orders',
      );
    }
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (pendingOrders ?? []).map(
          (pendingOrder){
            final orderTime = pendingOrder.items?.first.product?.createdAt;

            return ListTile(
              onTap: () => context.pushNamed(
                MealTripsRoutes.FULL_ORDER_REQUEST,
                extra: pendingOrder
              ),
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
                MealTripsHelperFunctions.formatSendingTime(orderTime),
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