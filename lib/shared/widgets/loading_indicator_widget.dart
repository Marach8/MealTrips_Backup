import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsLoadingIndicatorWidget extends StatelessWidget{
final Color? color;
  final double? strokeWidth, size;
  const MealTripsLoadingIndicatorWidget({
    super.key, this.color,
    this.size, this.strokeWidth
  });

  @override
  Widget build(context) {
    return MealTripsCustomContainer(
      height: size ?? 25.w, width: size ?? 25.w,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth ?? 2,
        strokeCap: StrokeCap.round,
        backgroundColor: MealTripsColors.transparent,
        color: color ?? MealTripsColors.white,
      )
    );
  }
}