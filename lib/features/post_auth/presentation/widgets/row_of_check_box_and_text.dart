import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfCheckBoxAndText extends StatelessWidget {
  final String text;
  const MealTripsRowOfCheckBoxAndText({
    super.key,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Consumer(
          builder: (_, ref, __) {
            final isTapped = ref.watch(globalBooleanProvider(text)) ?? false;
            return GestureDetector(
              onTap: () => MealTripsHelperFunctions.toggleABooleanProvider(
                context: context,
                provider: globalBooleanProvider(text)
              ),
              child: MealTripsCustomContainer(
                width: 18, height: 18,
                radius: 3,
                color: isTapped ? MealTripsColors.vendorSideBgColor : MealTripsColors.white,
                border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Icon(Icons.check, color: MealTripsColors.white,)
                ),
              ),
            );
          }
        ),
        const Gap(5),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall,
        )
      ],
    );
  }
}