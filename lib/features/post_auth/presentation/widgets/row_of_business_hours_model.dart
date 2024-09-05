import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsRowOfBusinessHoursModel extends StatelessWidget {
  final TextEditingController opensController,
  closesController;
  final String headerText;
  const MealTripsRowOfBusinessHoursModel({
    super.key,
    required this.opensController,
    required this.closesController,
    required this.headerText
  });

  @override
  Widget build(BuildContext context) {
    final validator = Validator();

    Future.delayed(const Duration(seconds: 1)).then(
      (_) {
        if(context.mounted){
          opensController.addListener(
            () => MealTripsHelperFunctions.watchInputsOnClosingOrOpeningHoursFields(
              controllerText: opensController.text,
              singleField: MealTripsOtherStrings.OPENS,
              commonIdentityOfFields: headerText,
              context: context
            )
          );

          closesController.addListener(
            () => MealTripsHelperFunctions.watchInputsOnClosingOrOpeningHoursFields(
              controllerText: closesController.text,
              singleField: MealTripsOtherStrings.CLOSES,
              commonIdentityOfFields: headerText,
              context: context
            )
          );
        }
      }
    );

    return Row(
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
    );
  }
}