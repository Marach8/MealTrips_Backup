import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfBusinessHoursModel extends ConsumerWidget {
  final TextEditingController opensController,
  closesController;
  final String headerText;
  final int index;
  const MealTripsRowOfBusinessHoursModel({
    super.key,
    required this.opensController,
    required this.closesController,
    required this.headerText,
    required this.index
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(globalIntProvider(MealTripsOtherStrings.UR_BIZ_HOURS));
    final shouldExpand = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_HOURS)) ?? false;
    final showFields = selectedIndex == index && (shouldExpand || index == 1);

    final validator = Validator();

    return MealTripsAnimatedCrossFadeWidget(
      condition: showFields,
      secondChild: const SizedBox.shrink(),
      firstChild: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.OPENS),
                MealTripsTextFieldWidget(
                  validator: (value) => validator.validateField(textString: value),
                  controller: opensController,
                  hintText: '09:00 AM'
                ),
              ],
            ),
          ),
          Gap(20.w),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CLOSES),
                MealTripsTextFieldWidget(
                  controller: closesController,
                  validator: (value) => validator.validateField(textString: value),
                  hintText: '10:00 PM'
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}