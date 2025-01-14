import 'package:mealtrips_vendor_v2/global_export.dart';
import 'package:mealtrips_vendor_v2/shared/utils/theme/widget_themes/text_theme.dart';

class AppBackButton extends StatelessWidget {
  final String label;
  final bool center;
  final bool light;

  const AppBackButton({
    super.key,
    required this.label,
    this.center = false,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.pop(),
      child: Row(
        mainAxisAlignment:
            center ? MainAxisAlignment.spaceBetween : MainAxisAlignment.start,
        children: [
          SvgPicture.asset(
            MealTripsImageStrings.ARROW,
            colorFilter: ColorFilter.mode(
              MealTripsColors.black,
              BlendMode.srcIn,
            ),
          ),
          const Gap(10),
          Expanded(
            child: Text(
              label,
              style: context.bodyLarge.copyWith(
                color: MealTripsColors.black,
                fontWeight: FontWeight.w500,
                fontSize: 14,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (center) const Gap(25),
        ],
      ),
    );
  }
}
