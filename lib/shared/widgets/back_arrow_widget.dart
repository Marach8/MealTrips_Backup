import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBackArrowWidget extends StatelessWidget {
  final Color? color;
  final VoidCallback? additionalTask;
  const MealTripsBackArrowWidget({
    super.key,
    this.color,
    this.additionalTask
  });

  @override
  Widget build(context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: GestureDetector(
        onTap: () {
          MealTripsHelperFunctions.hideAnyMountedMaterialBanner(context);
          additionalTask != null ? additionalTask!() : {};
          context.pop();
        },
        child: Icon(Icons.keyboard_backspace_sharp, color: color),
      ),
    );
  }
}