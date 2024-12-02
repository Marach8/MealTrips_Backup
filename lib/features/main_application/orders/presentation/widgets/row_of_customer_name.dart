import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsRowOfNameOfCustomer extends StatelessWidget {
  const MealTripsRowOfNameOfCustomer({
    super.key,
    required this.customerName
  });

  final String customerName;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const MealTripsCustomContainer(
          height: 24, width: 24,
          boxShape: BoxShape.circle,
          child: MealTripsImageLoaderWidget(
            imagePath: MealTripsImageStrings.ONBOARDING_IMG_B,
          ),
        ),
        Gap(5.h),
        Text(
          customerName,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: MealTripsFontWeights.bold
          ),
        )
      ],
    );
  }
}