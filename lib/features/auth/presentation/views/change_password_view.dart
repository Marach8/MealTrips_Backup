import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsChangePasswordScreen extends HookWidget {
  const MealTripsChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final confirmPswrdController = useTextEditingController();
    final passwrdController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.CHANGE_PSWRD,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PASSWORD),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.PASSWORD)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: passwrdController,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.PASSWORD)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.PASSWORD).notifier).state = !currentState;
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MealTripsAnimatedCrossFadeWidget(
                            condition: hidePassword,
                            secondChild: Icon(
                              Icons.visibility_off, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                            firstChild: const Icon(Icons.visibility, size: 18,),
                          ),
                        ),
                      ),
                    );
                  }
                ),

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.CONFIRM_PSWRD),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CONFIRM_PSWRD)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: confirmPswrdController ,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.SAMPLE_PSWRD,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.CONFIRM_PSWRD)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.CONFIRM_PSWRD).notifier).state = !currentState;
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: MealTripsAnimatedCrossFadeWidget(
                            condition: hidePassword,
                            secondChild: Icon(
                              Icons.visibility_off, size: 18,
                              color: MealTripsColors.lightBlack
                            ),
                            firstChild: const Icon(Icons.visibility, size: 18,),
                          ),
                        ),
                      ),
                    );
                  }
                ),
              ],
            ),
          ),
        ),
        
        bottomSheet: MealTripsElevatedButtonWidget(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          onPressed: (){
            context.pushNamed(MealTripsRouteStrings.RESET_PSWRD_SUCCESS);
          },
          buttonTitle: MealTripsOtherStrings.RESET_PSWRD,
        ),
      ),
    );
  }
}