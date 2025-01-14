import 'package:mealtrips_vendor_v2/features/main_application/orders/view_models/track_order_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class OrderPriceDetails extends ConsumerWidget {
  const OrderPriceDetails({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.watch(trackOrderProvider);
    final vendor =
        ref.watch(homeDetailsProvider.notifier).getVendorProfile?.data;
        
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 30,
        horizontal: 18,
      ),
      color: MealTripsColors.FAFAFA,
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'PURCHASE COST',
                style: context.bodyMedium.copyWith(
                  color: MealTripsColors.blackLow,
                ),
              ),
              Text(
                "Order ID: ${viewModel.id}",
                style: context.bodyMedium.copyWith(
                  color: MealTripsColors.blackLow,
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              const MealTripsImageLoaderWidget(
                imagePath: MealTripsImageStrings.BLACK_NAIRA_ICON,
                height: 18,
              ),
              Text(
                viewModel.amount,
                style: context.titleMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Gap(8),
              Container(
                decoration: BoxDecoration(
                  color: (viewModel.completed
                          ? MealTripsColors.brandGreen
                          : viewModel.cancelled
                              ? MealTripsColors.redColor
                              : MealTripsColors.lightOrange)
                      .withOpacity(.2),
                  borderRadius: BorderRadius.circular(40),
                ),
                padding: const EdgeInsets.symmetric(
                  vertical: 4,
                  horizontal: 8,
                ),
                child: Text(
                  viewModel.status.capitalize,
                  style: context.bodyMedium.copyWith(
                    fontSize: 12,
                    color: viewModel.completed
                        ? MealTripsColors.brandGreen
                        : viewModel.cancelled
                            ? MealTripsColors.redColor
                            : MealTripsColors.lightOrange,
                  ),
                ),
              )
            ],
          ),
          const Gap(12),
          Row(
            children: [
              ClipOval(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: MealTripsImageLoaderWidget(
                    imagePath: vendor?.photo ?? '',
                    boxFit: BoxFit.cover,
                  ),
                ),
              ),
              const Gap(10),
              Text(
                vendor?.profile?.businessName ?? '',
                style: context.bodyMedium.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
