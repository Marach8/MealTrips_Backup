import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessNameScreen extends HookConsumerWidget {
  const MealTripsBusinessNameScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bizNameController = useTextEditingController();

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
                      MealTripsOtherStrings.UR_BIZ_NAME,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),

                    Gap(10.h),

                    Text(
                      MealTripsOtherStrings.WILL_BE_SEEN_BY_CUSTOMERS,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),                    
              
                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BIZ_NAME),
                    MealTripsTextFieldWidget(
                      controller: bizNameController,
                      hintText: MealTripsOtherStrings.SAMPLE_BIZ_NAME,
                      validator: (text) => validator.validateField(textString: text,),
                    ),
                    Gap(5.h),

                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        MealTripsOtherStrings.MAX_40_CHAR,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          fontWeight: MealTripsFontWeights.regular
                        ),
                      ),
                    ), 

                    Gap(40.h),
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.BIZ_TYPE),

                    Gap(15.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final groupValue = ref.watch(globalIntProvider(MealTripsOtherStrings.BIZ_TYPE));
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: listOfBizTypes.asMap().entries.map(
                            (bizType){
                              final isSelected = bizType.key == groupValue;
                              return GestureDetector(
                                onTap: () => ref.read(
                                  globalIntProvider(MealTripsOtherStrings.BIZ_TYPE).notifier
                                ).state = bizType.key,
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    MealTripsCircleAvatar(
                                      diameter: 16,
                                      color: isSelected ? MealTripsColors.vendorSideBgColor
                                        : MealTripsColors.radioBttnColor
                                    ),
                                    const Gap(5),
                                    Text(
                                      bizType.value,
                                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: MealTripsColors.brandBlack,
                                      ),
                                    )
                                  ],
                                ),
                              );
                            }
                          ).toList()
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
            context.pushNamed(MealTripsRouteStrings.BIZ_LOCATION);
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