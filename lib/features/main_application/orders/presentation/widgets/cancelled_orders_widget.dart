import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCancelledOrdersTabView extends ConsumerWidget{
  final List<Order>? cancelledOrders;
  const MealTripsCancelledOrdersTabView({
    super.key,
    required this.cancelledOrders
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if(cancelledOrders == null || cancelledOrders!.isEmpty){
      return MealTripsEmptyStateWidget(
        subtitle: MealTripsOtherStrings.NO_CANCELLED_ORDERS,
        onTap: () => ref.read(homeDetailsProvider.notifier).fetchAllOrders()
      );
    }
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (cancelledOrders ?? []).map(
          (cancelledOrder){
            final orderTime = cancelledOrder.items?.first.date;
            final image = cancelledOrder.items?.first.product?.images?.first;
            
            return ListTile(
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
                (cancelledOrder.user?.firstname ?? MealTripsOtherStrings.NEW_USER) + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              subtitle: Text(
                (orderTime ?? '').formatDateTime(showDetailed: true),
                style: Theme.of(context).textTheme.bodySmall
              ),
            );
          }
        ).toList()
      )
    );
  }
}