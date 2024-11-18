import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsTextFieldVisibilityWidget extends ConsumerWidget {
  const MealTripsTextFieldVisibilityWidget({
    super.key,
    required this.suffixIdentity,
  });

  final String suffixIdentity;

  //This is a custom suffix icon for textFields for obscuring user inputs.
  //All it needs is a string to identify the provider it is interacting with
  //which also dictates which textfield it is working in.

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final obscureText = ref.watch(globalBooleanProvider(suffixIdentity));
    return GestureDetector(
      onTap: (){
        MealTripsHelperFunctions.toggleABooleanProvider(
          context: context,
          provider: globalBooleanProvider(suffixIdentity)
        );
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: MealTripsAnimatedCrossFadeWidget(
          condition: obscureText ?? true,
          secondChild: Icon(
            Icons.visibility_off, size: 18,
            color: MealTripsColors.veryLightWhite
          ),
          firstChild: Icon(
            Icons.visibility, size: 18,
            color: MealTripsColors.veryLightWhite
          ),
        ),
      ),
    );
  }
}