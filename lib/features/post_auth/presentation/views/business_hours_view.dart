import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessHoursScreen extends HookConsumerWidget {
  const MealTripsBusinessHoursScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allDayOpensController = useTextEditingController();
    final allDayClosesController = useTextEditingController();
    final weekdaysOpensController = useTextEditingController();
    final weekdaysClosesController = useTextEditingController();
    final weekends1OpensController = useTextEditingController();
    final weekends1ClosesController = useTextEditingController();
    final weekends2OpensController = useTextEditingController();
    final weekends2ClosesController = useTextEditingController();

    final loginState = ref.watch(loginProvider);
    final isLoading = loginState is AsyncLoading;

    final formKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: Scaffold(
        appBar: const MealTripsBusinessDetailsAppbar(),
        
        body: MealTripsAbsorbPointerWidget(
          shouldAbsorb: isLoading,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      maxLines: 3,
                      MealTripsOtherStrings.UR_BIZ_HOURS,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    Gap(10.h),

                    Text(
                      MealTripsOtherStrings.OPEN_ND_CLOSE_PERIODS,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
              
                    Gap(40.h),
                    // const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STREET_ADDRESS),
                    // MealTripsTextFieldWidget(
                    //   controller: locationController,
                    //   hintText: MealTripsOtherStrings.SAMPLE_ADDRESS,
                    //   validator: (text) => validator.validateField(textString: text,),
                    // ),

                    const MealTripsBusinessHoursHeaderCheckBox(headerText: MealTripsOtherStrings.ALL_DAY),
                    const Gap(8),
                    MealTripsRowOfBusinessHoursModel(
                      opensController: allDayOpensController,
                      closesController: allDayClosesController,
                      headerText: MealTripsOtherStrings.ALL_DAY
                    ),
                    Gap(30.h),

                    const MealTripsBusinessHoursHeaderCheckBox(headerText: MealTripsOtherStrings.WEEKDAYS),
                    const Gap(8),
                    MealTripsRowOfBusinessHoursModel(
                      opensController: weekdaysOpensController,
                      closesController: weekdaysClosesController,
                      headerText: MealTripsOtherStrings.WEEKDAYS
                    ),
                    Gap(30.h),

                    const MealTripsBusinessHoursHeaderCheckBox(headerText: MealTripsOtherStrings.WEEKEND1),
                    const Gap(8),
                    MealTripsRowOfBusinessHoursModel(
                      opensController: weekends1OpensController,
                      closesController: weekends1ClosesController,
                      headerText: MealTripsOtherStrings.WEEKEND1
                    ),
                    Gap(30.h),

                    const MealTripsBusinessHoursHeaderCheckBox(headerText: MealTripsOtherStrings.WEEKENDS2),
                    const Gap(8),
                    MealTripsRowOfBusinessHoursModel(
                      opensController: weekends2OpensController,
                      closesController: weekends2ClosesController,
                      headerText: MealTripsOtherStrings.WEEKENDS2
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        bottomSheet: MealTripsElevatedButtonWidget(
          showLoading: isLoading,
          onPressed: () async{
            context.pushNamed(MealTripsRouteStrings.ACCT_DETAILS);
            // if(MealTripsHelperFunctions.formIsValidated(formKey)){
            //   await ref.read(loginProvider.notifier).loginUser(
            //     email: bizNameController.text.trim(),
            //     password: passwrdController.text.trim(),
            //     context: context
            //   );
            // }
          },
          buttonTitle: MealTripsOtherStrings.CONTINUE,
        ),
      ),
    );
  }
}
