import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessHoursHeaderCheckBox extends ConsumerWidget {
  final String headerText;
  final int? index;
  final bool mustNotHide;
  const MealTripsBusinessHoursHeaderCheckBox({
    super.key,
    required this.headerText,
    required this.index,
    this.mustNotHide = false
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(globalIntProvider(MealTripsOtherStrings.UR_BIZ_HOURS));
    final shouldExpand = ref.watch(globalBooleanProvider(MealTripsOtherStrings.UR_BIZ_HOURS)) ?? false;
    final isChecked = selectedIndex == index;

    return MealTripsAnimatedCrossFadeWidget(
      condition: mustNotHide || shouldExpand,
      secondChild: const SizedBox.shrink(),
      firstChild: Row(
        children: [
          GestureDetector(
            onTap: () => MealTripsHelperFunctions.setAProvider(
              value: index,
              context: context,
              provider: globalIntProvider(MealTripsOtherStrings.UR_BIZ_HOURS)
            ),
            child: MealTripsCustomContainer(
              color: isChecked ? MealTripsColors.vendorSideBgColor : MealTripsColors.transparent,
              height: 18, width: 18, radius: 3,
              border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
              child: isChecked ? FittedBox(
                fit: BoxFit.scaleDown,
                child: Icon(
                  Icons.check,
                  color: isChecked ? MealTripsColors.white : null,
                )
              ) : const SizedBox.shrink()
            ),
          ),
          const Gap(10),
          MealTripsTextFieldHeaderText(text: headerText),
        ],
      ),
    );
  }
}