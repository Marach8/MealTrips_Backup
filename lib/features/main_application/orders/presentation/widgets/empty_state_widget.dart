import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEmptyOrderStateWidget extends StatelessWidget {
  final String subtitle;

  const MealTripsEmptyOrderStateWidget({
    super.key,
    required this.subtitle
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: GestureDetector(
          onTap: (){
            final ref = MealTripsHelperFunctions.getRef(context);
            ref.read(homeDetailsProvider.notifier).getAllOrders();
          },
          child: Column(
            children: [
              const MealTripsImageLoaderWidget(imagePath: MealTripsImageStrings.EMPTY_STATE_ICON),
              Text(
                MealTripsOtherStrings.NOTHING_HERE,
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