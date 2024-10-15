
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessLocationScreen extends HookConsumerWidget {
  const MealTripsBusinessLocationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    //This will be removed when we have more than one country
    WidgetsBinding.instance.addPostFrameCallback(
      (_){
        Future.delayed(const Duration(milliseconds: 500)).then(
          (_){
            if(context.mounted){
              MealTripsHelperFunctions.executeOnlyOnce(
                context: context,
                function: () async{
                  final response = await ref.read(businesDetailsProvider.notifier).getStates();
                  if(context.mounted && !response.isSuccessful!){
                    await showSuccessOrFailureNotification(context: context, response: response);
                  }
                }
              );
            }
          }
        );
      }
    );

    final addressController = useTextEditingController();

    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    final countryData = ref.read(businesDetailsProvider.notifier).getCountriesData ?? [];

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          appBar: const MealTripsBusinessDetailsAppbar(),
          
          body: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 40),
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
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
                    const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.COUNTRY,),
                    MealtripsSelectionFieldWidget(
                      dropDownPopulatingData: countryData,
                      providerIdentity: MealTripsOtherStrings.SELECT_COUNTRY,
                    ),
                    
                    Gap(40.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final showStateField = ref.watch(globalBooleanProvider(MealTripsOtherStrings.STATE)) ?? false;
                        final statesData = ref.read(businesDetailsProvider.notifier).getStatesData ?? [];
                        return MealTripsAnimatedCrossFadeWidget(
                          condition: showStateField,
                          secondChild: const SizedBox.shrink(),
                          firstChild: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STATE),
                              MealtripsSelectionFieldWidget(
                                dropDownPopulatingData: statesData,
                                providerIdentity: MealTripsOtherStrings.SELECT_STATE,
                              ),
                            ],
                          ),
                        );
                      }
                    ),
          
                    Gap(40.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final showLGAField = ref.watch(globalBooleanProvider(MealTripsOtherStrings.LGA));
                        final lGAsData = ref.read(businesDetailsProvider.notifier).getLocalGovtsData ?? [];
                        
                        return MealTripsAnimatedCrossFadeWidget(
                          condition: showLGAField ?? false,
                          secondChild: const SizedBox.shrink(),
                          firstChild: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.LGA),
                              MealtripsSelectionFieldWidget(
                                dropDownPopulatingData: lGAsData,
                                providerIdentity: MealTripsOtherStrings.SELECT_LGA,
                              ),
                            ],
                          ),
                        );
                      }
                    ),

                    Gap(40.h),
                    Consumer(
                      builder: (_, ref, __) {
                        final selectedLGA = ref.watch(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA));
                        final showStreetAddress = selectedLGA != null;

                        return MealTripsAnimatedCrossFadeWidget(
                          condition: showStreetAddress,
                          secondChild: const SizedBox.shrink(),
                          firstChild: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.STREET_ADDRESS),
                              MealTripsTextFieldWidget(
                                controller: addressController,
                                hintText: MealTripsOtherStrings.SAMPLE_ADDRESS,
                                validator: (text) => validator.validateField(textString: text),
                              ),
                            ],
                          ),
                        );
                      }
                    ),
                    Gap(100.h),
                  ],
                ),
              ),
            ),
          ),
        
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: () async{              
                final selectedCountry = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_COUNTRY));
                final selectedState = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_STATE));
                final selectedLGA = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_LGA));
            
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  ref.read(businesDetailsProvider.notifier).goToBusinesHoursScreen(
                    context: context,
                    selectedCountry: selectedCountry,
                    selectedState: selectedState,
                    selectedLGA: selectedLGA,
                    address: addressController.text.trim()
                  );
                }
                else{
                  await showSuccessOrFailureNotification(
                    context: context,
                    response: GenericResponseModel(
                      isSuccessful: false,
                      responseMessage: MealTripsOtherStrings.FILL_REQUIRED_INFO
                    )
                  );
                }
              },
              buttonTitle: MealTripsOtherStrings.CONTINUE,
            ),
          ),
        ),
      ),
    );
  }
}
