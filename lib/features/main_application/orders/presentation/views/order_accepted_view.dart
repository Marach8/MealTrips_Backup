import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsOrderAcceptedScreen extends ConsumerWidget {
  final Order order;
  const MealTripsOrderAcceptedScreen({super.key, required this.order});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLoading = ref.watch(orderDetailProvider) is AsyncLoading;

    final isRestaurant =
        VendorStatusProvider.of(context)?.bizType?.toLowerCase() ==
            MealTripsOtherStrings.RESTAURANT.toLowerCase();

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(15, 50, 15, 50),
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Text(MealTripsOtherStrings.ORDER_ACCEPTED,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(fontSize: MealTripsFontSizes.size24)),
                    ),
                    Gap(15.h),
                    Text(
                        textAlign: TextAlign.center,
                        maxLines: 5,
                        MealTripsOtherStrings.START_PACKAGING,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(fontSize: MealTripsFontSizes.size16)),
                    Gap(60.h),
                    const MealTripsRowOfOrderSummaryWidget(),
                    ...(order.items ?? []).map((item) {
                      final plateNumber = (order.items?.indexOf(item) ?? 0) + 1;

                      return Padding(
                        padding: EdgeInsets.only(top: 20.h),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Text(
                                  (isRestaurant
                                          ? MealTripsOtherStrings.PACK
                                          : MealTripsOtherStrings.PLATE) +
                                      plateNumber.toString(),
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall
                                      ?.copyWith(
                                          fontSize: MealTripsFontSizes.size16),
                                ),
                                const Spacer(),
                                Icon(
                                  Icons.keyboard_arrow_right_sharp,
                                  color: MealTripsColors.lightBlack,
                                )
                              ],
                            ),
                            Divider(
                                color: MealTripsColors.lightBlack,
                                thickness: 0.2),
                            Gap(15.h),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Row(
                                children: [
                                  Text(
                                    item.itemsCount.toString() +
                                        MealTripsOtherStrings.X,
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                  Gap(5.h),
                                  Text(
                                    item.product?.name.toString() ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelLarge
                                        ?.copyWith(
                                          fontSize: MealTripsFontSizes.size14,
                                        ),
                                  ),
                                  const Spacer(),
                                  MealTripsCustomContainer(
                                      padding:
                                          const EdgeInsets.fromLTRB(6, 3, 6, 3),
                                      radius: 25,
                                      color: MealTripsColors.brandrange
                                          .withOpacity(0.1),
                                      child: Row(
                                        children: [
                                          const MealTripsImageLoaderWidget(
                                            imagePath: MealTripsImageStrings
                                                .NAIRA_ICON_ORANGE,
                                            height: 12,
                                          ),
                                          Text(
                                            item.total.toString().formatPrice(),
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                    color: MealTripsColors
                                                        .brandrange,
                                                    fontSize: MealTripsFontSizes
                                                        .size14),
                                          ),
                                        ],
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                    Gap(30.h),
                    Row(
                      children: [
                        const MealTripsImageLoaderWidget(
                            imagePath: MealTripsImageStrings.BLACK_NAIRA_ICON,
                            height: 20),
                        Text((order.total.toString()).formatPrice(),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                    fontSize: MealTripsFontSizes.size24)),
                      ],
                    ),
                    Gap(15.h),
                    MealTripsRowOfNameOfCustomer(
                      customerName: MealTripsOtherStrings.ORDER_BY +
                          order.user!.firstname!,
                    )
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                MealTripsElevatedButtonWidget(
                  showLoading: isLoading,
                  onPressed: () async {
                    final response = await ref
                        .read(orderDetailProvider.notifier)
                        .requestDispatcher(orderUid: order.id ?? '');

                    if (context.mounted && response.isSuccessful!) {
                      context.goNamed(MealTripsRoutes.HOME);
                      ref.read(homeDetailsProvider.notifier).fetchAllOrders();
                    } else {
                      showSuccessOrFailureNotification(response: response);
                    }
                  },
                  buttonTitle:
                      MealTripsOtherStrings.PROCEED_2_REQUEST_DISPATCHER,
                ),
                const Gap(5),
                MealTripsOutlinedButtonWidget(
                  onPressed: () async {
                    final rejectionReason =
                        await showReasonForRejection(context);
                    if (rejectionReason != null) {
                      final response = await ref
                          .read(homeDetailsProvider.notifier)
                          .rejectAnOrder(
                              orderUid: order.id.toString(),
                              reason: rejectionReason);
                      if (!response.isSuccessful!) {
                        showSuccessOrFailureNotification(response: response);
                      } else {
                        final orders = ref
                            .read(homeDetailsProvider.notifier)
                            .getListOfOrders;
                        orders?.removeWhere((order) => order.id == order.id);
                        ref.read(homeDetailsProvider.notifier).setOrders =
                            orders;
                        if (context.mounted) {
                          context.goNamed(MealTripsRoutes.HOME);
                        }
                      }
                    }
                  },
                  buttonTitle: MealTripsOtherStrings.REJECT_ORDER,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
