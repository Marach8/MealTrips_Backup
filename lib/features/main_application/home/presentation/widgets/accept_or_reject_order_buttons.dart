import 'package:mealtrips_vendor_v2/global_export.dart';
import 'dart:developer' as marach show log;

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
              final createdAt = pendingOrder.items?.first.product?.createdAt;
              final orderIsValid = MealTripsHelperFunctions.orderIsStillValid(createdAt);
              
              if(orderIsValid){
                final rejectionReason = await showReasonForRejection(context);
                if(rejectionReason != null){
                  final response = await ref.read(homeDetailsProvider.notifier).rejectAnOrder(
                    orderUid: pendingOrder.id!,
                    reason: rejectionReason
                  );
                  if(context.mounted){
                    await showSuccessOrFailureNotification(context: context, response: response);
                    if(context.mounted && response.isSuccessful!){
                      final orders = ref.read(homeDetailsProvider.notifier).getListOfOrders;
                      orders!.removeWhere(
                        (order) => order.id == pendingOrder.id
                      );
                      ref.read(homeDetailsProvider.notifier).setOrders = orders;
                    }
                  }
                }
              }
              else{
                await showSuccessOrFailureNotification(
                  context: context,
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
              final createdAt = pendingOrder.items?.first.product?.createdAt;
              final orderIsValid = MealTripsHelperFunctions.orderIsStillValid(createdAt);

              context.pushNamed(
                MealTripsRoutes.ORDER_ACCEPTED,
                extra: pendingOrder
              );

              // if(orderIsValid){
              //   final vendorChoice = await showConfirmOrderAcceptanceDialog(context);
              //   if(vendorChoice == MealTripsOtherStrings.ACCEPT_ORDER && context.mounted){
              //     final response = await ref.read(homeDetailsProvider.notifier).acceptAnOrder(pendingOrder.id!);

              //     if(context.mounted){
              //       await showSuccessOrFailureNotification(context: context, response: response);
              //       if(context.mounted && response.isSuccessful!){
              //         context.pushNamed(
              //           MealTripsRoutes.ORDER_ACCEPTED,
              //           extra: pendingOrder
              //         );
              //       }
              //     }
              //   }
              // }
              // else{
              //   await showSuccessOrFailureNotification(
              //     context: context,
              //     response: GenericResponseModel(
              //       isSuccessful: false,
              //       responseMessage: MealTripsOtherStrings.ORDER_EXPIRED
              //     )
              //   );
              // }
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
