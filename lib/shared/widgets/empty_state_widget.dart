import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEmptyStateWidget extends StatelessWidget {
  final String subtitle;
  final String? title, imagePath;
  final double? height, width;
  final VoidCallback? onTap;

  const MealTripsEmptyStateWidget({
    super.key,
    required this.subtitle,
    this.onTap,
    this.title, 
    this.imagePath,
    this.height,
    this.width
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
              MealTripsImageLoaderWidget(
                imagePath: imagePath ?? MealTripsImageStrings.EMPTY_STATE_ICON,
                height: height, width: width,
                boxFit: BoxFit.scaleDown,
              ),
              Gap(20.h),
              Text(
                title ?? MealTripsOtherStrings.NOTHING_HERE,
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontSize: MealTripsFontSizes.size24,
                  color: MealTripsColors.brandBlack
                )
              ),
              Gap(15.h),
              Text(
                subtitle, maxLines: 5, textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: MealTripsColors.brandBlack
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}