import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfBusinessHoursModel extends ConsumerWidget {
  final String dayOfWeek;
  const MealTripsRowOfBusinessHoursModel({
    super.key,
    required this.dayOfWeek
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final shouldShow = ref.watch(globalBooleanProvider(dayOfWeek)) ?? false;

    //With these identities, we could get a pair of opening and closing hours for
    //each day.
    final openingHourIdentity = dayOfWeek + MealTripsOtherStrings.OPENS;
    final closingHourIdentity = dayOfWeek + MealTripsOtherStrings.CLOSES;

    return MealTripsAnimatedCrossFadeWidget(
      condition: shouldShow,
      secondChild: const SizedBox.shrink(),
      firstChild: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Gap(5),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.OPENS),
                MealTripsBusinessHoursDropDown(
                  providerIdentity: openingHourIdentity,
                  child: const MealtripsBusinessHoursSelectionFieldWidget()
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
                const Gap(5),
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CLOSES),
                MealTripsBusinessHoursDropDown(
                  providerIdentity: closingHourIdentity,
                  child: const MealtripsBusinessHoursSelectionFieldWidget()
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}