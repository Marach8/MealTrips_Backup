import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessHoursHeaderCheckBox extends ConsumerWidget {
  final String headerText;
  const MealTripsBusinessHoursHeaderCheckBox({
    super.key,
    required this.headerText
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opensIdentity = headerText + MealTripsOtherStrings.OPENS;
    final closesIdentity = headerText + MealTripsOtherStrings.CLOSES;

    final opensFieldIsValidated = ref.watch(globalBooleanProvider(opensIdentity)) ?? false;
    final closesFieldIsValidated = ref.watch(globalBooleanProvider(closesIdentity)) ?? false;

    final isChecked = opensFieldIsValidated && closesFieldIsValidated;

    return Row(
      children: [
        MealTripsCustomContainer(
          color: isChecked ? MealTripsColors.vendorSideBgColor : MealTripsColors.transparent,
          height: 18, width: 18,
          radius: 3,
          border: Border.all(width: 0.5, color: MealTripsColors.lightBlack),
          child: isChecked ? const FittedBox(
            fit: BoxFit.scaleDown,
            child: Icon(Icons.check)
          ) : const SizedBox.shrink()
        ),
        const Gap(10),
        MealTripsTextFieldHeaderText(text: headerText),
      ],
    );
  }
}