import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPendingOrdersTabView extends ConsumerWidget{
  final List<Order>? pendingOrders;
  const MealTripsPendingOrdersTabView({
    super.key,
    required this.pendingOrders
  });

  @override
  Widget build(context, ref) {
    if(pendingOrders == null || pendingOrders!.isEmpty){
      return MealTripsEmptyStateWidget(
        subtitle: MealTripsOtherStrings.NO_PENDING_ORDERS,
        onTap: () => ref.read(homeDetailsProvider.notifier).fetchAllOrders()
      );
    }
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (pendingOrders ?? []).map(
          (pendingOrder){
            final orderTime = pendingOrder.items?.first.date;
            final image = pendingOrder.items?.first.product?.images?.first;

            return ListTile(
              onTap: () => context.pushNamed(
                MealTripsRoutes.FULL_ORDER_REQUEST,
                extra: pendingOrder
              ),
              dense: true,
              horizontalTitleGap: 10,
              contentPadding: EdgeInsets.zero,
              leading: MealTripsCustomContainer(
                boxShape: BoxShape.circle,
                height: 40, width: 40,
                radius: 20,
                clipBehavior: Clip.hardEdge,
                color: MealTripsColors.darkGreenBgColor,
                child: MealTripsImageLoaderWidget(
                  boxFit: BoxFit.fill,
                  imagePath: image ?? ''
                ),
              ),
              title: Text(
                (pendingOrder.user?.firstname ?? MealTripsOtherStrings.NEW_USER) + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              subtitle: Text(
                (orderTime ?? '').formatDateTime(showDetailed: true),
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