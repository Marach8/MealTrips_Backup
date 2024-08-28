import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTextFieldHeaderText extends StatelessWidget {
  final String text;
  const MealTripsTextFieldHeaderText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: MealTripsColors.brandBlack,
      ),
    );
  }
}