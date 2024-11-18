import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsProcessingOrdersTabView extends ConsumerWidget{
  final List<Order>? processingOrders;
  const MealTripsProcessingOrdersTabView({
    super.key,
    required this.processingOrders
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if(processingOrders == null || processingOrders!.isEmpty){
      return MealTripsEmptyStateWidget(
        subtitle: MealTripsOtherStrings.NO_PROCESSING_ORDERS,
        onTap: () => ref.read(homeDetailsProvider.notifier).fetchAllOrders()
      );
    }

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      child: Column(
        children: (processingOrders ?? []).map(
          (processingOrder){
            final orderTime = processingOrder.items?.first.date;
            final image = processingOrder.items?.first.product?.images?.first;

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
                processingOrder.user!.firstname! + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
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