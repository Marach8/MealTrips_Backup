import 'package:mealtrips_vendor_v2/global_export.dart';


class MealTripsRequestDispatcherWidget extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback buttonOnpressed;
  final String headerText;
  const MealTripsRequestDispatcherWidget({
    super.key,
    required this.controller,
    required this.buttonOnpressed,
    required this.headerText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Align(
          alignment: Alignment.center,
          child: MealTripsCustomContainer(
            color: MealTripsColors.uploadProductBgColor,
            radius: 10, width: 60.w, height: 6.h,
            child: const SizedBox.shrink(),
          ),
        ),
        Gap(40.h),
        Text(
          MealTripsOtherStrings.REQUEST_DISPATCHER.toUpperCase(),
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: MealTripsColors.lightBlack
          )
        ),
        Gap(25.h),
        MealTripsTextFieldHeaderText(text: headerText),
        MealTripsTextFieldWidget(
          controller: controller,
          hintText: MealTripsOtherStrings.SAMPLE_LOCATION,
        ),
        Gap(15.h),
    
        Align(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Iconsax.location, size: 15, color: MealTripsColors.lightBlack),
              Text(
                MealTripsOtherStrings.CHOOSE_LOCATION_IN_MAP,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: MealTripsColors.lightBlack
                )
              )
            ],
          ),
        ),
        Gap(50.h),
        MealTripsElevatedButtonWidget(
          onPressed: buttonOnpressed,
          buttonTitle: MealTripsOtherStrings.CONTINUE,
        )
      ],
    );
  }
}