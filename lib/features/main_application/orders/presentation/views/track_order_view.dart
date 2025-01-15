import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/app_back_button.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/app_loader.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_price_details.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_summary.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/order_tracker.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/view_models/track_order_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';
import 'package:url_launcher/url_launcher.dart';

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
          ? const Center(
              child: AppLoader(),
            )
          : SingleChildScrollView(
              child: Column(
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
                  const Gap(20),
                  Container(
                    color: MealTripsColors.mealtripsF7F7F7,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    child: Row(
                      children: [
                        ClipOval(
                          child: SvgPicture.asset(
                            MealTripsImageStrings.BIKE,
                            width: 58,
                            height: 58,
                          ),
                        ),
                        const Gap(12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              viewModel.riderName,
                              style: context.bodyMedium.copyWith(
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              'Fele Delivery',
                              style: context.bodyMedium.copyWith(
                                fontSize: 14,
                                color: MealTripsColors.blackLow,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: () {
                            if (viewModel.riderNumber != null) {
                              launchUrl(
                                  Uri.parse("tel: ${viewModel.riderNumber}"));
                            }
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: viewModel.riderNumber == null
                                ? MealTripsColors.blackLow
                                : MealTripsColors.brandPurple,
                            child: Icon(
                              Icons.call,
                              color: MealTripsColors.white,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  const Gap(50),
                ],
              ),
            ),
    );
  }
}
