import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsProcessingOrdersTabView extends ConsumerWidget{
  final List<Order>? processingOrders;
  const MealTripsProcessingOrdersTabView({
    super.key,
    required this.processingOrders
  });

  @override
  Widget build(context, ref) {
    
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
                (processingOrder.user?.firstname ?? MealTripsOtherStrings.NEW_USER) + MealTripsOtherStrings.JUST_PLACED_AN_ORDER,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontSize: MealTripsFontSizes.size14
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    (orderTime ?? '').formatDateTime(showDetailed: true),
                    style: Theme.of(context).textTheme.bodySmall
                  ),
                  Gap(5.h),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const MealTripsImageLoaderWidget(
                        imagePath: MealTripsImageStrings.NAIRA_ICON3,
                        height: 15,
                      ),
                      Text(
                        processingOrder.total.toString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.brandOrange,
                          fontWeight: MealTripsFontWeights.black
                        )
                      ),
                    ],
                  ),
                ],
              ),
              trailing: Consumer(
                builder: (_, ref, __) {
                  final identity = '${processingOrder.id}${MealTripsOtherStrings.PROCESSING}';
                  final isLoading = ref.watch(globalBooleanProvider(identity)) ?? false;

                  return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                    duration: 500,
                    condition: !isLoading,
                    firstChild: Padding(
                      padding: const EdgeInsets.fromLTRB(0, 5, 28, 5),
                      child: MealTripsLoadingIndicatorWidget(
                        size: 20,
                        color: MealTripsColors.brandGreen,
                      ),
                    ),
                    secondChild: GestureDetector(
                      onTap: () async{
                        final orderStatus = processingOrder.status;
                        if(orderStatus == OrderStatusEnum.accepted.name){
                          context.pushNamed(
                            MealTripsRoutes.ORDER_ACCEPTED,
                            extra: processingOrder
                          );
                        }

                        else{
                          final response = await ref.read(orderDetailProvider.notifier).getRiderStatusForAnOrder(processingOrder.id ?? '');
                          await Future.delayed(const Duration(milliseconds: 500));
                          if(context.mounted && response.isSuccessful!){
                            final riderStatus = ref.read(orderDetailProvider.notifier).riderStatusResponse;
                            
                            if(riderStatus?.data?.status == RiderStatusEnum.rider_picked_up_order.name){
                              context.pushNamed(
                                MealTripsRoutes.ORDER_ENROUTE,
                                extra: riderStatus?.data?.order?.subTotal.toString()
                              );
                            }
                            else if(riderStatus?.data?.status == RiderStatusEnum.order_delivered.name){
                              ref.read(homeDetailsProvider.notifier).setOrderStatus(
                                status: OrderStatusEnum.completed.name, 
                                orderId: processingOrder.id ?? ''
                              );
                              context.pushNamed(
                                MealTripsRoutes.ORDER_DELIVERED,
                                extra: riderStatus?.data?.order?.subTotal.toString()
                              );
                            }
                            else {
                              await showDispatcherComingDialog(
                                context: context,
                                status: riderStatus!
                              );
                            }
                          }
                          else if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                        }
                        
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            MealTripsOtherStrings.TRACK,
                            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              fontSize: MealTripsFontSizes.size14,
                              color: MealTripsColors.brandGreen
                            )
                          ),
                          Gap(5.w),
                          const Icon(Icons.arrow_right_alt_outlined),
                        ],
                      ),
                    ),
                  );
                }
              ),
            );
          }
        ).toList()
      )
    );
  }
}