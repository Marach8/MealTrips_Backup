import 'package:mealtrips_vendor_v2/features/main_application/orders/presentation/widgets/naira_text.dart';
import 'package:mealtrips_vendor_v2/features/main_application/orders/view_models/track_order_viewmodel.dart';
import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class OrderSummary extends ConsumerWidget {
  const OrderSummary({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final order = ref.watch(trackOrderProvider).order;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              MealTripsImageStrings.TAG,
            ),
            const Gap(5),
            Text(
              'Order summary',
              style: context.bodyLarge.copyWith(
                color: MealTripsColors.black,
              ),
            ),
          ],
        ),
        const Gap(10),
        Divider(
          color: MealTripsColors.blackLow,
          height: 1,
        ),
        const Gap(15),
        for (final single in order!.items!)
          Padding(
            padding: const EdgeInsets.only(
              bottom: 20,
            ),
            child: Row(
              children: [
                Text(
                  '${single.itemsCount ?? 1}x',
                  style: context.bodyMedium.copyWith(
                    color: MealTripsColors.black,
                  ),
                ),
                const Gap(5),
                Flexible(
                  fit: FlexFit.tight,
                  child: Text(
                    single.product?.name ?? "",
                    style: context.bodyLarge.copyWith(
                      fontSize: 14,
                      color: MealTripsColors.black,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: MealTripsColors.lightOrange.withOpacity(.2),
                    borderRadius: BorderRadius.circular(40),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  child: Row(
                    children: [
                      NairaText(
                        single.product?.price.toString().formatPrice() ?? '',
                        style: context.bodyMedium.copyWith(
                          color: MealTripsColors.lightOrange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
            
          ),
      ],
    );
  }
}
