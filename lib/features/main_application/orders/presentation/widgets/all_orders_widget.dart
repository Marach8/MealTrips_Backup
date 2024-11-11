import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsAllOrdersTabView extends ConsumerWidget{
  final List<Order>? orders;
  const MealTripsAllOrdersTabView({
    super.key,
    required this.orders
  });

  @override
  Widget build(context, ref) {

    if(orders == null || orders!.isEmpty){
      return MealTripsEmptyOrderStateWidget(
        subtitle: 'You currently have no orders',
        onTap: () => ref.read(homeDetailsProvider.notifier).getAllOrders()
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (orders ?? []).map(
          (order){
            final orderTime = order.items?.first.date;
            final image = order.items?.first.product?.images?.first;
            final orderStatusResult = MealTripsHelperFunctions.checkOrderStatus(order.status);
            final status = orderStatusResult.first as String;
            final statusColor = orderStatusResult.last as Color;

            return ListTile(
              dense: true,
              onTap: () => context.pushNamed(
                MealTripsRoutes.FULL_ORDER_REQUEST,
                extra: order
              ),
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
                (order.user?.firstname ?? MealTripsOtherStrings.NEW_USER) + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              subtitle: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    MealTripsHelperFunctions.formatSendingTime(orderTime),
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                  Gap(20.w),
                  MealTripsCustomContainer(
                    padding: const EdgeInsets.fromLTRB(5, 2, 5, 2),
                    radius: 5,
                    color: statusColor.withOpacity(0.1),
                    child: Text(
                      status,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: MealTripsColors.brandOrange,
                        fontSize: MealTripsFontSizes.size10,
                        fontWeight: MealTripsFontWeights.black
                      )
                    ),
                  ),
                ],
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