
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessLocationScreen extends HookConsumerWidget {
  const MealTripsBusinessLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locationController = useTextEditingController();
    final stateController = useTextEditingController();
    final lgaController = useTextEditingController();

    final loginState = ref.watch(loginProvider);
    final isLoading = loginState is AsyncLoading;

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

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
                      MealTripsOtherStrings.UR_BIZ_LOCATION,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    Gap(10.h),

                    Text(
                      MealTripsOtherStrings.TELL_CUSTOMERS_UR_LOCATION,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),                    
              
                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STREET_ADDRESS),
                    MealTripsTextFieldWidget(
                      controller: locationController,
                      hintText: MealTripsOtherStrings.SAMPLE_ADDRESS,
                      validator: (text) => validator.validateField(textString: text,),
                    ),

                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: 'State'),
                    MealTripsTextFieldWidget(
                      controller: stateController,
                      hintText: 'Benue',
                      validator: (text) => validator.validateField(textString: text,),
                    ),

                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: 'LGA'),
                    Consumer(
                      builder: (_, ref, __) {
                        final selectedType = ref.watch(globalStringProvider(MealTripsOtherStrings.SELECT_TYPE));
                        return MealTripsCustomContainer(
                          padding: const EdgeInsets.only(left: 10),
                          height: 43,
                          width: double.infinity,
                          radius: 6.r,
                          color: MealTripsColors.dimWhite.withOpacity(0.3),
                          border: Border.all(
                            color: MealTripsColors.lightBlack,
                            width: 0.2
                          ),
                          child: Row(
                            children: [
                              Text(
                                selectedType,
                                style: Theme.of(context).textTheme.bodyMedium
                              ),
                              const Spacer(),
                              const MealTripsTypeSelectionDropDown()
                            ],
                          ),
                        );
                      }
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
            context.pushNamed(MealTripsRouteStrings.BIZ_HOURS);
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