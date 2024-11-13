import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEmptyStateWidget extends StatelessWidget {
  final String subtitle;
  final String? title;
  final VoidCallback? onTap;

  const MealTripsEmptyStateWidget({
    super.key,
    required this.subtitle,
    this.onTap,
    this.title
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: GestureDetector(
          onTap: onTap,
          child: Column(
            children: [
              const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.EMPTY_STATE_ICON),
              Text(
                title ?? MealTripsOtherStrings.NOTHING_HERE,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: MealTripsFontSizes.size24
                )
              ),
              Gap(15.h),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall
              )
            ],
          ),
        ),
      ),
    );
  }
}