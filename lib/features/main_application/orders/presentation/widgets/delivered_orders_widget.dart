import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsDeliveredOrdersTabView extends ConsumerWidget{
  final List<Order>? deliveredOrders;
  const MealTripsDeliveredOrdersTabView({
    super.key,
    required this.deliveredOrders
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if(deliveredOrders == null || deliveredOrders!.isEmpty){
      return MealTripsEmptyOrderStateWidget(
        subtitle: 'You currently have no delivered orders',
        onTap: () => ref.read(homeDetailsProvider.notifier).getAllOrders()
      );
    }
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (deliveredOrders ?? []).map(
          (deliveredOrder){
            final orderTime = deliveredOrder.items?.first.date;
            final image = deliveredOrder.items?.first.product?.images?.first;
            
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
                MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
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