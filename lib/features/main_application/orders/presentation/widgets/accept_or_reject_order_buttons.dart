import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfRejectOrAcceptOrderButtons extends StatelessWidget {
  final Order pendingOrder;
  final bool rejectBtnLoading, acceptBtnLoading;
  const MealTripsRowOfRejectOrAcceptOrderButtons({
    super.key,
    required this.pendingOrder,
    required this.rejectBtnLoading,
    required this.acceptBtnLoading
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MealTripsOutlinedButtonWidget(
            padding: EdgeInsets.zero,
            showLoading: rejectBtnLoading,
            onPressed: ()async{
              final ref = MealTripsHelperFunctions.getRef(context);
              final orderIsValid = pendingOrder.status == OrderStatusEnum.pending.name
              || pendingOrder.status == OrderStatusEnum.pending_payment.name;
              
              if(orderIsValid){
                final rejectionReason = await showReasonForRejection(context);
                if(rejectionReason != null){
                  final response = await ref.read(homeDetailsProvider.notifier).rejectAnOrder(
                    orderUid: pendingOrder.id.toString(),
                    reason: rejectionReason
                  );
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                  else{
                    final orders = ref.read(homeDetailsProvider.notifier).getListOfOrders;
                    orders!.removeWhere((order) => order.id == pendingOrder.id);
                    ref.read(homeDetailsProvider.notifier).setOrders = orders;
                    await Future.delayed(const Duration(milliseconds: 200));
                    if(context.mounted){context.pop();}
                  }
                }
              }
              else{
                showSuccessOrFailureNotification(
                  response: GenericResponseModel(
                    isSuccessful: false,
                    responseMessage: MealTripsOtherStrings.ORDER_EXPIRED
                  )
                );
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.close, color: MealTripsColors.redColor),
                const Gap(5),
                Text(
                  MealTripsOtherStrings.REJECT_ORDER,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.darkGreenBgColor
                  ),
                )
              ],
            ),
          ),
        ),

        Gap(15.w),

        Expanded(
          child: MealTripsElevatedButtonWidget(
            showLoading: acceptBtnLoading,
            onPressed: () async{  
              final ref = MealTripsHelperFunctions.getRef(context);
              final orderIsValid = pendingOrder.status == OrderStatusEnum.pending.name;
              if(orderIsValid){
                final vendorChoice = await showConfirmOrderAcceptanceDialog(context);
                if(vendorChoice == MealTripsOtherStrings.ACCEPT_ORDER && context.mounted){
                  final response = await ref.read(homeDetailsProvider.notifier).acceptAnOrder(pendingOrder.id.toString());

                  if(context.mounted && response.isSuccessful!){
                    context.pushNamed(MealTripsRoutes.ORDER_ACCEPTED, extra: pendingOrder);                   
                  }
                  else{
                    showSuccessOrFailureNotification(response: response); 
                  }
                }
              }
              else{
                showSuccessOrFailureNotification(
                  response: GenericResponseModel(
                    isSuccessful: false,
                    responseMessage: MealTripsOtherStrings.ORDER_EXPIRED
                  )
                );
              }
            },
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check),
                const Gap(5),
                Text(
                  MealTripsOtherStrings.ACCEPT_ORDER,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: MealTripsColors.white
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
