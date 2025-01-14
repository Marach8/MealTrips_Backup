import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_progress_indicator.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/view_models/track_order_viewmodel.dart';
import 'package:mealtrips_vendor_v2/shared/utils/constants/strings/other_strings.dart';
import 'package:mealtrips_vendor_v2/shared/utils/dialogs/material_banner_dialog.dart';
import 'package:mealtrips_vendor_v2/shared/widgets/elevated_button_widget.dart';

class OrderTracker extends StatelessWidget {
  const OrderTracker(this.orderStatus, {super.key});

  final int orderStatus;

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> orderStates = [
      {
        "title": "Order Accepted",
        "subtitle": "Order has been Accepted",
        "isDone": orderStatus >= 1,
        "icon": Icons.check,
      },
      {
        "title": "Processed",
        "subtitle": "Order has been Processed",
        "isDone": orderStatus >= 2,
        "icon": Icons.shopping_bag,
      },
      {
        "title": "Out for Delivery",
        "subtitle": "Order on it's way to the customer",
        "isDone": orderStatus >= 3,
        "icon": Icons.directions_bike_rounded,
      },
      {
        "title": "Order Delivered",
        "subtitle": "Your order has been delivered",
        "isDone": orderStatus >= 4,
        "icon": Icons.shopping_bag,
      },
    ];

    return Column(
      children: [
        ...List.generate(
          orderStates.length,
          (index) => Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Column(
              children: [
                OrderProgressIndicator(
                  icon: orderStates[index]["icon"],
                  isDone: orderStates[index]["isDone"],
                  title: orderStates[index]["title"],
                  subtitle: orderStates[index]["subtitle"],
                ),
                if (orderStatus == 1 && index == 0) ...[
                  const Gap(20),
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      return MealTripsElevatedButtonWidget(
                        showLoading:
                            ref.watch(trackOrderProvider).isGettingDispatch,
                        onPressed: () async {
                          final res = await ref
                              .read(trackOrderProvider)
                              .requestDispatcher();
                          if (res.isSuccessful ?? false) {
                          } else {
                            showSuccessOrFailureNotification(
                              response: res,
                            );
                          }
                        },
                        buttonTitle:
                            MealTripsOtherStrings.PROCEED_2_REQUEST_DISPATCHER,
                      );
                    },
                  ),
                ]
              ],
            ),
          ),
        ),
      ],
    );
  }
}
