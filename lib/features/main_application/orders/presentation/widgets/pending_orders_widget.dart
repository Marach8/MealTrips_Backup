import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsPendingOrdersTabView extends ConsumerWidget{
  final List<Order>? pendingOrders;
  const MealTripsPendingOrdersTabView({super.key, required this.pendingOrders});

  @override
  Widget build(context, ref) {
    Future.delayed(
      const Duration(milliseconds: 200),
      () {
        if((pendingOrders ?? []).isEmpty){
          ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.CHECKOUT_NEW_ORDERS));
        }
        else{
          MealTripsHelperFunctions.setAProvider(
            provider: globalBooleanProvider(MealTripsOtherStrings.CHECKOUT_NEW_ORDERS),
            value: true, widgetRef: ref
          );
        }
      }
    );
    
    if((pendingOrders ?? []).isEmpty){
      return MealTripsEmptyStateWidget(
        subtitle: MealTripsOtherStrings.NO_PENDING_ORDERS,
        onTap: () => ref.read(homeDetailsProvider.notifier).fetchAllOrders()
      );
    }

    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(15),
      itemCount: pendingOrders?.length,
      itemBuilder: (_, listIndex){
        final pendingOrder = pendingOrders?.elementAt(listIndex);

        final orderTime = pendingOrder?.orderDate;
        final image = pendingOrder?.items?.first.product?.images?.first;
        final time = (orderTime ?? '').formatDateTime(showDetailed: true);

        final typeOfPick = pendingOrder?.items?.length == 1 ? MealTripsOtherStrings.SINGLE_PICK
          : MealTripsOtherStrings.MULTIPLE_PICK;

        Future.delayed(
          const Duration(milliseconds: 200),
          () => MealTripsHelperFunctions.setAProvider(
            provider: globalStringProvider(pendingOrder?.id ?? ''),
            value: '$typeOfPick  $time', widgetRef: ref
          )
        );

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
            height: 40, width: 40, radius: 20,
            clipBehavior: Clip.hardEdge,
            color: MealTripsColors.darkGreenBgColor,
            child: MealTripsImageLoaderWidget(
              boxFit: BoxFit.fill,
              imagePath: image ?? ''
            ),
          ),
          title: Text(
            (pendingOrder?.user?.firstname ?? MealTripsOtherStrings.NEW_USER) + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontSize: MealTripsFontSizes.size14
            ),
          ),
          subtitle: Text(
            '$typeOfPick  $time',
            style: Theme.of(context).textTheme.bodySmall
          ),
          trailing: MealTripsCircleAvatar(
            diameter: 40, 
            color: MealTripsColors.darkGreenBgColor.withOpacity(0.1),
            child: const Icon(Icons.arrow_right_alt_outlined),
          ),
        );
      },
    );
  }
}