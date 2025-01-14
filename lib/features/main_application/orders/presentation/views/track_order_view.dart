import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/app_back_button.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/app_loader.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_price_details.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_summary.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_tracker.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/view_models/track_order_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class TrackOrder extends ConsumerStatefulWidget {
  const TrackOrder(this.id, {super.key});
  final String id;

  @override
  ConsumerState<TrackOrder> createState() => _TrackOrderState();
}

class _TrackOrderState extends ConsumerState<TrackOrder> {
  @override
  void initState() {
    super.initState();
    Future(() => ref.read(trackOrderProvider.notifier).getOrder(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.watch(trackOrderProvider);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: Column(
          children: [
            Gap(30.h),
            const AppBackButton(
              label: "Order Details",
            ),
            Gap(30.h),
          ],
        ),
      ),
      body: viewModel.isBusy
          ? const Expanded(
              child: Center(
                child: AppLoader(),
              ),
            )
          : Column(
              children: [
                const OrderPriceDetails(),
                const Gap(15),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const OrderSummary(),
                      const Gap(10),
                      Row(
                        children: [
                          SvgPicture.asset(
                            MealTripsImageStrings.TRUCK,
                          ),
                          const Gap(10),
                          Text(
                            "Delivery Address",
                            style: context.bodyLarge.copyWith(
                              fontSize: 14,
                              color: MealTripsColors.black,
                            ),
                          ),
                        ],
                      ),
                      const Gap(10),
                      Text(
                        viewModel.address,
                        style: context.bodyMedium.copyWith(
                          fontSize: 14,
                          color: MealTripsColors.blackLow,
                        ),
                      ),
                      const Gap(20),
                      OrderTracker(viewModel.orderState)
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
