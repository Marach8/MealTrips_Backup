import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsCustomSwitchWidget extends ConsumerWidget {
  final bool value;
  final void Function(bool) onChanged;
  const MealTripsCustomSwitchWidget({
    super.key,
    required this.value,
    required this.onChanged
  });

  @override
  Widget build(context, ref) {
    return SizedBox(
      height: 31.h,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Switch.adaptive(
          value: value,
          onChanged: (value) => onChanged(value),
          activeColor: MealTripsColors.white,
          activeTrackColor: MealTripsColors.greenColor,
          inactiveThumbColor: MealTripsColors.white,
          inactiveTrackColor: MealTripsColors.radioBttnColor,
          trackOutlineColor: WidgetStatePropertyAll(MealTripsColors.transparent),
        ),
      ),
    );
  }
}