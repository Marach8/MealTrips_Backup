import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBackArrowWidget extends StatelessWidget {
  final Color? color;
  const MealTripsBackArrowWidget({
    super.key,
    this.color
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () {
          context.pop();
          MealTripsHelperFunctions.resetProviders(context);
        },
        child: Icon(Icons.keyboard_backspace_sharp, color: color),
      ),
    );
  }
}