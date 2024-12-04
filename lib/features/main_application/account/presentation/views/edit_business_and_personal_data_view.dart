import 'package:mealtrips_vendor_v2/global_export.dart';

class MealTripsEditProfileAndBusinessScreen extends HookConsumerWidget {
  const MealTripsEditProfileAndBusinessScreen({super.key});

  @override
  Widget build(context, ref) {
    final isLoading1 = ref.watch(accountProvider) is AsyncLoading;
    final isLoading2 = ref.watch(businesDetailsProvider) is AsyncLoading;
    final isLoading = isLoading1 || isLoading2;

    final prsnlDetailsKey = GlobalKey<FormState>();
    final bizDetailsKey = GlobalKey<FormState>();

    return MealTripsAnnotatedRegionWidget(
      child: DefaultTabController(
        length: 2,
        child: MealTripsAbsorbPointerWidget(
          shouldAbsorb: isLoading,
          child: Scaffold(
            appBar: const MealTripsAppBarWithBackArrow(titleText: MealTripsOtherStrings.EDIT_PROFILE),
                
            body: Center(
              child: Consumer(
                builder: (_, ref, __) {
                  int index = 0;
                  const homeUpdate = MealTripsOtherStrings.HOME + MealTripsOtherStrings.UPDATE_PROFILE;
                  final isLoading = ref.watch(globalBooleanProvider(homeUpdate)) ?? false;
                  final allParametersPresent = [
                    ref.read(businesDetailsProvider.notifier).getBanksData,
                    ref.read(businesDetailsProvider.notifier).getStatesData,
                    ref.read(businesDetailsProvider.notifier).getLocalGovtsData,
                    ref.read(homeDetailsProvider.notifier).getVendorProfile,
                    ref.read(menuProvider.notifier).getTodayAvailability
                  ].every((item) => item != null);
              
                  if(isLoading){index = 1;}
                  else if(!allParametersPresent){index = 2;}

                  Future.delayed(
                    const Duration(milliseconds: 1000),
                    (){
                      if(allParametersPresent && index != 1){
                        MealTripsHelperFunctions.setAProvider(
                          provider: globalBooleanProvider(MealTripsOtherStrings.SAVE_CHANGES),
                          value: true, widgetRef: ref
                        );
                      }
                      else{
                        ref.invalidate(globalBooleanProvider(MealTripsOtherStrings.SAVE_CHANGES));
                      }
                    }
                  );
                  
                  return MealTripsMultipleWidgetsAnimatedSwitcher(
                    child: index == 1 ? MealTripsLoadingIndicatorWidget(
                      key: const ValueKey(1),
                      color: MealTripsColors.brandPurple,
                    ) : index == 2 ? MealTripsEmptyStateWidget(
                        key: const ValueKey(2),
                        subtitle: MealTripsOtherStrings.DATA_NOT_AVAILABLE,
                        onTap: () async{
                          final response = await ref.read(accountProvider.notifier).gotToUpdateProfileScreen();
                          if(!response.isSuccessful!){
                            showSuccessOrFailureNotification(response: response);
                          }
                        }
                      ) : Column(
                      key: const ValueKey(3),
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TabBar(
                          physics: const BouncingScrollPhysics(),
                          padding: EdgeInsets.zero,
                          indicatorPadding: EdgeInsets.zero,
                          labelPadding: EdgeInsets.zero,
                          labelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: MealTripsColors.darkGreenBgColor,
                          ),
                          unselectedLabelStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: MealTripsColors.lightBlack
                          ),
                          tabAlignment: TabAlignment.fill,
                          indicatorColor: MealTripsColors.darkGreenBgColor,
                          labelColor: MealTripsColors.darkGreenBgColor,
                          splashFactory: NoSplash.splashFactory,
                          dividerColor: MealTripsColors.radioBttnColor,
                          tabs: [
                            MealTripsOtherStrings.PERSONAL_DETAILS,
                            MealTripsOtherStrings.BIZ_DETAILS
                          ].map(
                            (string){
                              return Tab(
                                height: 30.dg,
                                text: string,
                              );
                            }
                          ).toList()
                        ),            
                    
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
                            child: TabBarView(
                              children: [
                                MealTripsPersonalDetailsTabVIew(globalKey: prsnlDetailsKey),
                                MealTripsBusinessDetailsTabView(globalKey: bizDetailsKey)
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                }
              ),
            ),
            
            bottomSheet: Consumer(
              builder: (_, ref, __) {
                final shouldHide = ref.watch(globalBooleanProvider(MealTripsOtherStrings.SAVE_CHANGES)) ?? false;

                return MealTripsTwoWidgetsScalingAnimatedSwitcher(
                  condition: shouldHide, duration: 200,
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
                    child: Builder(
                      builder: (innerContext) {
                        return MealTripsElevatedButtonWidget(
                          showLoading: isLoading,
                          onPressed: ()async{
                            final tabController = DefaultTabController.of(innerContext);
                            GenericResponseModel? response;
                  
                            final bankData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_BANK));
                  
                            //Personal details update
                            if(tabController.index == 0){
                              if(prsnlDetailsKey.currentState?.validate() ?? false){
                                if(bankData != null){
                                  prsnlDetailsKey.currentState?.save();
                                  response = await ref.read(accountProvider.notifier).updatePersonalDetails();                          
                                }
                  
                                else{
                                  await showSuccessOrFailureNotification(
                                    response: GenericResponseModel(
                                      isSuccessful: false,
                                      responseMessage: MealTripsOtherStrings.ALL_FIELDS_MUST_BE_FILLED
                                    )
                                  );
                                }
                              }
                            }
                  
                            //Business details update
                            else{
                              final stateData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_STATE));
                              final lgaData = ref.read(globalObjectProvider(MealTripsOtherStrings.SELECT_LGA));
                  
                              if(bizDetailsKey.currentState?.validate() ?? false){
                                if(stateData != null && lgaData != null){
                                  
                                  if(MealTripsHelperFunctions.userMadeAtLeastASelection(context)){
                                    if(MealTripsHelperFunctions.openingAndClosingFieldAreNotTheSame(context)){
                                      bizDetailsKey.currentState?.save();
                                      response = await ref.read(accountProvider.notifier).updateBusinessDetails();
                                    }
                                    else{
                                      await showSuccessOrFailureNotification(
                                        response: GenericResponseModel(
                                          isSuccessful: false,
                                          responseMessage: MealTripsOtherStrings.ENSURE_FIELDS_NOT_EQUAL
                                        ) 
                                      );
                                    }
                                  }
                                  else{
                                    await showSuccessOrFailureNotification(
                                      response: GenericResponseModel(
                                        isSuccessful: false,
                                        responseMessage: MealTripsOtherStrings.MAKE_SELECTION_2_PROCEED
                                      ) 
                                    );
                                  }                            
                                }
                                else{
                                  await showSuccessOrFailureNotification(
                                    response: GenericResponseModel(
                                      isSuccessful: false,
                                      responseMessage: MealTripsOtherStrings.FILL_REQUIRED_INFO
                                    )
                                  );
                                }
                              }                      
                            }
                  
                            if(response != null){
                              if(context.mounted && response.isSuccessful!){context.pop();}
                              else{
                                showSuccessOrFailureNotification(response: response);
                              }
                            }
                          },
                          buttonTitle: MealTripsOtherStrings.SAVE_CHANGES,
                        );
                      }
                    ),
                  ),
                );
              }
            ),
          ),
        ),
      ),
    );
  }
}