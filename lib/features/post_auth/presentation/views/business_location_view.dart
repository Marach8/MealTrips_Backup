
import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessLocationScreen extends HookConsumerWidget {
  const MealTripsBusinessLocationScreen({super.key});

  @override
  Widget build(context, ref) {
    //This will be removed when we have more than one country
    WidgetsBinding.instance.addPostFrameCallback(
      (_){
        Future.delayed(const Duration(milliseconds: 300)).then(
          (_){
            if(context.mounted){
              MealTripsHelperFunctions.executeOnlyOnce(
                context: context,
                function: () async{
                  final response = await ref.read(businesDetailsProvider.notifier).getStates();
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                  else{
                    final response2 = await ref.read(businesDetailsProvider.notifier).fetchLGAs(id: 7);
                    if(!response.isSuccessful!){
                      showSuccessOrFailureNotification(response: response2);
                    }
                  }
                }
              );
            }
          }
        );
      }
    );

    final addressController = useTextEditingController();

    final isLoading = ref.watch(businesDetailsProvider) is AsyncLoading;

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
                    MealTripsBanksAndLocationDropDown(
                      populatingData: countryData,
                      providerIdentity: MealTripsOtherStrings.SELECT_COUNTRY,
                      child: const MealtripsBanksAndLocationSelectionFieldWidget(),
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
                              MealTripsBanksAndLocationDropDown(
                                populatingData: statesData,
                                providerIdentity: MealTripsOtherStrings.SELECT_STATE,
                                child: const MealtripsBanksAndLocationSelectionFieldWidget(),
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
                              MealTripsBanksAndLocationDropDown(
                                populatingData: lGAsData,
                                providerIdentity: MealTripsOtherStrings.SELECT_LGA,
                                child: const MealtripsBanksAndLocationSelectionFieldWidget(),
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
                MealTripsHelperFunctions.setAProvider(
                  context: context, value: addressController.text.trim(),
                  provider: globalStringProvider(MealTripsOtherStrings.STREET_ADDRESS),
                );

                final selectedCountry = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_COUNTRY));
                final selectedState = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_STATE));
                final selectedLGA = ref.read(globalStringProvider(MealTripsOtherStrings.SELECT_LGA));
                final constraintsMet = selectedCountry != MealTripsOtherStrings.EMPTY_STRING &&
                  selectedState != MealTripsOtherStrings.EMPTY_STRING && 
                  selectedLGA != MealTripsOtherStrings.EMPTY_STRING;
            
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  if(constraintsMet){
                    final response = await ref.read(businesDetailsProvider.notifier).completeVendorProfile(stage: 1);
                    if(context.mounted && response.isSuccessful!){
                      context.pushNamed(MealTripsRoutes.BIZ_HOURS);
                    }
                    else{
                      showSuccessOrFailureNotification(response: response);
                    }
                  }
                  else{
                    showSuccessOrFailureNotification(
                      response: GenericResponseModel(
                        isSuccessful: false,
                        responseMessage: MealTripsOtherStrings.FILL_REQUIRED_INFO
                      )
                    );
                  }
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
