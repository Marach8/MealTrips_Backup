import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsBusinessNameScreen extends StatefulHookConsumerWidget {
  const MealTripsBusinessNameScreen({super.key});

  @override
  ConsumerState<MealTripsBusinessNameScreen> createState() => _MealTripsBusinessNameScreenState();
}

class _MealTripsBusinessNameScreenState extends ConsumerState<MealTripsBusinessNameScreen> {

  @override 
  void initState(){
    super.initState();
    FlutterNativeSplash.remove();
  }

  @override
  Widget build(context) {
    final bizNameController = useTextEditingController();
    final prepTimeController = useTextEditingController();

    final formKey = GlobalKey<FormState>();
    final validator = Validator();

    final bizDetailsState = ref.watch(businesDetailsProvider);
    final isLoading = bizDetailsState is AsyncLoading;

    return MealTripsAnnotatedRegionWidget(
      child: MealTripsAbsorbPointerWidget(
        shouldAbsorb: isLoading,
        child: Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(15, kToolbarHeight*0.3, 15, 40),
              child: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        MealTripsOtherStrings.BIZ_DETAILS,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: MealTripsColors.brandBlack
                        ),
                      ),
                      Gap(10.h),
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
            
                      Gap(20.h),
                      const MealTripsTextFieldHeaderText(text: MealTripsOtherStrings.PREP_TIME),
                      MealTripsTextFieldWidget(
                        keyBoardType: TextInputType.number,
                        controller: prepTimeController,
                        hintText: MealTripsOtherStrings.AVERAGE_TIME_TAKEN,
                        validator: validator.validatePrepTime,
                      ),
            
                      Gap(30.h),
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
                                  onTap: (){
                                    MealTripsHelperFunctions.setAProvider(
                                      provider: globalIntProvider(MealTripsOtherStrings.BIZ_TYPE),
                                      value: bizType.key, widgetRef: ref
                                    );
            
                                    MealTripsHelperFunctions.setBusinessType(
                                      context: context,
                                      businessType: bizType.value
                                    );
                                  },
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      MealTripsCustomContainer(
                                        boxShape: BoxShape.circle,
                                        height: 15, width: 15,
                                        padding: const EdgeInsets.all(3),
                                        border: Border.all(
                                          color: isSelected ? MealTripsColors.vendorSideBgColor
                                            : MealTripsColors.radioBttnColor,
                                          strokeAlign: 3
                                        ),
                                        color: isSelected ? MealTripsColors.vendorSideBgColor
                                          : MealTripsColors.radioBttnColor,
                                        child: const SizedBox.shrink(),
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
        
          bottomSheet: Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: MealTripsElevatedButtonWidget(
              showLoading: isLoading,
              onPressed: () async{
                if(MealTripsHelperFunctions.formIsValidated(formKey)){
                  MealTripsHelperFunctions.setAProvider(
                    widgetRef: ref,
                    provider: globalStringProvider(MealTripsOtherStrings.BIZ_NAME),
                    value: bizNameController.text.trim()
                  );
                  MealTripsHelperFunctions.setAProvider(
                    widgetRef: ref,
                    provider: globalStringProvider(MealTripsOtherStrings.PREP_TIME),
                    value: prepTimeController.text.trim()
                  );

                  final bizType = await ref.read(robinStorageProvider).get(MealTripsOtherStrings.BIZ_TYPE);
                  if(bizType == null && context.mounted){
                    MealTripsHelperFunctions.setBusinessType(
                      context: context,
                      businessType: MealTripsOtherStrings.RESTAURANT
                    );
                  }

                  final response = await ref.read(businesDetailsProvider.notifier).getCountries();
                  if(!response.isSuccessful!){
                    showSuccessOrFailureNotification(response: response);
                  }
                  else if(context.mounted && response.isSuccessful!){
                    //Trigger auto Benue state selection
                    MealTripsHelperFunctions.setAProvider(
                      provider: globalBooleanProvider(MealTripsOtherStrings.BENUE),
                      value: true, widgetRef: ref
                    );
                    context.pushNamed(MealTripsRoutes.BIZ_LOCATION);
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