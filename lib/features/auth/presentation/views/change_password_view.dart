import 'package:mealtrips_vendor_v2/main_export.dart';

class MealTripsChangePasswordScreen extends HookWidget {
  const MealTripsChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context,) {
    final confirmPswrdController = useTextEditingController();
    final passwrdController = useTextEditingController();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsAppBarWithBackArrowAndTextOnly(
          text: MealTripsOtherStrings.changePswrd,
        ),
        
        body: Padding(
          padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.password),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.password)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: passwrdController,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.samplePassword,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.password)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.password).notifier).state = !currentState;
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

                const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.confirmPswrd),
                Consumer(
                  builder: (_, ref, __) {
                    final hidePassword = ref.watch(globalBooleanProvider(MealTripsOtherStrings.confirmPswrd)) ?? true;
                    return MealTripsTextFieldWidget(
                      controller: confirmPswrdController ,
                      obscureText: hidePassword,
                      hintText: MealTripsOtherStrings.samplePassword,
                      suffixIcon: GestureDetector(
                        onTap: (){
                          final currentState = ref.watch(globalBooleanProvider(MealTripsOtherStrings.confirmPswrd)) ?? false;
                          ref.read(globalBooleanProvider(MealTripsOtherStrings.confirmPswrd).notifier).state = !currentState;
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
            context.pushNamed(MealTripsRouteStrings.resetPswrdSuccess);
          },
          buttonTitle: MealTripsOtherStrings.resetPassword,
        ),
      ),
    );
  }
}